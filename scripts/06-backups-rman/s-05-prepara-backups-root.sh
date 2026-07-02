#!/bin/bash
# @Autor: Javier / HDM adaptado
# @Descripción: Crea los directorios base para estrategia de backups eMARKET

# Directorio para Block Change Tracking
mkdir -p /unam/bda/pf/backups/block-tracking

# Directorio para logs de RMAN
mkdir -p /unam/bda/pf/backups/rman-logs

# Permisos
chown -R oracle:oinstall /unam/bda/pf/backups
chmod -R 750 /unam/bda/pf/backups

echo "Directorios creados:"
ls -R /unam/bda/pf/backups
