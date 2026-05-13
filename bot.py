"""Ponto de entrada para bots RPA usando BotCity."""

from botcity.web import WebBot, Browser
from src.config import BOTCITY_HEADLESS


def run_web_bot() -> None:
    """Executa um bot web de exemplo."""
    bot = WebBot()
    bot.headless = BOTCITY_HEADLESS

    try:
        bot.browser = Browser.CHROME
        bot.driver_path = "/path/to/chromedriver"  # Configurar conforme necessário

        bot.start_browser()

        # Exemplo: Navegar para um site
        bot.browse("https://example.com")

        # Adicionar lógica RPA aqui

        print("Bot executado com sucesso.")

    except Exception as e:
        print(f"Erro no bot: {e}")

    finally:
        bot.stop_browser()


if __name__ == "__main__":
    run_web_bot()