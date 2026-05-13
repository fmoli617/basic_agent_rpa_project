"""Testes para configurações."""

import pytest
from src.config import DATABASE_URL, BOTCITY_HEADLESS, LOG_LEVEL


def test_config_defaults() -> None:
    """Testa valores padrão das configurações."""
    assert DATABASE_URL.startswith("postgresql://")
    assert isinstance(BOTCITY_HEADLESS, bool)
    assert LOG_LEVEL == "INFO"