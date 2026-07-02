-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
-- @Autor Hector Dominguez
-- @Fecha 07/12/2025
-- @Descripcion Creacion de la CDB FREE usando CREATE DATABASE
--              adaptado al diseño físico del Proyecto Final eMARKET

-- Autenticarse como usuario SYS
connect sys/&SYS_PASSWORD as sysdba

whenever sqlerror exit rollback

startup nomount

create database free
  user sys identified by "&SYS_PASSWORD"
  user system identified by "&SYS_PASSWORD"
  logfile group 1 (
    '/unam/bda/pf/c0/d01/app/oracle/oradata/FREE/redo01a.log',
    '/unam/bda/pf/c3/d01/app/oracle/oradata/FREE/redo01b.log',
    '/unam/bda/pf/c0/d02/app/oracle/oradata/FREE/redo01c.log') size 50m blocksize 512,
  group 2 (
    '/unam/bda/pf/c0/d01/app/oracle/oradata/FREE/redo02a.log',
    '/unam/bda/pf/c3/d01/app/oracle/oradata/FREE/redo02b.log',
    '/unam/bda/pf/c0/d02/app/oracle/oradata/FREE/redo02c.log') size 50m blocksize 512,
  group 3 (
    '/unam/bda/pf/c0/d01/app/oracle/oradata/FREE/redo03a.log',
    '/unam/bda/pf/c3/d01/app/oracle/oradata/FREE/redo03b.log',
    '/unam/bda/pf/c0/d02/app/oracle/oradata/FREE/redo03c.log') size 50m blocksize 512
  maxloghistory 1
  maxlogfiles 16
  maxlogmembers 3
  maxdatafiles 1024
  character set AL32UTF8
  national character set AL16UTF16
  extent management local
  datafile '/opt/oracle/oradata/FREE/system01.dbf'
    size 500m autoextend on next 10m maxsize unlimited
  sysaux datafile '/opt/oracle/oradata/FREE/sysaux01.dbf'
    size 300m autoextend on next 10m maxsize unlimited
  default tablespace users
    datafile '/opt/oracle/oradata/FREE/users01.dbf'
    size 50m autoextend on next 10m maxsize unlimited
  default temporary tablespace tempts1
    tempfile '/opt/oracle/oradata/FREE/temp01.dbf'
    size 20m autoextend on next 1m maxsize unlimited
  undo tablespace undotbs1
    datafile '/opt/oracle/oradata/FREE/undotbs01.dbf'
    size 100m autoextend on next 5m maxsize unlimited
  enable pluggable database
  seed
    file_name_convert = (
      '/opt/oracle/oradata/FREE',
      '/opt/oracle/oradata/FREE/pdbseed')
    system datafiles size 250m autoextend on next 10m maxsize unlimited
    sysaux datafiles size 200m autoextend on next 10m maxsize unlimited
  local undo on
;

alter user sys identified by "&PDB_ADMIN_PASSWORD";
alter user system identified by "&PDB_ADMIN_PASSWORD";

exit

