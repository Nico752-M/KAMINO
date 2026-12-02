"""Nombre y datos del negocio que aparecen en menús, recibos y reportes.

Quien entra con un rol de la tienda (Todo en Tránsito, «James») ve y imprime con los datos de James;
todos los demás, con los del CEA La 30. Los de James se configuran con las variables de entorno
JAMES_NOMBRE, JAMES_NIT, JAMES_DIRECCION y JAMES_CIUDAD.
"""
from flask import has_request_context, session

from config import Config
from permisos import ROLES_DE_TIENDA


def es_james() -> bool:
    if not has_request_context() or "uid" not in session:
        return False
    import auth  # import tardío: auth importa db
    usuario = auth.usuario_actual()
    return bool(usuario and usuario["rol"] in ROLES_DE_TIENDA)


def marca() -> dict:
    if es_james():
        nombre = Config.JAMES_NOMBRE or "TODO EN TRÁNSITO"
        return {
            "clave": "james", "nombre": nombre, "titulo": nombre, "subtitulo": "",
            "nit": Config.JAMES_NIT, "nit_recibo": Config.JAMES_NIT,
            "direccion": Config.JAMES_DIRECCION, "ciudad": Config.JAMES_CIUDAD,
            "copia": f"COPIA {nombre}",
        }
    return {
        "clave": "cea", "nombre": "CEA LA 30", "titulo": "CEA La 30",
        "subtitulo": "Centro de Enseñanza Automovilística",
        "nit": Config.CEA_NIT, "nit_recibo": Config.CEA_NIT or "901837104",
        "direccion": "CRA 30 #15-14", "ciudad": Config.CEA_CIUDAD, "copia": "COPIA CEA",
    }
