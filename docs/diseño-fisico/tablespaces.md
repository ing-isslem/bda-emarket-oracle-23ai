# Diseño físico de tablespaces

El diseño físico separa datos OLTP, índices y segmentos LOB por módulo y por capa de almacenamiento.

## productos

| Tablespace | Ruta | Uso |
|---|---|---|
| `productos_c0_data_tbs` | `/unam/bda/pf/c0/d04/productos_c0_data_01.dbf` | Tablas OLTP de productos. |
| `productos_c0_idx_tbs` | `/unam/bda/pf/c0/d05/productos_c0_idx_01.dbf` | Índices PK/FK del módulo. |
| `productos_c2_lob_tbs` | `/unam/bda/pf/c2/d01/productos_c2_lob_01.dbf` | LOBs: `USUARIO.FOTO`, `FOTO.FOTO`, `PRODUCTO.VIDEO`. |

## compras

| Tablespace | Ruta | Uso |
|---|---|---|
| `compras_c0_data_tbs` | `/unam/bda/pf/c0/d01/compras_c0_data_01.dbf` | Tablas OLTP de compras. |
| `compras_c0_idx_tbs` | `/unam/bda/pf/c0/d02/compras_c0_idx_01.dbf` | Índices PK/FK del módulo. |
| `compras_c2_lob_tbs` | `/unam/bda/pf/c2/d02/compras_c2_lob_01.dbf` | LOBs del módulo compras. |
