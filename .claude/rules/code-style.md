# Regras de Estilo de Código

## Funções

Toda função deve seguir este padrão:

```python
def nome_da_funcao(parametro: Tipo) -> TipoRetorno:
    """Docstring curta descrevendo o que faz.
    
    Args: (Opcional)
        parametro (Tipo): descrição do parâmetro
    
    Returns: (Opcional)
        TipoRetorno (Tipo): descrição do valor retornado

    Raises: (Opcional)
        TipoErro: descrição do erro que pode ser levantado

    """

    Args

    ...
```

- **Sempre** incluir type hints em parâmetros e retorno
- **Sempre** incluir docstring, mesmo que de uma linha
- Funções sem retorno usam `-> None` explicitamente
- Máximo de 40 linhas por função — se passar, dividir em funções menores

## Nomenclatura

- Funções e variáveis: `snake_case`
- Classes: `PascalCase`
- Constantes: `UPPER_SNAKE_CASE`
- Arquivos: `snake_case.py`

## Imports

```python
# Ordem obrigatória (separados por linha em branco):
# 1. stdlib
import os
import sys

# 2. third-party
from botcity.web import WebBot

# 3. projeto
from src.utils.helpers import format_data
```

## Compatibilidade com Pylance "basic"

Evitar padrões que o Pylance sinaliza mesmo sem causar erro:
- Não usar `# type: ignore` sem comentário explicando o motivo
- Não deixar variáveis com tipo inferido como `Unknown`
- Ao retornar `None` em um branch e valor em outro, anotar como `Optional[Tipo]`

## Exemplo de função bem escrita

```python

```
