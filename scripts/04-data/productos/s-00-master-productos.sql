-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
------------------------------------------------------------
-- SCRIPT MAESTRO DE CARGA INICIAL – MÓDULO PRODUCTOS
-- Ejecuta s-01 a s-12 en orden correcto
-- Maneja ROLLBACK si ocurre algún error
-- Autor: HDM
-- Fecha: 09/12/2025
------------------------------------------------------------

CONNECT usr_productos/&PRODUCTOS_PASSWORD@pdb_productos;
ALTER SESSION SET CONTAINER = pdb_productos;

SET SERVEROUTPUT ON
SET ECHO ON
SET DEFINE OFF

-- Si ocurre cualquier error en SQL/PLSQL:
--   -> hace ROLLBACK
--   -> sale del script con error
WHENEVER SQLERROR EXIT ROLLBACK;

PROMPT =======================================================
PROMPT  INICIANDO CARGA INICIAL DEL MÓDULO PRODUCTOS
PROMPT =======================================================

PROMPT >>> Ejecutando s-01-categorias.sql ...
@s-01-categorias.sql

PROMPT >>> Ejecutando s-02-ocupacion.sql ...
@s-02-ocupacion.sql

PROMPT >>> Ejecutando s-03-usuarios.sql ...
@s-03-usuarios.sql

PROMPT >>> Ejecutando s-04-compradores.sql ...
@s-04-compradores.sql

PROMPT >>> Ejecutando s-05-vendedores.sql ...
@s-05-vendedores.sql

PROMPT >>> Ejecutando s-06-comprador-telefono.sql ...
@s-06-comprador-telefono.sql

PROMPT >>> Ejecutando s-07-status-producto.sql ...
@s-07-status-producto.sql

PROMPT >>> Ejecutando s-08-productos.sql ...
@s-08-productos.sql

PROMPT >>> Ejecutando s-09-fotos.sql ...
@s-09-fotos.sql

PROMPT >>> Ejecutando s-10-historicos.sql ...
@s-10-historicos.sql

PROMPT >>> Ejecutando s-11-subastas.sql ...
@s-11-subastas.sql

PROMPT >>> Ejecutando s-12-ofertas.sql ...
@s-12-ofertas.sql

PROMPT >>> Realizando COMMIT final de la carga inicial...
COMMIT;

PROMPT =======================================================
PROMPT  CARGA INICIAL DEL MÓDULO PRODUCTOS FINALIZADA OK
PROMPT =======================================================

