-- ============================================================
-- Carga inicial de datos: ORDEN_COMPRA
-- Autor: HDM
-- Descripción: Órdenes de compra simuladas (RID lógico)
-- ============================================================

DECLARE
    v_orden_id   NUMBER := 1;
    v_total_ordenes CONSTANT NUMBER := 2000; -- recomendado por requerimientos
    v_folio      VARCHAR2(15);
    v_fecha      TIMESTAMP;
    v_total      NUMBER(8,2);
BEGIN
    FOR i IN 1..v_total_ordenes LOOP

        -- Folio tipo OC-000001 (10 caracteres)
        v_folio := 'OC-' || LPAD(i, 7, '0');

        -- Fecha en los últimos 6 meses
        v_fecha := SYSTIMESTAMP
                   - INTERVAL '1' DAY * TRUNC(DBMS_RANDOM.VALUE(0, 180));

        -- Total realista (compras promedio)
        v_total := ROUND(DBMS_RANDOM.VALUE(150, 12000), 2);

        INSERT INTO ORDEN_COMPRA (
            ORDEN_COMPRA_ID,
            FOLIO,
            FECHA,
            DIRECCION,
            TOTAL,
            COMPRADOR_RID
        ) VALUES (
            v_orden_id,
            v_folio,
            v_fecha,
            'Dirección de entrega #' || TRUNC(DBMS_RANDOM.VALUE(1, 5000)),
            v_total,

            -- RID lógico del comprador (otro módulo)
            TRUNC(DBMS_RANDOM.VALUE(1, 2001))
        );

        v_orden_id := v_orden_id + 1;
    END LOOP;
END;
/
