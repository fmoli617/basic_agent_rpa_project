# /project:review

Realiza um code review completo no arquivo ou pasta informada.

## O que verificar

1. **Pylance "basic"** — identificar problemas que o Pylance sinalizaria:
   - Variáveis sem type hint onde o tipo é inferível
   - Retornos de função sem anotação
   - Uso de `Any` implícito

2. **Conformidade com pyproject.toml** — checar se as regras do projeto estão sendo seguidas

3. **Padrões do projeto** — ver `.claude/rules/code-style.md`

4. **Integração com o app** — verificar se mudanças em `bot.py`

## Saída esperada

Liste os problemas encontrados por severidade: Erro, Aviso, Sugestão.
Para cada item, mostre o trecho de código e a correção recomendada.
