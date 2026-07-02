-- ============================================================
-- Carga inicial de datos: TARJETA
-- Autor: HDM
-- Descripción: Tarjetas con RID lógico (otro módulo)
-- ============================================================

DECLARE
    v_tarjeta_id NUMBER := 1;
    v_total_tarjetas CONSTANT NUMBER := 1200; -- ~60% de compradores
BEGIN
    FOR i IN 1..v_total_tarjetas LOOP

        INSERT INTO TARJETA (
            TARJETA_ID,
            NUMERO,
            ANO_EXP,
            MES_EXP,
            CVV,
            BANCO_ID,
            COMPRADOR_RID
        ) VALUES (
            v_tarjeta_id,

            -- Número de tarjeta simulado (16 dígitos)
            LPAD(TRUNC(DBMS_RANDOM.VALUE(4000000000000000, 4999999999999999)),16,'0'),

            -- Año de expiración (2026–2031)
            TO_CHAR(TRUNC(DBMS_RANDOM.VALUE(26, 31))),

            -- Mes de expiración (01–12)
            LPAD(TRUNC(DBMS_RANDOM.VALUE(1,13)),2,'0'),

            -- CVV (3 dígitos)
            LPAD(TRUNC(DBMS_RANDOM.VALUE(100,999)),3,'0'),

            -- Banco real existente
            (SELECT BANCO_ID FROM (
                SELECT BANCO_ID FROM BANCO ORDER BY DBMS_RANDOM.VALUE
            ) WHERE ROWNUM = 1),

            -- RID lógico (otro módulo, NO FK)
            TRUNC(DBMS_RANDOM.VALUE(1, 2001))
        );

        v_tarjeta_id := v_tarjeta_id + 1;
    END LOOP;
END;
/
