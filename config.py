"""Configuración central. Todo lo sensible viene de variables de entorno (.env)."""
import logging
import os
from dotenv import load_dotenv

load_dotenv()

APP_ENV = os.environ.get("APP_ENV", "development")
EN_PRODUCCION = APP_ENV == "production"


def _secret_key() -> str:
    clave = os.environ.get("SECRET_KEY")
    if clave:
        return clave
    if EN_PRODUCCION:
        raise RuntimeError("Falta SECRET_KEY en las variables de entorno.")
    return "clave-solo-para-desarrollo"


class Config:
    SECRET_KEY = _secret_key()

    # Cookies de sesión
    SESSION_COOKIE_HTTPONLY = True
    SESSION_COOKIE_SAMESITE = "Lax"
    SESSION_COOKIE_SECURE = EN_PRODUCCION      # solo por HTTPS en producción
    SESSION_HOURS = 12

    # Base de datos (Oracle Autonomous)
    DB_USER = os.environ.get("DB_USER", "")
    DB_PASSWORD = os.environ.get("DB_PASSWORD", "")
    DB_DSN = os.environ.get("DB_DSN", "kamino_low")
    DB_SCHEMA = os.environ.get("DB_SCHEMA", "CEA_APP")
    DB_POOL_SIZE = int(os.environ.get("DB_POOL_SIZE", "3"))
    WALLET_DIR = os.environ.get("WALLET_DIR", "./Wallet")
    WALLET_PASSWORD = os.environ.get("WALLET_PASSWORD", "")

    # Colombia (UTC-5, sin horario de verano). El servidor en la nube suele estar en UTC.
    ZONA_HORARIA = "America/Bogota"
    DB_TIMEZONE = "-05:00"
    CEA_NIT = os.environ.get("CEA_NIT", "").strip()
    CEA_CIUDAD = os.environ.get("CEA_CIUDAD", "").strip()

    # Datos de «Todo en Tránsito» (James) para sus recibos y reportes de alumnos.
    JAMES_NOMBRE = os.environ.get("JAMES_NOMBRE", "TODO EN TRÁNSITO").strip()
    JAMES_NIT = os.environ.get("JAMES_NIT", "").strip()
    JAMES_DIRECCION = os.environ.get("JAMES_DIRECCION", "").strip()
    JAMES_CIUDAD = os.environ.get("JAMES_CIUDAD", CEA_CIUDAD).strip()

    if EN_PRODUCCION and not CEA_NIT:
        logging.warning("CEA_NIT no está configurado: los recibos saldrán sin NIT.")

    TRUST_PROXY = os.environ.get("TRUST_PROXY", "0") == "1"

       # Versión de la app (solo letras y números, máx. 12). Orden de prioridad:
    # 1) APP_VERSION manual en Vercel, 2) commit desplegado, 3) "dev" en local.
    ASSET_V = (os.environ.get("APP_VERSION")
               or os.environ.get("VERCEL_GIT_COMMIT_SHA")
               or "dev").strip()[:12]
