# Regras de Lint para Markdown

## Headings

- Usar estilo ATX (`#`, `##`, `###`), nunca Setext (`===`, `---`)
- Uma linha em branco antes e depois de cada heading
- Não pular níveis (ex: `##` após `#`, nunca `###` direto após `#`)
- Não usar ponto final no texto do heading

## Listas

- Listas não ordenadas usam `-` (nunca `*` ou `+`)
- Listas ordenadas usam `1.` em todos os itens (o Markdown renderiza a numeração)
- Uma linha em branco antes e depois da lista
- Sem linha em branco entre itens de uma mesma lista simples

## Código

- Blocos de código sempre fenced (` ``` `) com linguagem obrigatória — nunca deixar sem identificador (MD040)
- Exemplos de identificadores: `python`, `bash`, `json`, `txt`, `javascript`
- Código inline com backtick simples `` ` ``

## Links e Imagens

- Nunca URL nua — sempre `[texto](url)`
- Texto alternativo obrigatório em imagens: `![descrição](caminho)`

## Formatação Geral

- Sem espaços no final da linha (trailing whitespace)
- Arquivo termina com exatamente uma linha em branco
- Comprimento máximo de linha: 120 caracteres (exceto URLs e blocos de código)
- Sem HTML inline, salvo necessidade explícita

## Estrutura do Arquivo

- Todo arquivo começa com um heading `#` (H1) como título
- Apenas um H1 por arquivo
