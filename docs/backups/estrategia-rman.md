# Estrategia RMAN

La estrategia propuesta usa un ciclo semanal de respaldos:

- Domingo: backup incremental nivel 0.
- Lunes a sábado: backup incremental nivel 1 cumulativo.
- Todos los backups incluyen archived redo logs.
- Política de retención: `RECOVERY WINDOW OF 14 DAYS`.
- Validación: `RESTORE DATABASE PREVIEW` en puntos de consulta.

Los scripts principales están en `scripts/06-backups-rman/`.
