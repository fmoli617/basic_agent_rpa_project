"""Configurações do projeto RPA."""

import os
from dotenv import load_dotenv

# Carregar variáveis de ambiente
load_dotenv()

# Configurações de banco de dados
DATABASE_URL = os.getenv("DATABASE_URL", "postgresql://user:password@localhost:5432/rpa_db")

# Configurações BotCity
BOTCITY_HEADLESS = os.getenv("BOTCITY_HEADLESS", "false").lower() == "true"

# Outras configurações
LOG_LEVEL = os.getenv("LOG_LEVEL", "INFO")