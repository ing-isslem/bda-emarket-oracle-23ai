-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
-- @Autor Hector Dominguez
-- @Fecha 07/12/2025
-- @Descripcion Creación de la PDB PDB_PRODUCTOS a partir de PDB$SEED
--              Adaptado al Proyecto Final eMARKET

connect sys/&SYS_PASSWORD as sysdba

whenever sqlerror exit rollback

prompt === Creando la PDB PDB_PRODUCTOS ===

create pluggable database pdb_productos
  admin user pdbadm_productos identified by "&PDB_ADMIN_PASSWORD"
  path_prefix = '/opt/oracle/oradata/FREE/pdb_productos'
  file_name_convert = (
      '/opt/oracle/oradata/FREE/pdbseed/',
      '/opt/oracle/oradata/FREE/pdb_productos/'
  );

prompt === Abriendo la PDB PDB_PRODUCTOS ===
alter pluggable database pdb_productos open;

prompt === Guardando el estado de la PDB PDB_PRODUCTOS ===
alter pluggable database pdb_productos save state;

exit

