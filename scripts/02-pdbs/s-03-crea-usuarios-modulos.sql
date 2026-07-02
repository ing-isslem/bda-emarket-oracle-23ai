-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
connect sys/&SYS_PASSWORD as sysdba;

ALTER SESSION SET CONTAINER = PDB_PRODUCTOS;

CREATE USER usr_productos
  IDENTIFIED BY "&APP_USER_PASSWORD"
  DEFAULT TABLESPACE productos_c0_data_tbs
  TEMPORARY TABLESPACE productos_temp_tbs
  QUOTA UNLIMITED ON productos_c0_data_tbs
  QUOTA UNLIMITED ON productos_c0_idx_tbs
  QUOTA UNLIMITED ON productos_c2_lob_tbs;

GRANT CREATE SESSION,
      CREATE TABLE,
      CREATE VIEW,
      CREATE SEQUENCE,
      CREATE PROCEDURE,
      CREATE TRIGGER
TO usr_productos;

CREATE USER rep_productos
  IDENTIFIED BY "&APP_USER_PASSWORD"
  DEFAULT TABLESPACE productos_c0_data_tbs
  TEMPORARY TABLESPACE productos_temp_tbs
  QUOTA UNLIMITED ON productos_c0_data_tbs;

GRANT CREATE SESSION TO rep_productos;


ALTER SESSION SET CONTAINER = PDB_COMPRAS;

CREATE USER usr_compras
  IDENTIFIED BY "&APP_USER_PASSWORD"
  DEFAULT TABLESPACE compras_c0_data_tbs
  TEMPORARY TABLESPACE compras_temp_tbs
  QUOTA UNLIMITED ON compras_c0_data_tbs
  QUOTA UNLIMITED ON compras_c0_idx_tbs
  QUOTA UNLIMITED ON compras_c2_lob_tbs;

GRANT CREATE SESSION,
      CREATE TABLE,
      CREATE VIEW,
      CREATE SEQUENCE,
      CREATE PROCEDURE,
      CREATE TRIGGER
TO usr_compras;

CREATE USER rep_compras
  IDENTIFIED BY "&APP_USER_PASSWORD"
  DEFAULT TABLESPACE compras_c0_data_tbs
  TEMPORARY TABLESPACE compras_temp_tbs
  QUOTA UNLIMITED ON compras_c0_data_tbs;

GRANT CREATE SESSION TO rep_compras;

ALTER SESSION SET CONTAINER = CDB$ROOT;

CREATE USER c##bkp_admin
  IDENTIFIED BY "&APP_USER_PASSWORD";

GRANT SYSBACKUP TO c##bkp_admin;

