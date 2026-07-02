#!/bin/bash
# @Autor Hector Dominguez
# @Fecha 07/12/2025
# @Descripcion Creación de directorios para la CDB FREE (Proyecto eMARKET)

echo "=== Creando directorios de data files (cdb$root) ==="

cd /opt/oracle
mkdir -p oradata/${ORACLE_SID^^}
chown -R oracle:oinstall oradata
chmod -R 750 oradata

echo "=== Creando directorio para pdb$seed ==="

cd /opt/oracle/oradata/${ORACLE_SID^^}
mkdir -p pdbseed
chown oracle:oinstall pdbseed
chmod 750 pdbseed

echo "=== Creando directorios para control files y redo logs (Proyecto Final) ==="

# C0 – Disco rápido para datafiles, control01 y redo logs primarios
cd ${UNAM_HOME}/bda/pf/c0/d01
mkdir -p app/oracle/oradata/${ORACLE_SID^^}
chown -R oracle:oinstall app
chmod -R 750 app

# C0 – Segundo disco para control02
cd ${UNAM_HOME}/bda/pf/c0/d02
mkdir -p app/oracle/oradata/${ORACLE_SID^^}
chown -R oracle:oinstall app
chmod -R 750 app

# C3 – FRA y control03, también se colocan los redo logs espejo
cd ${UNAM_HOME}/bda/pf/c3/d01
mkdir -p app/oracle/oradata/${ORACLE_SID^^}
chown -R oracle:oinstall app
chmod -R 750 app

echo "Mostrando directorio de data files"
ls -l /opt/oracle/oradata

echo "Mostrando directorios para control files y Redo Logs"
ls -l ${UNAM_HOME}/bda/pf/*/d*/app/oracle/oradata

