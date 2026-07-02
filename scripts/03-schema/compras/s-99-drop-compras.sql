-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
------------------------------------------------------------
-- DROP SCRIPT - Módulo COMPRAS (eMARKET)
-- Orden seguro respetando dependencias de llaves foráneas
-- Autor: HDM
-- Fecha: 08/12/2025
------------------------------------------------------------
CONNECT sys/&SYS_PASSWORD AS SYSDBA;
ALTER SESSION SET CONTAINER = pdb_compras;
------------------------------------------------------------
-- 1. TABLAS HIJAS (dependen de otras)
------------------------------------------------------------

-- MONITOREO depende de FACTURA
DROP TABLE MONITOREO CASCADE CONSTRAINTS;

-- PAGO depende de TARJETA y ORDEN_COMPRA
DROP TABLE PAGO CASCADE CONSTRAINTS;

-- RESENA es independiente pero se elimina junto con módulo compras
DROP TABLE RESENA CASCADE CONSTRAINTS;


------------------------------------------------------------
-- 2. TABLAS INTERMEDIAS
------------------------------------------------------------

-- TARJETA depende de BANCO
DROP TABLE TARJETA CASCADE CONSTRAINTS;

-- FACTURA depende de PAQUETERIA y ORDEN_COMPRA
DROP TABLE FACTURA CASCADE CONSTRAINTS;


------------------------------------------------------------
-- 3. TABLAS PADRE (sin dependencias entrantes en este módulo)
------------------------------------------------------------

DROP TABLE ORDEN_COMPRA CASCADE CONSTRAINTS;

DROP TABLE PAQUETERIA CASCADE CONSTRAINTS;

DROP TABLE BANCO CASCADE CONSTRAINTS;


------------------------------------------------------------
-- FIN DEL DROP SCRIPT
------------------------------------------------------------
