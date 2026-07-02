#!/bin/bash

--@Autor: Héctor Domínguez
--@Fecha creación: 07/12/2025
--@Descripción: Crear archivo de password para el proyecto final.

echo "=============================================================="
echo " Creación del archivo de passwords para Oracle"
echo "=============================================================="

echo "ORACLE_HOME = $ORACLE_HOME"
echo "ORACLE_SID  = $ORACLE_SID"

echo "Creando archivo de password..."
orapwd file=$ORACLE_HOME/dbs/orapw$ORACLE_SID password=${SYS_PASSWORD:-change_me} force=y

echo "=============================================================="
ls -l $ORACLE_HOME/dbs/orapw$ORACLE_SID
echo "=============================================================="

echo "Archivo de passwords creado correctamente."

