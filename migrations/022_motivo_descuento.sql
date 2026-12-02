-- MOTIVO DEL DESCUENTO · guarda por qué se le aplicó descuento a una matrícula.
-- Ejecutar UNA sola vez, conectado como propietario CEA_APP, y ANTES de desplegar la versión
-- de la app que pide el motivo (la app lee y escribe esta columna).
-- Compatible con SQL Developer Web (Run Script, F5): sin DECLARE ni comandos de SQL*Plus.
-- No es re-ejecutable: si la columna ya existe, el ALTER fallará.
--
-- Las matrículas que ya tenían descuento quedan con el motivo vacío (la app lo muestra como
-- «Sin motivo registrado»); se puede completar editando la matrícula.

ALTER TABLE matriculas ADD (descuento_motivo VARCHAR2(500));

COMMENT ON COLUMN matriculas.descuento_motivo IS
    'Razón por la que se aplicó el descuento. Obligatoria en la app cuando descuento_valor > 0.';
