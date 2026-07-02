-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
------------------------------------------------------------
-- SCRIPT MAESTRO
-- Carga inicial de datos - PDB_COMPRAS
-- Proyecto: eMARKET
-- Autor: HDM
-- Fecha: 08/12/2025
------------------------------------------------------------

PROMPT ================================================
PROMPT Iniciando carga inicial - PDB_COMPRAS
PROMPT ================================================

CONNECT usr_compras/&COMPRAS_PASSWORD@pdb_compras;
ALTER SESSION SET CONTAINER = pdb_compras;

-- Si ocurre cualquier error SQL → rollback total y salir
WHENEVER SQLERROR EXIT ROLLBACK

------------------------------------------------------------
-- CATÁLOGOS BASE
------------------------------------------------------------
PROMPT >>> Cargando catálogo de bancos
@s-13-bancos.sql

PROMPT >>> Cargando catálogo de paqueterías
@s-14-paqueterias.sql

------------------------------------------------------------
-- OPERACIÓN DE COMPRAS
------------------------------------------------------------
PROMPT >>> Cargando órdenes de compra
@s-15-orden-compra.sql

PROMPT >>> Cargando facturas
@s-16-facturas.sql

PROMPT >>> Cargando monitoreo de envíos
@s-17-monitoreo.sql

------------------------------------------------------------
-- PAGOS
------------------------------------------------------------
PROMPT >>> Cargando tarjetas
@s-18-tarjetas.sql

PROMPT >>> Cargando pagos
@s-19-pagos.sql

------------------------------------------------------------
-- RESEÑAS
------------------------------------------------------------
PROMPT >>> Cargando reseñas
@s-20-resenas.sql

------------------------------------------------------------
-- FIN: COMMIT GLOBAL
------------------------------------------------------------
COMMIT;

PROMPT ================================================
PROMPT Carga inicial PDB_COMPRAS COMPLETADA CON ÉXITO
PROMPT ================================================
