------------------------------------------------------------
-- @Autor: HDM
-- @Descripción: Carga realista de OFERTAS
-- Requiere: PRODUCTO, COMPRADOR, SUBASTA
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;
SET SERVEROUTPUT ON;

DECLARE
    v_oferta_id   NUMBER;
    v_producto_id NUMBER;
    v_comprador   NUMBER;
    v_subasta     NUMBER;
    v_importe     NUMBER(8,2);
    v_ganador     NUMBER(1);
BEGIN
    FOR i IN 1..3000 LOOP

        v_oferta_id := i;

        --------------------------------------------------
        -- Producto existente
        --------------------------------------------------
        SELECT PRODUCTO_ID
        INTO v_producto_id
        FROM (
            SELECT PRODUCTO_ID FROM PRODUCTO ORDER BY DBMS_RANDOM.VALUE
        )
        WHERE ROWNUM = 1;

        --------------------------------------------------
        -- Comprador existente
        --------------------------------------------------
        SELECT COMPRADOR_ID
        INTO v_comprador
        FROM (
            SELECT COMPRADOR_ID FROM COMPRADOR ORDER BY DBMS_RANDOM.VALUE
        )
        WHERE ROWNUM = 1;

        --------------------------------------------------
        -- Subasta existente
        --------------------------------------------------
        SELECT SUBASTA_ID
        INTO v_subasta
        FROM (
            SELECT SUBASTA_ID FROM SUBASTA ORDER BY DBMS_RANDOM.VALUE
        )
        WHERE ROWNUM = 1;

        --------------------------------------------------
        -- Importe coherente
        --------------------------------------------------
        v_importe := ROUND(DBMS_RANDOM.VALUE(50, 50000), 2);

        --------------------------------------------------
        -- Ganador (0 o 1)
        --------------------------------------------------
        v_ganador := TRUNC(DBMS_RANDOM.VALUE(0, 2));

        --------------------------------------------------
        -- Inserción
        --------------------------------------------------
        INSERT INTO OFERTA(
            OFERTA_ID,
            ORDEN_COMPRA_RID,
            RESEÑA_RID,
            GANADOR,
            FECHA,
            IMPORTE,
            SUBASTA_ID,
            COMPRADOR_ID,
            PRODUCTO_ID
        ) VALUES (
            v_oferta_id,
            TRUNC(DBMS_RANDOM.VALUE(1, 5000)), -- RID externo
            NULL,
            v_ganador,
            SYSTIMESTAMP - TRUNC(DBMS_RANDOM.VALUE(1, 120)),
            v_importe,
            v_subasta,
            v_comprador,
            v_producto_id
        );

    END LOOP;
END;
/

