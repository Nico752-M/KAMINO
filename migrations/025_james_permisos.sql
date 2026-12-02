-- ESCUELA DE JAMES · paso 3 de 3 · permisos de alumnos y caja para la administración de la tienda.
-- Ejecutar UNA sola vez, conectado como CEA_APP, como script, DESPUÉS de 023 y 024.
-- Es repetible: no duplica permisos si ya existen.
--
-- Quienes ya administran usuarios de la tienda («admin 2») reciben los permisos de alumnos, matrículas,
-- pagos, caja y bancos. Desde la pantalla «Usuarios» de la tienda podrán dárselos a su personal.
-- No se toca a ningún usuario del CEA.

DECLARE
BEGIN
    IF SYS_CONTEXT('USERENV', 'SESSION_USER') <> 'CEA_APP' THEN
        RAISE_APPLICATION_ERROR(-20941, 'Conéctate como CEA_APP para ejecutar este script.');
    END IF;
END;
/

INSERT INTO perfil_permisos (perfil_id, codigo)
SELECT pp.perfil_id, c.codigo
FROM perfil_permisos pp
JOIN perfiles pf ON pf.id = pp.perfil_id
JOIN usuarios u ON u.id = pf.usuario_id
CROSS JOIN (
    SELECT 'ver_dashboard' AS codigo FROM dual UNION ALL
    SELECT 'ver_alumnos' FROM dual UNION ALL
    SELECT 'crear_matricula' FROM dual UNION ALL
    SELECT 'editar_alumnos' FROM dual UNION ALL
    SELECT 'eliminar_alumnos' FROM dual UNION ALL
    SELECT 'ver_historial_pagos' FROM dual UNION ALL
    SELECT 'gestionar_costos' FROM dual UNION ALL
    SELECT 'ver_ganancias' FROM dual UNION ALL
    SELECT 'registrar_pagos' FROM dual UNION ALL
    SELECT 'anular_pagos' FROM dual UNION ALL
    SELECT 'confirmar_pagos' FROM dual UNION ALL
    SELECT 'ver_recibos' FROM dual UNION ALL
    SELECT 'ver_caja' FROM dual UNION ALL
    SELECT 'ver_todas_cajas' FROM dual UNION ALL
    SELECT 'ver_bancos' FROM dual UNION ALL
    SELECT 'gestionar_bancos' FROM dual UNION ALL
    SELECT 'gestionar_caja' FROM dual UNION ALL
    SELECT 'editar_cierres' FROM dual UNION ALL
    SELECT 'ver_tramites' FROM dual UNION ALL
    SELECT 'marcar_runt' FROM dual
) c
WHERE pp.codigo = 'tienda_usuarios'
  AND u.rol IN ('tienda', 'tienda_admin')
  AND NOT EXISTS (
      SELECT 1 FROM perfil_permisos x WHERE x.perfil_id = pp.perfil_id AND x.codigo = c.codigo
  );

COMMIT;

-- Ya se copiaron las tarifas y categorías en el paso 2: se retira la lectura temporal.
REVOKE SELECT ON categorias_caja  FROM CEA_JAMES;
REVOKE SELECT ON tarifas_categoria FROM CEA_JAMES;
REVOKE SELECT ON costos_plantilla FROM CEA_JAMES;
