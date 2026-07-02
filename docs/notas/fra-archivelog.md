NOTE: Credentials were replaced with placeholders for public repository safety.
//la FRA ya se configuró al crear la BD (espacio = 1 gb)
//El espacio lo ampliaremos ya que usaremos 72 hrs para flashback (viene explicado en el doc)


//----Una de las copias del archivo de control deberá almacenarse en la FRA----

shutdown immediate;
exit;

sudo mkdir -p /unam/bda/pf/c3/d01/fra/FREE/controlfile

sudo cp /unam/bda/pf/c3/d01/control03.ctl /unam/bda/pf/c3/d01/fra/FREE/controlfile/control03.ctl

su -l root
chown oracle:oinstall /unam/bda/pf/c3/d01/fra/FREE/controlfile/control03.ctl
chmod 600 /unam/bda/pf/c3/d01/fra/FREE/controlfile/control03.ctl


su -l javier 
sqlplus sys/&SYS_PASSWORD as sysdba

startup nomount;

ALTER SYSTEM SET control_files =
'/unam/bda/pf/c0/d01/control01.ctl',
'/unam/bda/pf/c0/d02/control02.ctl',
'/unam/bda/pf/c3/d01/fra/FREE/controlfile/control03.ctl'
SCOPE=SPFILE;

shutdown immediate;
startup;

SHOW PARAMETER control_files;  -> El control03 deberia de estar en la fra


//--Un miembro de cada grupo de los Online Redo Logs deberá ubicarse en la FRA------------

su -l root
mkdir -p /unam/bda/pf/c3/d01/fra/FREE/onlinelog
chmod 750 /unam/bda/pf/c3/d01/fra/FREE/onlinelog
chown oracle:oinstall /unam/bda/pf/c3/d01/fra/FREE/onlinelog

--Grupo1
ALTER DATABASE DROP LOGFILE MEMBER
'/unam/bda/pf/c3/d01/app/oracle/oradata/FREE/redo01b.log';
ALTER DATABASE ADD LOGFILE MEMBER
'/unam/bda/pf/c3/d01/fra/FREE/onlinelog/redo01_fra.log'
  TO GROUP 1;

--Grupo2
ALTER DATABASE DROP LOGFILE MEMBER
'/unam/bda/pf/c3/d01/app/oracle/oradata/FREE/redo02b.log';
ALTER DATABASE ADD LOGFILE MEMBER
'/unam/bda/pf/c3/d01/fra/FREE/onlinelog/redo02_fra.log'
  TO GROUP 2;

--Grupo3
ALTER DATABASE DROP LOGFILE MEMBER
'/unam/bda/pf/c3/d01/app/oracle/oradata/FREE/redo03b.log';
ALTER DATABASE ADD LOGFILE MEMBER
'/unam/bda/pf/c3/d01/fra/FREE/onlinelog/redo03_fra.log'
  TO GROUP 3;

PROBABLEMENTE alguno marque error por que es el log actual
 ->ERROR at line 1:
ORA-01609: log 2 is the current log for thread 1 - cannot drop members

EJECUTAR lo siguiente para verificar el log actual, el grupo con valor CURRENTE marca error

SELECT group#, status
  2  FROM   v$log
  3  ORDER  BY group#;

    GROUP# STATUS
---------- ----------------
	 1 INACTIVE
	 2 CURRENT
	 3 INACTIVE

Ejecuta esta linea para cambiar de log, y vuelve a intentar correr los ALTER de ese grupo

ALTER SYSTEM SWITCH LOGFILE;

Para verificar que todo quedó bien, ejecuta lo siguiente, cada grupo debe tener un archivo en fra

COLUMN member FORMAT A80
sys@free> 
sys@free> SELECT group#, member
  2  FROM   v$logfile
  3  ORDER  BY group#, member;


-----Una las copias de los Archive Redo Logs deberá ubicarse en la FRA -------
SHUTDOWN IMMEDIATE;

STARTUP MOUNT;

ALTER DATABASE ARCHIVELOG;

ALTER DATABASE OPEN;

ARCHIVE LOG LIST;

ALTER SYSTEM SET LOG_ARCHIVE_DEST_1 =
  'LOCATION=USE_DB_RECOVERY_FILE_DEST
   VALID_FOR=(ONLINE_LOGFILE,ALL_ROLES)
   DB_UNIQUE_NAME=FREE'
  SCOPE=BOTH;

SHOW PARAMETER log_archive_dest_1;

ejecutar lo siguiente para validar 
SELECT dest_id, destination, status FROM v$archive_dest WHERE status <> 'INACTIVE';

debes de ver algo asi:

 DEST_ID
----------
DESTINATION
--------------------------------------------------------------------------------
STATUS
---------
	 1
USE_DB_RECOVERY_FILE_DEST
VALID


------Habilitar el uso de Flashback logs, proponer un periodo de retención-------
(la base debe esatr en modo archivelog)

sqlplus sys/&SYS_PASSWORD as sysdba

--aumentamos el tamaño de la fra para un periodo de retencion de 72 hrs
ALTER SYSTEM SET db_recovery_file_dest_size = 3G SCOPE=BOTH;

--72 hrs
ALTER SYSTEM SET db_flashback_retention_target = 4320 SCOPE=BOTH;

SHUTDOWN IMMEDIATE;
STARTUP MOUNT;

ALTER DATABASE FLASHBACK ON;

ALTER DATABASE OPEN;

--para verificar
SELECT flashback_on FROM v$database;
 -> yes

SELECT file_type, percent_space_used, percent_space_reclaimable 
FROM   v$recovery_area_usage
ORDER BY file_type;
    -> Deben de tener valores
    ARCHIVED LOG                      .34                     0
FLASHBACK LOG                    3.26                     0



-----Todos los respaldos deberán almacenarse en la FRA. (Archivos de control, archivos de parámetros, backups de tipo BackupSet, backups del tipo Copy)-------

--entrar a rman

su -l oracle

rman target /

CONFIGURE CONTROLFILE AUTOBACKUP ON;
CONFIGURE CONTROLFILE AUTOBACKUP FORMAT FOR DEVICE TYPE DISK TO '%F';
CONFIGURE CHANNEL DEVICE TYPE DISK FORMAT '%U';
 
--para vlidar
SHOW ALL;

