# Basic Agent RPA Project

Essa aplicação tem como objetivo executar o processamento da demanda de dados não disponíveis de um ERP externo. Essa demanda é gerenciada pela área `Dados`, que determina, parametriza e popula a fila a ser processada.

A extração de dados de um arquivo .csv de um sistema web, transformar os dados em um conjunto em formato de dicionario - chave:valor - ecarregar em uma tabela pré-definida de dados estruturados em SQL.

## Índice

## Regras de Negócio

### 0) Fila de processamento

Cada item possui parametros que o definem:

```json
    "url": "link que quando executado em ambiente permissionado, acessa um conjunto de dados estruturados",
    "tabela": "tabela em que sera carregado os dados"
    "status": "define se aquele item ja foi processado, não, ou se houve alguma falha no processo"
```

Os itens estão disponíveis para serem obtidos a partir de uma `procedure` em uma tabela de dados SQL.
Durante todo o processo, são atualizados de forma individual.

### 1) Acessar ambiente web autenticado

O sistema web reque um login utilizando usuario e senha.

### 2) Obter arquivo parametrizado

O sistema oferece a definição de uma URL a partir de uma parametrição que permite acessar, `se permissionado`, a um conjunto de dados em formato de tabela, carregados em nível de execução. Que pode ser monitorada por campos que são atualizados em tempo real, e de acordo com a disponibilidade pode resultar na execução de um download de uma arquivo para o ambiente de execução.

Esse arquivo possui caracteristicas particulares que definem o escopo das próximas etapas.

- Arquivo no formato `.csv`
- Formato `utf-16-le`
- Cabeçalho
- Dados referentes a regras de negócio diversas

### 3) Extração dados estruturados

Com o arquivo obtido, a aplicação executa um processamento afim de validar a estrutura esperada a partir da parametrização em que se é gerado uma lista de conjunto de dados em formato de dicionario, em que a chave é o nome da coluna se o relatorio possuir cabecalho, ou uma nomeação temporária ex: Coluna1, Coluna2, Coluna3.

```json
    "data": "2026-05-13",
    "nome": "jose da silva"
```

Nessa etapa aplicamos uma camada de `transformação`, que também valida regras básicas, que não travam a obtenção do arquivo, mas que são atualizadas na fila de processamento.

```json
    "tamanho_arquivo": "1000",
    "linhas": "15000"
```

### 4) Carregar os dados

A carga é realizada de forma agrupada afim de otimizar o processamento, seguindo um padrão estruturado.

```json
    "item_id": "identificador que agrupa todas as cargas realiza",
    "batch_id": "identificador para a carga realizada",
    "conjunto": {
        "dados": "todo chave:valor obtido na extração"
        }

```

## Arquitetura

### Estrutura de Diretórios

```txt
```

### Serviços integrados

## Instalação

1. Clone o repositório.
1. Instale dependências:

```bash
pip install -e .
```

1. Configure variáveis de ambiente em `.env`:

```dotenv
DATABASE_URL=postgresql://user:password@localhost:5432/rpa_db
BOTCITY_HEADLESS=false
LOG_LEVEL=INFO
```

## Uso

Execute um bot:

```bash
python bot.py
```

Para desenvolvimento, use pytest:

```bash
python -m pytest
```

## Métricas e Logs

- **Logs**: Arquivos em `logs/` com níveis configuráveis.
- **Métricas**: Tempo de execução, sucesso/falha, via BotCity framework.
- **Monitoramento**: Integre com ferramentas externas para dashboards.

## Desenvolvimento

Siga as regras em `.claude/rules/`:

- [Regras de Código](.claude/rules/code-style.md)
- [Regras de Markdown](.claude/rules/markdown.md)
- [Regras de Testes](.claude/rules/testing.md)
