-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
-- Ejecutar después de haber creado tablas y usuarios

CONNECT sys/&SYS_PASSWORD AS sysdba;

------------------------------------------------------------
-- PERMISOS DE SOLO LECTURA - PDB_PRODUCTOS
------------------------------------------------------------
ALTER SESSION SET CONTAINER = PDB_PRODUCTOS;

GRANT SELECT ON usr_productos.CATEGORIA                 TO rep_productos;
GRANT SELECT ON usr_productos.USUARIO                   TO rep_productos;
GRANT SELECT ON usr_productos.OCUPACION                 TO rep_productos;
GRANT SELECT ON usr_productos.COMPRADOR                 TO rep_productos;
GRANT SELECT ON usr_productos.COMPRADOR_TELEFONO        TO rep_productos;
GRANT SELECT ON usr_productos.VENDEDOR                  TO rep_productos;
GRANT SELECT ON usr_productos.STATUS_PRODUCTO           TO rep_productos;
GRANT SELECT ON usr_productos.PRODUCTO                  TO rep_productos;
GRANT SELECT ON usr_productos.FOTO                      TO rep_productos;
GRANT SELECT ON usr_productos.HISTORICO_STATUS_PRODUCTO TO rep_productos;
GRANT SELECT ON usr_productos.SUBASTA                   TO rep_productos;
GRANT SELECT ON usr_productos.OFERTA                    TO rep_productos;


------------------------------------------------------------
-- PERMISOS DE SOLO LECTURA - PDB_COMPRAS
------------------------------------------------------------
ALTER SESSION SET CONTAINER = PDB_COMPRAS;

GRANT SELECT ON usr_compras.BANCO        TO rep_compras;
GRANT SELECT ON usr_compras.PAQUETERIA   TO rep_compras;
GRANT SELECT ON usr_compras.ORDEN_COMPRA TO rep_compras;
GRANT SELECT ON usr_compras.FACTURA      TO rep_compras;
GRANT SELECT ON usr_compras.MONITOREO    TO rep_compras;
GRANT SELECT ON usr_compras.TARJETA      TO rep_compras;
GRANT SELECT ON usr_compras.PAGO         TO rep_compras;
GRANT SELECT ON usr_compras.RESENA       TO rep_compras;

