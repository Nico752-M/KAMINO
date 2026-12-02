# Tienda

Caja, inventario que se descuenta solo con cada venta y ganancia neta a tu manera.
Vive en esta carpeta y usa su propio usuario de Oracle, aparte del CEA.

## Archivos
- `__init__.py` — registra el módulo (`/tienda`).
- `rutas.py` — la página y la API (`/tienda/api/...`). Todo exige sesión y el permiso `ver_tienda`.
- `servicios.py` — la lógica: productos, ventas (descuenta inventario), anulaciones, ganancias.
- `datos.py` — conexión a Oracle con el usuario de la tienda.
- `migraciones/001_tienda.sql` — crea las tablas (se ejecuta una vez como el usuario de la tienda).
- `templates/tienda/tienda.html`, `static/tienda.css`, `static/tienda.js` — la pantalla.

## Variables de entorno (además de las del CEA: DB_DSN, WALLET_PASSWORD, wallet)
- `TIENDA_DB_USER` — el usuario de Oracle creado para la tienda.
- `TIENDA_DB_PASSWORD` — su contraseña.
- `TIENDA_DB_SCHEMA` — opcional; solo si las tablas viven en un esquema distinto al del usuario.

## Tablas (todas empiezan por `t_`)
`t_productos`, `t_ventas`, `t_venta_items`, `t_movimientos` (historial de entradas y salidas), `t_ajustes`.

## Escuela de la tienda (estudiantes y matriculados de James)
Quien entra con un rol de la tienda usa los mismos módulos de alumnos, matrículas, pagos, caja, bancos,
costos, trámites y reportes que el CEA, pero sobre tablas propias en `CEA_JAMES` (mismos nombres que en
`CEA_APP`). Los datos del CEA y los de James nunca se mezclan: el esquema se elige por el rol del usuario
(`db.py`, `app.py`). Los usuarios, perfiles y permisos siguen en `CEA_APP`.
- Scripts de Oracle, en este orden: `migrations/023_james_acceso_cea.sql` (como `CEA_APP`),
  `migrations/024_james_escuela.sql` (como `CEA_JAMES`) y `migrations/025_james_permisos.sql` (como `CEA_APP`).
- Recibos y reportes salen con los datos de James: variables `JAMES_NOMBRE`, `JAMES_NIT`,
  `JAMES_DIRECCION` y `JAMES_CIUDAD`.
- Los permisos de alumnos y caja se asignan desde la pantalla «Usuarios» de la tienda.

## Usuario de la tienda
    python crear_usuario.py "admin 2" --nombre "Admin 2" --rol tienda
La contraseña se escribe al ejecutarlo (no se guarda en ningún archivo). El rol `tienda` solo ve la tienda.
