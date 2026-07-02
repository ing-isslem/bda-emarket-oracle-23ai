-- s-07-status-producto.sql
ALTER SESSION SET CONTAINER = pdb_productos;

BEGIN
    INSERT INTO status_producto (status_id, fecha, clave, descripcion)
    VALUES (1, SYSTIMESTAMP, 'REG', 'Producto registrado');

    INSERT INTO status_producto (status_id, fecha, clave, descripcion)
    VALUES (2, SYSTIMESTAMP, 'OFE', 'Producto en oferta');

    INSERT INTO status_producto (status_id, fecha, clave, descripcion)
    VALUES (3, SYSTIMESTAMP, 'SUB', 'Producto en subasta');

    INSERT INTO status_producto (status_id, fecha, clave, descripcion)
    VALUES (4, SYSTIMESTAMP, 'ORD', 'En orden de compra');

    INSERT INTO status_producto (status_id, fecha, clave, descripcion)
    VALUES (5, SYSTIMESTAMP, 'ENV', 'En proceso de envio');

    INSERT INTO status_producto (status_id, fecha, clave, descripcion)
    VALUES (6, SYSTIMESTAMP, 'ENT', 'Producto entregado');

    INSERT INTO status_producto (status_id, fecha, clave, descripcion)
    VALUES (7, SYSTIMESTAMP, 'CAN', 'Compra cancelada');
END;
/

