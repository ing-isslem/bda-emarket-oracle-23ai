# eMARKET Oracle 23ai Database Administration Project

Proyecto académico de Bases de Datos Avanzadas enfocado en el diseño lógico, diseño físico e implementación de una base de datos Oracle Database 23ai Free para el caso de estudio **eMARKET**, una plataforma de venta de productos mediante subastas.

El proyecto implementa una arquitectura Oracle Multitenant con separación funcional en dos PDBs: `PDB_PRODUCTOS` y `PDB_COMPRAS`. La solución incluye scripts de creación de CDB/PDBs, tablespaces por módulo y capa de almacenamiento, usuarios con privilegios mínimos, DDL por dominio, carga inicial de datos, simulación de actividad diaria, configuración de FRA/ARCHIVELOG, respaldos RMAN y consultas de validación al diccionario de datos.

## Objetivo

Modelar e implementar una base de datos para eMARKET considerando modularización funcional, diseño físico por tablespaces, manejo de LOBs para contenido multimedia, separación de datos sensibles, estrategia de respaldos y validación de configuración mediante vistas del diccionario de datos.

## Arquitectura funcional

| Módulo | PDB | Usuario owner | Responsabilidad |
|---|---|---|---|
| productos | `PDB_PRODUCTOS` | `usr_productos` | Usuarios, compradores, vendedores, productos, fotos, categorías, status, históricos, subastas y ofertas. |
| compras | `PDB_COMPRAS` | `usr_compras` | Órdenes de compra, pagos, facturación, tarjetas, bancos, paquetería, monitoreo de envíos y reseñas. |

## Diseño físico

El diseño físico separa datos, índices y LOBs en tablespaces específicos por módulo. La estructura sigue una lógica de storage tiers:

| Módulo | Tablespace | Uso principal |
|---|---|---|
| productos | `productos_c0_data_tbs` | Tablas OLTP del módulo productos. |
| productos | `productos_c0_idx_tbs` | Índices PK/FK y búsquedas frecuentes. |
| productos | `productos_c2_lob_tbs` | BLOBs de fotos y video. |
| compras | `compras_c0_data_tbs` | Tablas OLTP del módulo compras. |
| compras | `compras_c0_idx_tbs` | Índices del módulo compras. |
| compras | `compras_c2_lob_tbs` | LOBs asociados a facturación u objetos grandes. |

## Estrategia de respaldos

La estrategia documentada usa RMAN con un ciclo semanal:

- Backup incremental nivel 0 el domingo.
- Backups incrementales nivel 1 cumulativos de lunes a sábado.
- `BACKUP DATABASE PLUS ARCHIVELOG`.
- Política de retención por ventana: `RECOVERY WINDOW OF 14 DAYS`.
- Validación mediante `RESTORE DATABASE PREVIEW`.

## Estructura del repositorio

```text
.
├── docs/
│   ├── requerimientos/      # Caso de estudio y documento de proyecto final
│   ├── reporte/             # Documentación final entregada
│   └── notas/               # Notas técnicas operativas sanitizadas
├── assets/diagrams/         # Diagramas extraídos de la documentación
├── scripts/
│   ├── 00-host/             # Preparación del contenedor y filesystem
│   ├── 01-cdb/              # Creación y configuración de CDB
│   ├── 02-pdbs/             # PDBs, tablespaces y usuarios
│   ├── 03-schema/           # DDL por módulo
│   ├── 04-data/             # Carga inicial de datos
│   ├── 05-daily-simulation/ # Simulación de carga diaria
│   ├── 06-backups-rman/     # Backups RMAN
│   └── 07-validation/       # Consultas al diccionario de datos
└── legacy/                  # Notas/correcciones originales conservadas y sanitizadas
```

## Orden sugerido de ejecución

> Nota: el entorno original ya no se incluye. Estos scripts documentan la implementación y pueden requerir ajustes de rutas, contraseñas y permisos antes de ejecutarse en un ambiente nuevo.

1. `scripts/00-host/`
2. `scripts/01-cdb/`
3. `scripts/02-pdbs/`
4. `scripts/03-schema/productos/` y `scripts/03-schema/compras/`
5. `scripts/04-data/productos/` y `scripts/04-data/compras/`
6. `scripts/01-cdb/s-09-activa-block-change-tracking.sql`
7. `scripts/06-backups-rman/`
8. `scripts/05-daily-simulation/`
9. `scripts/07-validation/consultas-diccionario.sql`

## Seguridad

Las contraseñas reales fueron removidas y sustituidas por variables de SQL*Plus o variables de entorno. Para ejecutar localmente, usa `.env.example` como referencia y define tus propios valores.

## Estado del proyecto

Este repositorio está preparado como evidencia académica y de portafolio. No incluye datafiles, backups físicos, FRA ni archivos binarios generados por Oracle.
