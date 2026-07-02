------------------------------------------------------------
-- @Autor: HDM
-- @Descripción: Carga de MONITOREO de envíos (CDMX)
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_compras;
SET SERVEROUTPUT ON;

DECLARE
    v_monitoreo_id NUMBER;
    v_factura_id   NUMBER;
    v_latitud      NUMBER(9,7);
    v_longitud     NUMBER(9,7);
BEGIN
    FOR i IN 1..2000 LOOP

        v_monitoreo_id := i;

        --------------------------------------------------
        -- Factura existente
        --------------------------------------------------
        SELECT FACTURA_ID
        INTO v_factura_id
        FROM (
            SELECT FACTURA_ID FROM FACTURA ORDER BY DBMS_RANDOM.VALUE
        )
        WHERE ROWNUM = 1;

        --------------------------------------------------
        -- Coordenadas CDMX (válidas para NUMBER(9,7))
        --------------------------------------------------
        v_latitud  := ROUND(DBMS_RANDOM.VALUE(19.3000000, 19.5500000), 7);
        v_longitud := ROUND(DBMS_RANDOM.VALUE(-99.3000000, -99.0500000), 7);

        --------------------------------------------------
        -- Inserción
        --------------------------------------------------
        INSERT INTO MONITOREO(
            MONITOREO_ID,
            FECHA,
            LATITUD,
            LONGITUD,
            FACTURA_ID
        ) VALUES (
            v_monitoreo_id,
            SYSTIMESTAMP - TRUNC(DBMS_RANDOM.VALUE(1, 10)),
            v_latitud,
            v_longitud,
            v_factura_id
        );

    END LOOP;
END;
/

