# Basic Agent RPA Project

Projeto para consolidar aprendizados sobre bots RPA (Robotic Process Automation) usando BotCity framework, Python 3.14,
com integração a filas baseadas em SQL e suporte a ambientes Linux e Windows.

## Visão Geral

Este projeto demonstra uma estrutura padronizada para desenvolvimento de bots RPA, focando em:

- Automação web e desktop
- Processamento de filas via banco SQL
- Coleta de métricas e logs para monitoramento
- Compatibilidade cross-platform (Linux/Windows)

## Arquitetura

### Estrutura de Diretórios

```txt
src/
├── bots/          # Implementações de bots BotCity
├── queue/         # Modelos e gerenciamento de filas SQL
├── services/      # Integrações externas (APIs, bancos)
├── utils/         # Utilitários (logging, retry, helpers)
└── config.py      # Configurações centralizadas
```

### Fluxo RPA Típico

1. **Fila SQL**: Bots consomem tarefas de uma fila baseada em SQL.
1. **Execução**: BotCity executa automações web/desktop.
1. **Métricas**: Logs e métricas coletadas para acompanhamento.
1. **Integração**: Suporte a Linux/Windows via configurações.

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

## Contribuição

Projeto compartilhado; use branches e PRs para mudanças.
