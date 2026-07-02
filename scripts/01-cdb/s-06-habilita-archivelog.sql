-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
--en linux como root

--mkdir -p /unam/bda/pf/c0/d02/archivelog
--chown oracle:oinstall /unam/bda/pf/c0/d02/archivelog
--chmod 750 /unam/bda/pf/c0/d02/archivelog


connect sys/&SYS_PASSWORD as sysdba;
--poner en modo archivelog

SHUTDOWN IMMEDIATE;
STARTUP MOUNT;
ALTER DATABASE ARCHIVELOG;
ALTER DATABASE OPEN;
ARCHIVE LOG LIST;

--El dest_1 ya se configuró en el script anterior (FRA)

--dest_2

ALTER SYSTEM SET LOG_ARCHIVE_DEST_2 =
  'LOCATION=/unam/bda/pf/c0/d02/archivelog
   VALID_FOR=(ONLINE_LOGFILE,ALL_ROLES)
   DB_UNIQUE_NAME=FREE'
  SCOPE=BOTH;

-- verificamos
SELECT dest_id, destination, status, error
FROM   v$archive_dest
WHERE  status <> 'INACTIVE';

--obligamos una escritura para probar
ALTER SYSTEM SWITCH LOGFILE;
ALTER SYSTEM SWITCH LOGFILE;


--debes de ver datos en estas rutas (root), la primer ruta ya se verifico en el script de la fra
--ls /unam/bda/pf/c3/d01/fra/FREE/archivelog
--ls /unam/bda/pf/c0/d02/archivelog

