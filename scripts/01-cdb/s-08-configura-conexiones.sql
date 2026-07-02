-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
connect sys/&SYS_PASSWORD as sysdba;
ALTER SESSION SET CONTAINER = CDB$ROOT;

--Temporalmente compartido

--alter system set dispatchers='(dispatchers=2)(protocol=tcp)';
--alter system set shared_servers=4;
--show parameter dispatchers;
--show parameter shared_servers;
--alter system register;


--Activar pool de conexiones

exec dbms_connection_pool.start_pool();
exec dbms_connection_pool.alter_param ('','MAXSIZE','50');
exec dbms_connection_pool.alter_param ('','MINSIZE','35');
exec dbms_connection_pool.alter_param ('','INACTIVITY_TIMEOUT','1800');
exec dbms_connection_pool.alter_param ('','MAX_THINK_TIME','1800');

