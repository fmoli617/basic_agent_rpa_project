# Regras de Testes

## Estrutura

Testes ficam em `tests/`, espelhando a estrutura de `src/`:

```txt
tests/
├── test_actions/
└── test_utils/
```

## Nomenclatura

- Arquivos: `test_<modulo>.py`
- Funções: `test_<o_que_testa>()`

## Padrão mínimo

```python
def test_nome_descritivo() -> None:
    """Descreve o comportamento esperado."""
    # Arrange
    entrada = ...

    # Act
    resultado = funcao_testada(entrada)

    # Assert
    assert resultado == esperado
```

## Regras

- Cada função pública em `src/` deve ter ao menos um teste
- Mockar chamadas externas (BotCity, browser, APIs) — nunca testar contra sistemas reais
- Rodar com: `python -m pytest tests/`
