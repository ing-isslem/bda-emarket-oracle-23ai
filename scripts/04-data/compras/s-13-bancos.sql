------------------------------------------------------------
-- CARGA INICIAL: CATÁLOGO DE BANCOS (México)
-- Módulo: COMPRAS
-- Autor: HDM
-- NOTA: SIN COMMIT (controlado por script maestro)
------------------------------------------------------------

PROMPT Insertando catálogo de bancos...

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (1, 'BBVA', 'Banco Bilbao Vizcaya Argentaria México');

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (2, 'Banamex', 'Banco Nacional de México');

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (3, 'Santander', 'Banco Santander México');

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (4, 'Banorte', 'Grupo Financiero Banorte');

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (5, 'HSBC', 'HSBC México');

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (6, 'Scotiabank', 'Scotiabank Inverlat');

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (7, 'Inbursa', 'Banco Inbursa');

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (8, 'Banco Azteca', 'Banco Azteca');

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (9, 'Afirme', 'Banco Afirme');

INSERT INTO BANCO (BANCO_ID, NOMBRE, DESCRIPCION)
VALUES (10, 'BanCoppel', 'Banco Coppel');

PROMPT Bancos insertados (pendientes de COMMIT).
