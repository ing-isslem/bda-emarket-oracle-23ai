-- ============================================================
-- Carga inicial de datos: FACTURA
-- Autor: HDM
-- Descripción: Una factura por orden de compra,
--              usando FKs reales (PAQUETERIA, ORDEN_COMPRA)
-- ============================================================

DECLARE
    v_factura_id     NUMBER := 1;
    v_folio          VARCHAR2(6);
    v_paqueteria_id  PAQUETERIA.PAQUETERIA_ID%TYPE;
BEGIN
    -- Cursor de órdenes de compra existentes
    FOR r_oc IN (
        SELECT ORDEN_COMPRA_ID, TOTAL
        FROM ORDEN_COMPRA
        ORDER BY ORDEN_COMPRA_ID
    ) LOOP

        -- Seleccionar una paquetería REAL al azar
        SELECT PAQUETERIA_ID
        INTO v_paqueteria_id
        FROM (
            SELECT PAQUETERIA_ID
            FROM PAQUETERIA
            ORDER BY DBMS_RANDOM.VALUE
        )
        WHERE ROWNUM = 1;

        -- Generar folio de 6 caracteres
        v_folio := LPAD(v_factura_id, 6, '0');

        -- Insertar factura
        INSERT INTO FACTURA (
            FACTURA_ID,
            FOLIO,
            MONTO_TOTAL,
            COMISION,
            PAQUETERIA_ID,
            ORDEN_COMPRA_ID
        ) VALUES (
            v_factura_id,
            v_folio,
            r_oc.TOTAL,
            ROUND(r_oc.TOTAL * 0.05, 2), -- comisión 5%
            v_paqueteria_id,
            r_oc.ORDEN_COMPRA_ID
        );

        v_factura_id := v_factura_id + 1;
    END LOOP;
END;
/
