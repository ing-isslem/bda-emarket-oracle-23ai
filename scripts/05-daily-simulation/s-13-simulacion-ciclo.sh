# NOTE: Credentials were replaced with environment variables for public repository safety.
#!/bin/bash
# =====================================================================
#  Proyecto Final – Bases de Datos Avanzadas
#  Simulación de carga diaria y ciclo semanal de backups
#
#  Estrategia:
#    - Domingo : Backup incremental nivel 0
#    - Lunes–Sábado : Backup incremental nivel 1 CUMULATIVO
#
#  Puntos de consulta RMAN:
#    1) Después del L0 (domingo)
#    2) Después del L1 cumulativo (miércoles)
#    3) Consulta final: política de retención (report obsolete)
# =====================================================================

set -euo pipefail

export ORACLE_SID=free
export NLS_DATE_FORMAT='YYYY/MM/DD HH24:MI:SS'

run_sql() {
  local conn="$1"
  local script="$2"
  local label="$3"

  echo "==> Ejecutando ${label}"
  sqlplus -s "${conn}" <<EOF
whenever sqlerror exit sql.sqlcode rollback
set echo on
set feedback on
set serveroutput on
@${script}
exit
EOF
}

run_rman_cmdfile() {
  local cmdfile="$1"
  local label="$2"

  echo "==> Ejecutando ${label}"
  rman target / <<EOF
set echo on;
@${cmdfile}
exit failure;
EOF
}

run_rman_inline() {
  local label="$1"
  local cmd="$2"

  echo "==> ${label}"
  rman target / <<EOF
set echo on;
${cmd}
exit failure;
EOF
}

echo "=============================================================="
echo " INICIANDO SIMULACIÓN SEMANAL DE BACKUPS – eMARKET"
echo "=============================================================="

# ---------------------------------------------------------------------
# DOMINGO – CARGA + BACKUP L0
# ---------------------------------------------------------------------
echo
echo "==================== DOMINGO ===================="

run_sql "usr_productos/${PRODUCTOS_PASSWORD}@pdb_productos" "s-daily-productos.sql" "carga diaria PDB_PRODUCTOS"
run_sql "usr_compras/${COMPRAS_PASSWORD}@pdb_compras"     "s-daily-compras.sql"   "carga diaria PDB_COMPRAS"

run_rman_cmdfile "./s-0x-backup-0-ordinario.rman" "BACKUP INCREMENTAL NIVEL 0"

# =================== PUNTO DE CONSULTA 1 ===================
echo
echo "=============================================================="
echo " PUNTO DE CONSULTA 1 – Estado tras BACKUP L0 (DOMINGO)"
echo "=============================================================="
run_rman_inline "restore database preview (DOMINGO)" "restore database preview;"

# ---------------------------------------------------------------------
# LUNES A SÁBADO – CARGA + BACKUP L1 CUMULATIVO
# ---------------------------------------------------------------------
dias=("LUNES" "MARTES" "MIERCOLES" "JUEVES" "VIERNES" "SABADO")

for dia in "${dias[@]}"; do
  echo
  echo "==================== ${dia} ===================="

  run_sql "usr_productos/${PRODUCTOS_PASSWORD}@pdb_productos" "s-daily-productos.sql" "carga diaria PDB_PRODUCTOS"
  run_sql "usr_compras/${COMPRAS_PASSWORD}@pdb_compras"     "s-daily-compras.sql"   "carga diaria PDB_COMPRAS"

  run_rman_cmdfile "./s-0x-backup-1-cumul-ordinario.rman" "BACKUP INCREMENTAL NIVEL 1 CUMULATIVO"

  # =================== PUNTO DE CONSULTA 2 ===================
  if [ "${dia}" = "MIERCOLES" ]; then
    echo
    echo "=============================================================="
    echo " PUNTO DE CONSULTA 2 – Estado tras BACKUP L1 CUMULATIVO (MIÉRCOLES)"
    echo "=============================================================="
    run_rman_inline "restore database preview (MIERCOLES)" "restore database preview;"
  fi
done

# ---------------------------------------------------------------------
# CONSULTA FINAL – POLÍTICA DE RETENCIÓN
# ---------------------------------------------------------------------
echo
echo "=============================================================="
echo " CONSULTA FINAL – BACKUPS OBSOLETOS SEGÚN POLÍTICA DE RETENCIÓN"
echo "=============================================================="
run_rman_inline "report obsolete (FINAL)" "report obsolete;"

echo
echo "=============================================================="
echo " SIMULACIÓN SEMANAL FINALIZADA CORRECTAMENTE"
echo "=============================================================="

