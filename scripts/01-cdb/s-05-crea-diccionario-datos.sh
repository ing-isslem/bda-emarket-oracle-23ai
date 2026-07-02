# NOTE: Credentials were replaced with environment variables for public repository safety.
#!/bin/bash
# @Autor: Héctor Domínguez
# @Fecha: 07/12/2025
# @Descripción: Creación del diccionario de datos Oracle para la CDB FREE
#               Adaptado al Proyecto Final eMARKET (basado en P-06)

echo "=== Creando carpeta de logs ==="
mkdir -p /tmp/dd-logs

echo "=== Ejecutando catcdb.pl (esto puede tardar ~1 hora) ==="

cd $ORACLE_HOME/rdbms/admin

perl -I $ORACLE_HOME/rdbms/admin \
  $ORACLE_HOME/rdbms/admin/catcdb.pl \
  --logDirectory /tmp/dd-logs \
  --logFilename dd.log \
  --logErrorsFilename dderror.log

if [ $? -ne 0 ]; then
  echo "ERROR: catcdb.pl falló. Revisar /tmp/dd-logs/dderror.log"
  exit 1
fi

echo "=== Ejecutando dbms_dictionary_check ==="

sqlplus -s sys/${SYS_PASSWORD} as sysdba << EOF
set serveroutput on
exec dbms_dictionary_check.full;
EOF

echo "=== Proceso completado. Revisar /tmp/dd-logs ==="

