------------------------------------------------------------
-- @Autor: HDM
-- @Descripción: Carga inicial HISTORICO_STATUS_PRODUCTO
-- Requiere: PRODUCTO y STATUS_PRODUCTO previamente cargados
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;
SET SERVEROUTPUT ON;

DECLARE
    v_hist_id NUMBER := 1;
    v_status_count NUMBER;
    v_status NUMBER;
    v_fecha TIMESTAMP;
BEGIN
    -- Recorrer todos los productos existentes
    FOR p IN (SELECT PRODUCTO_ID, FECHA_INI_UTIL FROM PRODUCTO ORDER BY PRODUCTO_ID) LOOP

        ------------------------------------------------------------
        -- Cada producto tendrá entre 2 y 6 eventos históricos
        ------------------------------------------------------------
        v_status_count := TRUNC(DBMS_RANDOM.VALUE(2, 7));  -- 2 a 6

        v_fecha := p.FECHA_INI_UTIL;  -- punto inicial

        FOR i IN 1..v_status_count LOOP

            ------------------------------------------------------------
            -- Generar status en orden creciente, sin retrocesos
            ------------------------------------------------------------
            v_status := i; -- status 1→2→3→...

            -- Evitar pasar del status máximo definido
            IF v_status > 7 THEN
                v_status := 7;
            END IF;

            ------------------------------------------------------------
            -- Insertar registro histórico
            ------------------------------------------------------------
            INSERT INTO HISTORICO_STATUS_PRODUCTO(
                HISTORICO_ID,
                FECHA_STATUS,
                PRODUCTO_ID,
                STATUS_ID
            ) VALUES (
                v_hist_id,
                v_fecha,
                p.PRODUCTO_ID,
                v_status
            );

            -- Avanzar en fecha entre 1 y 10 días aleatorios
            v_fecha := v_fecha + TRUNC(DBMS_RANDOM.VALUE(1, 10));

            v_hist_id := v_hist_id + 1;

        END LOOP;

    END LOOP;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('>>> Carga inicial de HISTORICO_STATUS_PRODUCTO finalizada.');
END;
/
