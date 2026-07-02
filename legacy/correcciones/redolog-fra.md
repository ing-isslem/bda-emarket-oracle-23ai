--como sys en cbdroot

--para ver rutas 
SELECT group#, member, is_recovery_dest_file FROM v$logfile ORDER BY group#, member;

--ver cual esta current
SELECT group#, status FROM v$log;

    GROUP# STATUS
---------- ----------------
	 1 ACTIVE
	 2 CURRENT
	 3 ACTIVE

--Borrar los no current
ALTER DATABASE DROP LOGFILE MEMBER '/unam/bda/pf/c3/d01/fra/FREE/onlinelog/redo03_fra.log';

--ejecutar para cambiar de current
ALTER SYSTEM SWITCH LOGFILE;

--borrar el faltante
ALTER DATABASE DROP LOGFILE MEMBER .....


--confirmar que ya no existen 
SELECT group#, member, is_recovery_dest_file FROM v$logfile ORDER BY group#, member;

--borrarlos desde el SO
rm -f /unam/bda/pf/c3/d01/fra/FREE/onlinelog/redo01_fra.log
rm -f /unam/bda/pf/c3/d01/fra/FREE/onlinelog/redo02_fra.log
rm -f /unam/bda/pf/c3/d01/fra/FREE/onlinelog/redo03_fra.log


-- vaciar estos parametros 
show parameter db_create_online_log_dest;

ALTER SYSTEM SET db_create_online_log_dest_1 = '' SCOPE=BOTH;
    ...

--verificar que apunte a la fra
SHOW PARAMETER db_recovery_file_dest;


--creearemos 3 grupos mas y borraremos los anteriores
--Como no indicamos ruta, se crea el primer miembro en FRA
ALTER DATABASE ADD LOGFILE GROUP 4 SIZE 50M BLOCKSIZE 512;
ALTER DATABASE ADD LOGFILE GROUP 5 SIZE 50M BLOCKSIZE 512;  
ALTER DATABASE ADD LOGFILE GROUP 6 SIZE 50M BLOCKSIZE 512;

--verficar que marque YES
SELECT group#, member, is_recovery_dest_file FROM v$logfile ORDER BY group#, member;

--multiplexacion segun nuestros discos
ALTER DATABASE ADD LOGFILE MEMBER '' TO GROUP 4;
ALTER DATABASE ADD LOGFILE MEMBER '' TO GROUP 4;

ALTER DATABASE ADD LOGFILE MEMBER '' TO GROUP 5;
ALTER DATABASE ADD LOGFILE MEMBER '' TO GROUP 5;

ALTER DATABASE ADD LOGFILE MEMBER '' TO GROUP 6;
ALTER DATABASE ADD LOGFILE MEMBER '' TO GROUP 6;

--verificar grupos
SELECT group#, member, is_recovery_dest_file FROM v$logfile ORDER BY group#, member;

--borrar grupos antiguos 1,2 y 3, recuerda verificar current

--ver cual esta current
SELECT group#, status FROM v$log;

    GROUP# STATUS
---------- ----------------
	 1 ACTIVE
	 2 CURRENT
	 3 ACTIVE

--ejecutar para cambiar de current
ALTER SYSTEM SWITCH LOGFILE;

--borrar
ALTER DATABASE DROP LOGFILE GROUP 1;
ALTER DATABASE DROP LOGFILE GROUP 2;
ALTER DATABASE DROP LOGFILE GROUP 3;

--confirmar que ya no existen 
SELECT group#, member, is_recovery_dest_file FROM v$logfile ORDER BY group#, member;

--borrarlos del SO
rm -f /unam/bda/pf/c0/d01/app/oracle/oradata/FREE/redo01a.log

rm -f /unam/bda/pf/c0/d02/app/oracle/oradata/FREE/redo01c.log

rm -f /unam/bda/pf/c0/d01/app/oracle/oradata/FREE/redo02a.log

rm -f /unam/bda/pf/c0/d02/app/oracle/oradata/FREE/redo02c.log

rm -f /unam/bda/pf/c0/d01/app/oracle/oradata/FREE/redo03a.log

rm -f /unam/bda/pf/c0/d02/app/oracle/oradata/FREE/redo03c.log

--ejecutar para activar los nuevos
ALTER SYSTEM SWITCH LOGFILE;
ALTER SYSTEM CHECKPOINT;


