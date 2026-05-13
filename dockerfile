
# =============================================================================
# Dockerfile - BotCity Runner com Python 3.14.2
# Base: botcity/botcity-python-web-chrome:v3.3.3
#
# Contexto: Ambiente corporativo com firewall Fortinet (inspeção SSL).
# Requer o certificado do Fortinet em formato DER na mesma pasta do Dockerfile.
#
# Como obter o certificado (PowerShell):
#   $cert = Get-ChildItem Cert:\LocalMachine\Root |
#           Where-Object {$_.Thumbprint -eq "SEU_THUMBPRINT_AQUI"}
#   $cert.Export([System.Security.Cryptography.X509Certificates.X509ContentType]::Cert) |
#   Set-Content "fortinet.crt" -Encoding Byte
#
# Como buildar:
#   docker build -t meu-runner-python314:latest .
#
# Como rodar:
#   docker run --rm -ti --shm-size="1g" \
#     -e SERVER=seu_server \
#     -e LOGIN=seu_login \
#     -e KEY=sua_key \
#     -e MACHINE_ID=seu_machine_id \
#     meu-runner-python314:latest BotRunner
#
# Melhorias:
# - A maior parte desse build pode ser consolidado em uma imagem base personalizada, 
# e o ambiente esteja disponível com o agent principal ja preparado para executar 
#as automaçãoes via orquestrador
# =============================================================================

FROM botcity/botcity-python-web-chrome:v3.3.3

# -----------------------------------------------------------------------------
# 1. Certificado corporativo Fortinet
#    O arquivo fortinet.crt deve estar na mesma pasta do Dockerfile (formato DER)
#    Melhoria: adicionar uma etapa para buscar esse arquivo em algum local seguro ou variável de ambiente
# -----------------------------------------------------------------------------
COPY fortinet.crt /tmp/fortinet.der
RUN apt-get update && apt-get install -y ca-certificates openssl curl wget build-essential \
    libssl-dev zlib1g-dev libffi-dev libbz2-dev libreadline-dev libsqlite3-dev \
    liblzma-dev uuid-dev tk-dev --no-install-recommends && \
    openssl x509 -inform DER -in /tmp/fortinet.der -out /tmp/fortinet.pem && \
    cp /tmp/fortinet.pem /usr/local/share/ca-certificates/fortinet.crt && \
    update-ca-certificates && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# -----------------------------------------------------------------------------
# 2. Rust (necessário para compilar pacotes como python-bidi)
#    RUSTUP_TLS_NO_VERIFY=1 contorna a verificação SSL do instalador do rustup
# -----------------------------------------------------------------------------
RUN curl -sSf --cacert /etc/ssl/certs/ca-certificates.crt \
    https://sh.rustup.rs | RUSTUP_TLS_NO_VERIFY=1 sh -s -- -y
ENV PATH="/root/.cargo/bin:${PATH}"

# Verificar instalação do Rust
RUN cargo --version && rustc --version

# -----------------------------------------------------------------------------
# 3. Python 3.14.2
#    Compilado do fonte usando altinstall para não sobrescrever o Python do sistema
#    Em seguida os symlinks python/python3 são redirecionados para 3.14
# -----------------------------------------------------------------------------
RUN wget --ca-certificate=/etc/ssl/certs/ca-certificates.crt \
    https://www.python.org/ftp/python/3.14.2/Python-3.14.2.tgz && \
    tar -xf Python-3.14.2.tgz && \
    cd Python-3.14.2 && \
    ./configure --enable-optimizations && \
    make -j$(nproc) && \
    make altinstall && \
    cd .. && rm -rf Python-3.14.2*

# Redirecionar python e python3 para a versão 3.14
RUN ln -sf /usr/local/bin/python3.14 /usr/local/bin/python3 && \
    ln -sf /usr/local/bin/python3.14 /usr/local/bin/python

# -----------------------------------------------------------------------------
# 4. Certificado injetado no bundle do certifi (usado pelo httpx/pip em runtime)
#    Necessário para que pacotes que usam httpx (ex: maturin/puccinialin)
#    consigam fazer requisições HTTPS dentro da rede corporativa
# -----------------------------------------------------------------------------
RUN python3.14 -m pip install --upgrade pip certifi && \
    python3.14 -c "import certifi; open(certifi.where(), 'a').write(open('/tmp/fortinet.pem').read())"

# -----------------------------------------------------------------------------
# 5. Pré-compilação do python-bidi
#    Este pacote requer Rust para compilar e usa httpx para baixar o rustup.
#    Compilando aqui no build, o Rust já está disponível e o certificado já
#    está no certifi, evitando falha em runtime.
# -----------------------------------------------------------------------------
ENV CARGO_HOME=/root/.cargo
ENV RUSTUP_HOME=/root/.rustup
RUN python3.14 -m pip install python-bidi==0.6.7

# -----------------------------------------------------------------------------
# 6. Variáveis de ambiente para SSL em runtime
#    Garante que requests, httpx e pip usem o bundle de certificados do sistema
# -----------------------------------------------------------------------------
ENV SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
ENV REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
ENV HTTPX_SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt

# Verificação final
RUN python3.14 --version && cargo --version