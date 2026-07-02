-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
-- @Autor Hector Dominguez
-- @Fecha 07/12/2025
-- @Descripcion Creación de la PDB PDB_COMPRAS a partir de PDB$SEED
--              Adaptado al Proyecto Final eMARKET

connect sys/&SYS_PASSWORD as sysdba

whenever sqlerror exit rollback

prompt === Creando la PDB PDB_COMPRAS ===

create pluggable database pdb_compras
  admin user pdbadm_compras identified by "&PDB_ADMIN_PASSWORD"
  path_prefix = '/opt/oracle/oradata/FREE/pdb_compras'
  file_name_convert = (
      '/opt/oracle/oradata/FREE/pdbseed/',
      '/opt/oracle/oradata/FREE/pdb_compras/'
  );

prompt === Abriendo la PDB PDB_COMPRAS ===
alter pluggable database pdb_compras open;

prompt === Guardando el estado de la PDB PDB_COMPRAS ===
alter pluggable database pdb_compras save state;

exit

