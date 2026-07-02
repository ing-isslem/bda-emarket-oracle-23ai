------------------------------------------------------------
-- CARGA INICIAL: CATEGORIA
-- Autor: HDM
-- Fecha: DD/MM/YYYY
-- Descripción: Inserción de categorías base del proyecto
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;

-- Limpiar tabla antes de cargar (opcional)
-- DELETE FROM CATEGORIA;

INSERT INTO CATEGORIA (CATEGORIA_ID, NOMBRE, DESCRIPCION)
VALUES (1, 'Cómputo', 'Equipo de cómputo, componentes, laptops y accesorios');

INSERT INTO CATEGORIA (CATEGORIA_ID, NOMBRE, DESCRIPCION)
VALUES (2, 'Hogar', 'Artículos y accesorios para el hogar');

INSERT INTO CATEGORIA (CATEGORIA_ID, NOMBRE, DESCRIPCION)
VALUES (3, 'Ropa', 'Ropa para dama, caballero y niños');

INSERT INTO CATEGORIA (CATEGORIA_ID, NOMBRE, DESCRIPCION)
VALUES (4, 'Juguetes', 'Juguetes educativos, recreativos y coleccionables');

INSERT INTO CATEGORIA (CATEGORIA_ID, NOMBRE, DESCRIPCION)
VALUES (5, 'Telefonía', 'Teléfonos celulares, accesorios y dispositivos móviles');

INSERT INTO CATEGORIA (CATEGORIA_ID, NOMBRE, DESCRIPCION)
VALUES (6, 'Autos', 'Vehículos, autopartes y accesorios automotrices');

INSERT INTO CATEGORIA (CATEGORIA_ID, NOMBRE, DESCRIPCION)
VALUES (7, 'Inmuebles', 'Casas, departamentos, terrenos y propiedades en general');

COMMIT;

PROMPT '>>> Carga de categorías completada correctamente.';
