WHENEVER SQLERROR EXIT ROLLBACK
PROMPT >>> Carga diaria - PDB_COMPRAS
SET SERVEROUTPUT ON

ALTER SESSION SET CONTAINER = pdb_compras;

DECLARE
    v_orden_id        NUMBER;
    v_factura_id      NUMBER;
    v_pago_id         NUMBER;

    v_tarjeta_id      NUMBER;
    v_paqueteria_id   NUMBER;

    v_importe         NUMBER(8,2);
BEGIN
    ------------------------------------------------------------
    -- 1. ORDEN_COMPRA (50)
    ------------------------------------------------------------
    SELECT NVL(MAX(orden_compra_id),0) INTO v_orden_id FROM orden_compra;

    FOR i IN 1..50 LOOP
        v_orden_id := v_orden_id + 1;
        v_importe := ROUND(DBMS_RANDOM.VALUE(300,8000),2);

        INSERT INTO orden_compra (
            orden_compra_id, folio, fecha,
            direccion, total, comprador_rid
        ) VALUES (
            v_orden_id,
            'F' || LPAD(v_orden_id,9,'0'),
            SYSTIMESTAMP,
            'Direccion diaria ' || i,
            v_importe,
            TRUNC(DBMS_RANDOM.VALUE(1,2001))
        );
    END LOOP;

    ------------------------------------------------------------
    -- Asegurar que existan filas en TARJETA y PAQUETERIA
    ------------------------------------------------------------
    SELECT tarjeta_id INTO v_tarjeta_id
    FROM (SELECT tarjeta_id FROM tarjeta ORDER BY dbms_random.value)
    WHERE rownum = 1;

    SELECT paqueteria_id INTO v_paqueteria_id
    FROM (SELECT paqueteria_id FROM paqueteria ORDER BY dbms_random.value)
    WHERE rownum = 1;

    ------------------------------------------------------------
    -- 2. FACTURA (50)  (FK a ORDEN_COMPRA y PAQUETERIA)
    ------------------------------------------------------------
    SELECT NVL(MAX(factura_id),0) INTO v_factura_id FROM factura;

    FOR i IN 1..50 LOOP
        v_factura_id := v_factura_id + 1;

        -- tomar una ORDEN_COMPRA existente (incluye las recién insertadas)
        SELECT orden_compra_id INTO v_orden_id
        FROM (SELECT orden_compra_id FROM orden_compra ORDER BY dbms_random.value)
        WHERE rownum = 1;

        INSERT INTO factura (
            factura_id, folio, monto_total,
            comision, paqueteria_id,
            orden_compra_id
        ) VALUES (
            v_factura_id,
            LPAD(v_factura_id,6,'0'),
            ROUND(DBMS_RANDOM.VALUE(300,8000),2),
            ROUND(DBMS_RANDOM.VALUE(20,300),2),
            v_paqueteria_id,
            v_orden_id
        );
    END LOOP;

    ------------------------------------------------------------
    -- 3. PAGO (50) (FK a TARJETA y ORDEN_COMPRA)
    ------------------------------------------------------------
    SELECT NVL(MAX(pago_id),0) INTO v_pago_id FROM pago;

    FOR i IN 1..50 LOOP
        v_pago_id := v_pago_id + 1;

        -- tomar tarjeta existente (FK)
        SELECT tarjeta_id INTO v_tarjeta_id
        FROM (SELECT tarjeta_id FROM tarjeta ORDER BY dbms_random.value)
        WHERE rownum = 1;

        -- tomar orden existente (FK)
        SELECT orden_compra_id INTO v_orden_id
        FROM (SELECT orden_compra_id FROM orden_compra ORDER BY dbms_random.value)
        WHERE rownum = 1;

        INSERT INTO pago (
            pago_id, importe, fecha,
            comprador_rid, orden_compra_id,
            tarjeta_id
        ) VALUES (
            v_pago_id,
            ROUND(DBMS_RANDOM.VALUE(300,8000),2),
            SYSTIMESTAMP,
            TRUNC(DBMS_RANDOM.VALUE(1,2001)),
            v_orden_id,
            v_tarjeta_id
        );
    END LOOP;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('>>> Carga diaria PDB_COMPRAS completada');
END;
/

