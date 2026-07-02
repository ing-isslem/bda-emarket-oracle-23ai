#!/bin/bash
# @Autor Hector Dominguez
# @Fecha 26/11/2025
# @Descripcion Creación de un PFILE para la CDB FREE
#               (versión ajustada al proyecto eMARKET)

echo "1. Creando un archivo de parámetros básico"

# Establecer el SID
export ORACLE_SID=free

# Ruta del archivo PFILE
pfile=$ORACLE_HOME/dbs/init${ORACLE_SID}.ora

# Verificar si ya existe
if [ -f "${pfile}" ]; then
    read -p "El archivo ${pfile} ya existe, presiona [ENTER] para sobrescribir"
fi;

# Crear el contenido EXACTO del PFILE (fiel al original, solo ajustado)
echo \
"db_name=${ORACLE_SID}
memory_target=768M
db_domain=fi.unam
enable_pluggable_database=true

control_files=(
/unam/bda/pf/c0/d01/control01.ctl,
/unam/bda/pf/c0/d02/control02.ctl,
/unam/bda/pf/c3/d01/control03.ctl
)

# Destinos para redo logs (requisito del proyecto)
db_create_online_log_dest_1='/unam/bda/pf/c0/d01'
db_create_online_log_dest_2='/unam/bda/pf/c3/d01'

# Configuración obligatoria del proyecto: FRA
db_recovery_file_dest_size=1G
db_recovery_file_dest='/unam/bda/pf/c3/d01/fra'
db_flashback_retention_target = 30

" > $pfile

echo "Listo"
echo "Comprobando la existencia y contenido del PFILE"
echo ""
cat ${pfile}

