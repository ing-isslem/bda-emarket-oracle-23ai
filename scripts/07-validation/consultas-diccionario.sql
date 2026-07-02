-- Consultas de validación para el proyecto eMARKET Oracle 23ai.
-- Ejecutar desde CDB$ROOT como SYSDBA.

SET LINESIZE 220
SET PAGESIZE 100
COLUMN name FORMAT A30
COLUMN file_name FORMAT A120
COLUMN tablespace_name FORMAT A35
COLUMN username FORMAT A30
COLUMN owner FORMAT A30
COLUMN segment_name FORMAT A40

PROMPT A. Datos generales de la instancia
SELECT host_name, instance_name, version, status, database_status, active_state, con_id
FROM v$instance;

PROMPT B. Datos generales de la CDB
SELECT name, created, log_mode, open_mode, platform_name, current_scn, flashback_on, cdb
FROM v$database;

PROMPT C. PDBs de la CDB
SELECT con_id, name, open_mode, ROUND(total_size/1024/1024/1024, 2) AS total_size_gb
FROM v$pdbs
ORDER BY con_id;

PROMPT D. Tablespaces en toda la CDB
SELECT con_id, tablespace_name, status, contents, extent_management, segment_space_management, bigfile, encrypted
FROM cdb_tablespaces
ORDER BY con_id, tablespace_name;

PROMPT E. Datafiles en toda la CDB
SELECT con_id, tablespace_name, file_id, file_name, ROUND(bytes/1024/1024,2) AS size_mb, autoextensible, online_status
FROM cdb_data_files
ORDER BY con_id, tablespace_name, file_id;

PROMPT F. Características de grupos de redo logs
SELECT group#, sequence#, members, archived, status, con_id
FROM v$log
ORDER BY group#;

PROMPT G. Miembros de redo logs
SELECT group#, status, type, member, is_recovery_dest_file, con_id
FROM v$logfile
ORDER BY group#, member;

PROMPT H. Copias de archivos de control
SELECT con_id, status, name, is_recovery_dest_file
FROM v$controlfile;

PROMPT I. Archived redo logs generados
SELECT recid, name, dest_id, sequence#, completion_time, is_recovery_dest_file, backup_count, con_id
FROM v$archived_log
ORDER BY recid;

PROMPT J. Uso de FRA
SELECT file_type, percent_space_used, percent_space_reclaimable, number_of_files, con_id
FROM v$flash_recovery_area_usage;

PROMPT K. Backup pieces generadas
SELECT bp_key, recid, backup_type, status, device_type, compressed, tag,
       ROUND(bytes/1024/1024,2) AS size_mb, completion_time
FROM v$backup_piece
ORDER BY completion_time;

PROMPT L. Total de backups por tipo
SELECT backup_type, COUNT(*) AS total_backups, ROUND(SUM(bytes)/1024/1024,2) AS total_mb
FROM v$backup_piece
GROUP BY backup_type
ORDER BY backup_type;

PROMPT M. Image copies por tag
SELECT tag, COUNT(*) AS total_archivos, ROUND(SUM(bytes)/1024/1024,2) AS total_mb
FROM v$datafile_copy
GROUP BY tag
ORDER BY tag;

PROMPT N. Usuarios del proyecto
SELECT con_id, username, account_status, default_tablespace, temporary_tablespace, common
FROM cdb_users
WHERE username IN ('USR_PRODUCTOS','REP_PRODUCTOS','USR_COMPRAS','REP_COMPRAS','C##BKP_ADMIN')
ORDER BY con_id, username;

PROMPT O. Cuotas por usuario
SELECT q.con_id, u.username, q.tablespace_name, ROUND(q.bytes/1024/1024,2) AS charged_mb, q.max_bytes
FROM cdb_ts_quotas q
JOIN cdb_users u ON q.username = u.username AND q.con_id = u.con_id
WHERE u.username IN ('USR_PRODUCTOS','REP_PRODUCTOS','USR_COMPRAS','REP_COMPRAS')
ORDER BY q.con_id, u.username, q.tablespace_name;

PROMPT P. Segmentos del proyecto por tablespace
SELECT con_id, owner, tablespace_name, segment_type, COUNT(*) AS total_segmentos,
       SUM(extents) AS total_extensiones, ROUND(SUM(bytes)/1024/1024,2) AS total_mb
FROM cdb_segments
WHERE owner IN ('USR_PRODUCTOS','USR_COMPRAS')
GROUP BY con_id, owner, tablespace_name, segment_type
ORDER BY con_id, owner, tablespace_name, segment_type;

PROMPT Q. Total reservado por objetos del proyecto
SELECT owner, ROUND(SUM(bytes)/1024/1024,2) AS total_mb
FROM cdb_segments
WHERE owner IN ('USR_PRODUCTOS','USR_COMPRAS')
GROUP BY owner;
