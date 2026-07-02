-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
------------------------------------------------------------
-- DROP SCRIPT - Módulo PRODUCTOS (eMARKET)
-- Orden seguro respetando dependencias de llaves foráneas
-- Autor: HDM
-- Fecha: 08/12/2025
------------------------------------------------------------
CONNECT sys/&SYS_PASSWORD AS SYSDBA;
ALTER SESSION SET CONTAINER = pdb_productos;
------------------------------------------------------------
-- 1. Eliminar TABLAS HIJAS primero (tienen más dependencias)
------------------------------------------------------------

DROP TABLE OFERTA CASCADE CONSTRAINTS;
DROP INDEX OFERTA_PRODUCTO_ID_idx;
DROP INDEX OFERTA_COMPRADOR_ID_idx;
DROP INDEX OFERTA_SUBASTA_ID_idx;

DROP TABLE HISTORICO_STATUS_PRODUCTO CASCADE CONSTRAINTS;
DROP INDEX HIST_STATUS_PROD_PRODUCTO_ID_idx;
DROP INDEX HIST_STATUS_PROD_STATUS_ID_idx;

DROP TABLE FOTO CASCADE CONSTRAINTS;
DROP INDEX FOTO_PRODUCTO_ID_idx;

DROP TABLE PRODUCTO CASCADE CONSTRAINTS;
DROP INDEX PRODUCTO_VENDEDOR_ID_idx;
DROP INDEX PRODUCTO_CATEGORIA_ID_idx;
DROP INDEX PRODUCTO_STATUS_ID_idx;

DROP TABLE SUBASTA CASCADE CONSTRAINTS;
DROP INDEX SUBASTA_CATEGORIA_ID_idx;

------------------------------------------------------------
-- 2. Eliminar tablas intermedias
------------------------------------------------------------

DROP TABLE COMPRADOR_TELEFONO CASCADE CONSTRAINTS;
DROP INDEX COMPRADOR_TELEFONO_COMPRADOR_ID_idx;

DROP TABLE COMPRADOR CASCADE CONSTRAINTS;
DROP INDEX COMPRADOR_OCUPACION_ID_idx;

DROP TABLE VENDEDOR CASCADE CONSTRAINTS;

------------------------------------------------------------
-- 3. Eliminar tablas padres
------------------------------------------------------------

DROP TABLE STATUS_PRODUCTO CASCADE CONSTRAINTS;

DROP TABLE OCUPACION CASCADE CONSTRAINTS;

DROP TABLE USUARIO CASCADE CONSTRAINTS;

DROP TABLE CATEGORIA CASCADE CONSTRAINTS;

------------------------------------------------------------
-- FIN DEL DROP SCRIPT
------------------------------------------------------------
