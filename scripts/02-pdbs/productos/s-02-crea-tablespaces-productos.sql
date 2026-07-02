-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
-- ============================================================
-- @Autor: Héctor Domínguez
-- @Fecha creación: DD/MM/YYYY
-- @Descripción: Creación de tablespaces para el módulo PRODUCTOS
-- ============================================================

CONNECT sys/&SYS_PASSWORD AS SYSDBA;
ALTER SESSION SET CONTAINER = pdb_productos;
--------------------------------------------------------------------------------


------------------------------------------------------------
-- TABLESPACE DE DATOS (CAPA C0 - SMALLFILE)
------------------------------------------------------------
CREATE SMALLFILE TABLESPACE productos_c0_data_tbs
DATAFILE '/unam/bda/pf/c0/d01/productos_c0_data_01.dbf'
SIZE 500M
AUTOEXTEND ON NEXT 50M MAXSIZE 3G
EXTENT MANAGEMENT LOCAL AUTOALLOCATE
SEGMENT SPACE MANAGEMENT AUTO
LOGGING
ONLINE;


------------------------------------------------------------
-- TABLESPACE DE ÍNDICES (CAPA C0 - SMALLFILE)
------------------------------------------------------------
CREATE SMALLFILE TABLESPACE productos_c0_idx_tbs
DATAFILE '/unam/bda/pf/c0/d02/productos_c0_idx_01.dbf'
SIZE 300M
AUTOEXTEND ON NEXT 30M MAXSIZE 2G
EXTENT MANAGEMENT LOCAL AUTOALLOCATE
SEGMENT SPACE MANAGEMENT AUTO
LOGGING
ONLINE;


------------------------------------------------------------
-- TABLESPACE DE LOBs (CAPA C2 - BIGFILE)
------------------------------------------------------------
CREATE BIGFILE TABLESPACE productos_c2_lob_tbs
DATAFILE '/unam/bda/pf/c2/d01/productos_c2_lob_01.dbf'
SIZE 200M
AUTOEXTEND ON NEXT 50M MAXSIZE 800M
EXTENT MANAGEMENT LOCAL AUTOALLOCATE
SEGMENT SPACE MANAGEMENT AUTO
LOGGING
ONLINE;


------------------------------------------------------------
-- TABLESPACE TEMPORAL (CAPA C0 - TEMPFILE)
------------------------------------------------------------
CREATE TEMPORARY TABLESPACE productos_temp_tbs
TEMPFILE '/unam/bda/pf/c0/d01/productos_temp_01.dbf'
SIZE 200M
AUTOEXTEND ON NEXT 50M MAXSIZE 2G
EXTENT MANAGEMENT LOCAL UNIFORM SIZE 1M;
