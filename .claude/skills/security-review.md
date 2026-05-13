---
name: security-review
description: >
  Auditoria de segurança do código. Invocar quando o usuário mencionar
  segurança, credenciais, tokens, senhas, dados sensíveis, ou antes de deploy.
allowed-tools: Read, Grep, Glob
---

# Security Review

## O que verificar

1. **Credenciais hardcoded**
   - Senhas, tokens, API keys diretamente no código
   - Usar Grep para buscar: `password`, `token`, `secret`, `api_key`

2. **Variáveis de ambiente**
   - Dados sensíveis devem vir de `os.environ` ou arquivo `.env` (nunca commitado)

3. **Entradas não sanitizadas**
   - Inputs externos passados direto para comandos ou queries

4. **Dependências vulneráveis**
   - Verificar se há pacotes desatualizados no `pyproject.toml`

## Saída

Para cada problema encontrado, informar:

- **Arquivo e linha**
- **Severidade**: CRÍTICO / ALTO / MÉDIO / BAIXO
- **Descrição do risco**
- **Como corrigir**
