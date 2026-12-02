-- ESCUELA DE JAMES · paso 1 de 3 · lo que CEA_JAMES necesita ver de CEA_APP.
-- Ejecutar UNA sola vez, conectado como CEA_APP, como script (F5 / «Ejecutar script»).
-- Compatible con SQL Developer Web. Ejecútalo ANTES de 024_james_escuela.sql.
--
-- 1) Una vista con SOLO los usuarios de la tienda (id, usuario, nombre, rol, activo): sin contraseñas
--    y sin ningún usuario del CEA. Sirve para mostrar quién hizo cada pago o cierre en la escuela de James.
-- 2) Permiso de lectura TEMPORAL sobre las categorías de caja, tarifas y plantillas de costos del CEA,
--    solo para que el paso 2 las copie como punto de partida. El paso 3 (025) lo retira.

DECLARE
BEGIN
    IF SYS_CONTEXT('USERENV', 'SESSION_USER') <> 'CEA_APP' THEN
        RAISE_APPLICATION_ERROR(-20921, 'Conéctate como CEA_APP para ejecutar este script.');
    END IF;
END;
/

CREATE OR REPLACE VIEW v_usuarios_james AS
SELECT id, usuario, nombre, rol, activo
FROM usuarios
WHERE rol IN ('tienda', 'tienda_admin', 'tienda_cajero');

GRANT SELECT ON v_usuarios_james TO CEA_JAMES;
GRANT SELECT ON categorias_caja  TO CEA_JAMES;
GRANT SELECT ON tarifas_categoria TO CEA_JAMES;
GRANT SELECT ON costos_plantilla TO CEA_JAMES;
