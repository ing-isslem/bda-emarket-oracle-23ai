-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
--@Autor: Héctor Domínguez
--@Fecha creación: 07/12/2025
--@Descripción: Crear el SPFILE a partir del PFILE para la instancia FREE
--              siguiendo el procedimiento de P-06 y aplicable al proyecto eMARKET.

-- Autenticarse como usuario SYS (contraseña definida en s-02)
connect sys/&SYS_PASSWORD as sysdba;

-- Crear el archivo SPFILE a partir del PFILE actual
create spfile from pfile;

-- Verificar la creación del archivo SPFILE
!ls ${ORACLE_HOME}/dbs/spfile${ORACLE_SID}.ora

