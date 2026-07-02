------------------------------------------------------------
-- CARGA INICIAL: OCUPACION
-- Autor: HDM
-- Fecha: DD/MM/YYYY
-- Descripción: Inserción de catálogo de ocupaciones
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;

-- Limpiar antes de insertar (opcional)
-- DELETE FROM OCUPACION;

INSERT INTO OCUPACION (OCUPACION_ID, NOMBRE, DESCRIPCION)
VALUES (1, 'Estudiante', 'Persona inscrita en institución educativa.');

INSERT INTO OCUPACION (OCUPACION_ID, NOMBRE, DESCRIPCION)
VALUES (2, 'Empleado', 'Persona que trabaja bajo relación laboral.');

INSERT INTO OCUPACION (OCUPACION_ID, NOMBRE, DESCRIPCION)
VALUES (3, 'Independiente', 'Trabajador autónomo o freelance.');

INSERT INTO OCUPACION (OCUPACION_ID, NOMBRE, DESCRIPCION)
VALUES (4, 'Comerciante', 'Persona dedicada a actividades de compraventa.');

INSERT INTO OCUPACION (OCUPACION_ID, NOMBRE, DESCRIPCION)
VALUES (5, 'Ejecutivo', 'Empleado de nivel administrativo o gerencial.');

INSERT INTO OCUPACION (OCUPACION_ID, NOMBRE, DESCRIPCION)
VALUES (6, 'Desempleado', 'Persona actualmente sin empleo.');

INSERT INTO OCUPACION (OCUPACION_ID, NOMBRE, DESCRIPCION)
VALUES (7, 'Jubilado', 'Persona retirada de la vida laboral.');

COMMIT;

PROMPT '>>> Carga de ocupaciones completada correctamente.';
