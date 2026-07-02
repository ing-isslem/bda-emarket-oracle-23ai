-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
-- @Autor: Javier
-- @Descripción: Habilita Block Change Tracking para acelerar backups incrementales

CONNECT sys/&SYS_PASSWORD AS SYSDBA;

-- Habilitar BCT usando un archivo fuera de la FRA pero dentro del proyecto
ALTER DATABASE ENABLE BLOCK CHANGE TRACKING
  USING FILE '/unam/bda/pf/backups/block-tracking/change_tracking01.bct';

-- Verificación
COLUMN status   FORMAT A10;
COLUMN filename FORMAT A80;

SELECT status, filename
FROM   v$block_change_tracking;
