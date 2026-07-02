WHENEVER SQLERROR EXIT ROLLBACK
PROMPT >>> Carga diaria - PDB_PRODUCTOS
SET SERVEROUTPUT ON

ALTER SESSION SET CONTAINER = pdb_productos;

DECLARE
    -- Contadores base
    v_usuario_id      NUMBER;
    v_comprador_id    NUMBER;
    v_vendedor_id     NUMBER;
    v_producto_id     NUMBER;
    v_subasta_id      NUMBER;
    v_oferta_id       NUMBER;

    -- Auxiliares
    v_categoria_id    NUMBER;
    v_status_id       NUMBER;
    v_orden_compra_rid NUMBER;
    v_importe         NUMBER(8,2);
BEGIN
    ------------------------------------------------------------
    -- 1. USUARIOS (100)
    ------------------------------------------------------------
    SELECT NVL(MAX(usuario_id),0) INTO v_usuario_id FROM usuario;

    FOR i IN 1..100 LOOP
        v_usuario_id := v_usuario_id + 1;

        INSERT INTO usuario (
            usuario_id, tipo_usuario, username,
            nombre, apellido, contraseña,
            fecha_registro, rfc, email, foto
        ) VALUES (
            v_usuario_id,
            CASE WHEN i <= 70 THEN 1 ELSE 2 END,
            'user_d' || v_usuario_id,
            'Nombre' || i,
            'Apellido' || i,
            'pass123',
            SYSDATE,
            'RFC' || LPAD(i,10,'0'),
            'user' || i || '@mail.com', EMPTY_BLOB()
        );

        -- Compradores
        IF i <= 70 THEN
            INSERT INTO comprador (
                comprador_id, descripcion, ocupacion_id
            ) VALUES (
                v_usuario_id,
                'Comprador diario',
                TRUNC(DBMS_RANDOM.VALUE(1,8))
            );
        END IF;

        -- Vendedores
        IF i > 70 THEN
            INSERT INTO vendedor (
                vendedor_id, tipo, direccion, calificacion
            ) VALUES (
                v_usuario_id,
                'INDIVIDUAL',
                'Direccion ' || i,
                ROUND(DBMS_RANDOM.VALUE(3,5),1)
            );
        END IF;
    END LOOP;

    ------------------------------------------------------------
    -- 2. SUBASTAS (10)
    ------------------------------------------------------------
    SELECT NVL(MAX(subasta_id),0) INTO v_subasta_id FROM subasta;

    FOR i IN 1..10 LOOP
        v_subasta_id := v_subasta_id + 1;

        INSERT INTO subasta (
            subasta_id, fecha, total_productos,
            fecha_fin, hora_fin, categoria_id
        ) VALUES (
            v_subasta_id,
            SYSTIMESTAMP,
            9,
            SYSDATE + 3,
            SYSTIMESTAMP + INTERVAL '3' DAY,
            TRUNC(DBMS_RANDOM.VALUE(1,8))
        );
    END LOOP;

    ------------------------------------------------------------
    -- 3. PRODUCTOS (90)
    ------------------------------------------------------------
    SELECT NVL(MAX(producto_id),0) INTO v_producto_id FROM producto;

    FOR i IN 1..90 LOOP
        v_producto_id := v_producto_id + 1;

        SELECT vendedor_id INTO v_vendedor_id
        FROM (
            SELECT vendedor_id FROM vendedor ORDER BY DBMS_RANDOM.VALUE
        ) WHERE ROWNUM = 1;

        v_categoria_id := TRUNC(DBMS_RANDOM.VALUE(1,8));
        v_status_id    := TRUNC(DBMS_RANDOM.VALUE(1,8));

        INSERT INTO producto (
            producto_id, nombre, descripcion,
            precio_inicial, defectos,
            fecha_ini_util, categoria_id,
            status_id, vendedor_id
        ) VALUES (
            v_producto_id,
            'Producto diario ' || i,
            'Producto agregado en carga diaria',
            ROUND(DBMS_RANDOM.VALUE(100,5000),2),
            'Ninguno',
            SYSTIMESTAMP,
            v_categoria_id,
            v_status_id,
            v_vendedor_id
        );
    END LOOP;

    ------------------------------------------------------------
    -- 4. OFERTAS (90)
    ------------------------------------------------------------
    SELECT NVL(MAX(oferta_id),0) INTO v_oferta_id FROM oferta;

    FOR i IN 1..90 LOOP
        v_oferta_id := v_oferta_id + 1;

        SELECT comprador_id INTO v_comprador_id
        FROM (
            SELECT comprador_id FROM comprador ORDER BY DBMS_RANDOM.VALUE
        ) WHERE ROWNUM = 1;

        SELECT producto_id INTO v_producto_id
        FROM (
            SELECT producto_id FROM producto ORDER BY DBMS_RANDOM.VALUE
        ) WHERE ROWNUM = 1;

        SELECT subasta_id INTO v_subasta_id
        FROM (
            SELECT subasta_id FROM subasta ORDER BY DBMS_RANDOM.VALUE
        ) WHERE ROWNUM = 1;

        v_importe := ROUND(DBMS_RANDOM.VALUE(200,6000),2);
        v_orden_compra_rid := TRUNC(DBMS_RANDOM.VALUE(1,2001)); -- 🔑 RID simulado válido

        INSERT INTO oferta (
            oferta_id, orden_compra_rid, ganador,
            fecha, importe, subasta_id,
            comprador_id, producto_id
        ) VALUES (
            v_oferta_id,
            v_orden_compra_rid,
            0,
            SYSTIMESTAMP,
            v_importe,
            v_subasta_id,
            v_comprador_id,
            v_producto_id
        );
    END LOOP;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('>>> Carga diaria PDB_PRODUCTOS completada');

END;
/
