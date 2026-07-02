-- ============================================================
-- Carga inicial de datos: PAGO
-- Autor: HDM
-- Descripción: Pagos simulados con RID lógico
-- ============================================================

DECLARE
    v_pago_id NUMBER := 1;
    v_total_pagos CONSTANT NUMBER := 1500; -- ~500 por día simulado
BEGIN
    FOR i IN 1..v_total_pagos LOOP

        INSERT INTO PAGO (
            PAGO_ID,
            IMPORTE,
            FECHA,
            COMPRADOR_RID,
            ORDEN_COMPRA_ID,
            TARJETA_ID
        ) VALUES (
            v_pago_id,

            -- Importe del pago (100 a 50,000)
            ROUND(DBMS_RANDOM.VALUE(100, 50000), 2),

            -- Fecha del pago (últimos 30 días)
            SYSTIMESTAMP - INTERVAL '1' DAY * TRUNC(DBMS_RANDOM.VALUE(0, 30)),

            -- RID lógico (otro módulo)
            TRUNC(DBMS_RANDOM.VALUE(1, 2001)),

            -- Orden de compra existente
            (SELECT ORDEN_COMPRA_ID FROM (
                SELECT ORDEN_COMPRA_ID FROM ORDEN_COMPRA
                ORDER BY DBMS_RANDOM.VALUE
            ) WHERE ROWNUM = 1),

            -- Tarjeta existente
            (SELECT TARJETA_ID FROM (
                SELECT TARJETA_ID FROM TARJETA
                ORDER BY DBMS_RANDOM.VALUE
            ) WHERE ROWNUM = 1)
        );

        v_pago_id := v_pago_id + 1;
    END LOOP;
END;
/
