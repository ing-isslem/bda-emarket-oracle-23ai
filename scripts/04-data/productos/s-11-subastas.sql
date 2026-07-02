------------------------------------------------------------
-- @Autor: HDM
-- @Descripción: Carga inicial de SUBASTA (realista)
-- Requiere: CATEGORIA previamente llena
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;
SET SERVEROUTPUT ON;

DECLARE
    v_id NUMBER := 1;
    v_fecha_inicio TIMESTAMP;
    v_fecha_fin    DATE;
    v_hora_fin     TIMESTAMP;
    v_categoria_id NUMBER;
    v_total_prod NUMBER;
BEGIN
    -- Cargar 2000 subastas simuladas
    FOR i IN 1..2000 LOOP

        -- Fecha de inicio aleatoria dentro del último año
        v_fecha_inicio :=
            SYSTIMESTAMP
            - TRUNC(DBMS_RANDOM.VALUE(30, 365));  -- entre 1 y 12 meses atrás

        -- Fecha fin entre 1 y 7 días después
        v_fecha_fin :=
            TRUNC(v_fecha_inicio)
            + TRUNC(DBMS_RANDOM.VALUE(1, 7));

        -- Hora de fin aleatoria el mismo día
        v_hora_fin :=
            TO_TIMESTAMP(v_fecha_fin) +
            NUMTODSINTERVAL(DBMS_RANDOM.VALUE(0, 86400), 'SECOND');

        -- Categoría válida
        SELECT CATEGORIA_ID
        INTO v_categoria_id
        FROM (
            SELECT CATEGORIA_ID FROM CATEGORIA ORDER BY DBMS_RANDOM.VALUE
        )
        WHERE ROWNUM = 1;

        -- Cantidad de productos por subasta (realista)
        v_total_prod := TRUNC(DBMS_RANDOM.VALUE(1, 41)); -- 1 a 40 productos

        ------------------------------------------------------------
        -- Insertar registro
        ------------------------------------------------------------
        INSERT INTO SUBASTA(
            SUBASTA_ID,
            FECHA,
            TOTAL_PRODUCTOS,
            FECHA_FIN,
            HORA_FIN,
            CATEGORIA_ID
        ) VALUES (
            v_id,
            v_fecha_inicio,
            v_total_prod,
            v_fecha_fin,
            v_hora_fin,
            v_categoria_id
        );

        v_id := v_id + 1;

    END LOOP;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('>>> Carga inicial de SUBASTA completada (2000 registros).');

END;
/
