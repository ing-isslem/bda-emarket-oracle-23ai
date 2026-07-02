# eMARKET Oracle 23ai Database Administration Project

Academic project for an Advanced Databases course, focused on the logical design, physical design, and implementation of an Oracle Database 23ai Free database for the **eMARKET** case study, an auction-based product marketplace.

The project implements an Oracle Multitenant architecture with functional separation into two PDBs: `PDB_PRODUCTOS` and `PDB_COMPRAS`. The solution includes scripts for CDB/PDB creation, module-based tablespaces, storage tier design, users with minimum required privileges, domain-specific DDL, initial data loading, daily activity simulation, FRA/ARCHIVELOG configuration, RMAN backups, and validation queries using Oracle data dictionary views.

## Objective

To model and implement a database for eMARKET, considering functional modularization, physical design through tablespaces, LOB handling for multimedia content, separation of sensitive data, backup strategy, and configuration validation through Oracle data dictionary views.

## Functional Architecture

| Module | PDB | Owner User | Responsibility |
|---|---|---|---|
| productos | `PDB_PRODUCTOS` | `usr_productos` | Users, buyers, sellers, products, photos, categories, statuses, status history, auctions, and offers. |
| compras | `PDB_COMPRAS` | `usr_compras` | Purchase orders, payments, invoices, cards, banks, shipping companies, shipment tracking, and reviews. |

## Physical Design

The physical design separates data, indexes, and LOBs into module-specific tablespaces. The structure follows a storage tier strategy:

| Module | Tablespace | Main Purpose |
|---|---|---|
| productos | `productos_c0_data_tbs` | OLTP tables for the products module. |
| productos | `productos_c0_idx_tbs` | PK/FK indexes and frequently used search indexes. |
| productos | `productos_c2_lob_tbs` | BLOB data for photos and video content. |
| compras | `compras_c0_data_tbs` | OLTP tables for the purchases module. |
| compras | `compras_c0_idx_tbs` | Indexes for the purchases module. |
| compras | `compras_c2_lob_tbs` | LOB data related to invoices or large objects. |

## Backup Strategy

The documented backup strategy uses RMAN with a weekly cycle:

- Level 0 incremental backup on Sunday.
- Level 1 cumulative incremental backups from Monday to Saturday.
- `BACKUP DATABASE PLUS ARCHIVELOG`.
- Retention policy based on a recovery window: `RECOVERY WINDOW OF 14 DAYS`.
- Validation through `RESTORE DATABASE PREVIEW`.

## Repository Structure

```text
.
├── docs/
│   ├── requerimientos/      # Case study and final project requirements
│   ├── reporte/             # Final project documentation
│   └── notas/               # Sanitized technical notes
├── assets/diagrams/         # Diagrams extracted from the documentation
├── scripts/
│   ├── 00-host/             # Container and filesystem preparation
│   ├── 01-cdb/              # CDB creation and configuration
│   ├── 02-pdbs/             # PDBs, tablespaces, and users
│   ├── 03-schema/           # Module-specific DDL
│   ├── 04-data/             # Initial data loading
│   ├── 05-daily-simulation/ # Daily workload simulation
│   ├── 06-backups-rman/     # RMAN backup scripts
│   └── 07-validation/       # Oracle data dictionary validation queries
└── legacy/                  # Original notes and corrections, preserved and sanitized
```

## Suggested Execution Order

> Note: the original Oracle/Docker environment is not included. These scripts document the implementation and may require path, password, and permission adjustments before being executed in a new environment.

1. `scripts/00-host/`
2. `scripts/01-cdb/`
3. `scripts/02-pdbs/`
4. `scripts/03-schema/productos/` and `scripts/03-schema/compras/`
5. `scripts/04-data/productos/` and `scripts/04-data/compras/`
6. `scripts/01-cdb/s-09-activa-block-change-tracking.sql`
7. `scripts/06-backups-rman/`
8. `scripts/05-daily-simulation/`
9. `scripts/07-validation/consultas-diccionario.sql`

## Security

Real passwords were removed and replaced with SQL*Plus variables or environment variables. To run the project locally, use `.env.example` as a reference and define your own values.

## Project Status

This repository is intended as academic and portfolio evidence. It does not include Oracle datafiles, physical backups, FRA files, or generated Oracle binary files.

## Technologies Used

- Oracle Database 23ai Free
- Oracle Multitenant Architecture
- SQL*Plus
- RMAN
- Docker
- Bash
- SQL
- Oracle Data Dictionary Views

## Author

Academic project developed as part of an Advanced Databases course at Facultad de Ingeniería, UNAM.
