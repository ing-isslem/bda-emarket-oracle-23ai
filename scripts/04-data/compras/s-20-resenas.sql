-- ============================================================
-- Carga inicial de datos: RESENA
-- Autor: HDM
-- Descripción: Reseñas simuladas (RID lógico de productos)
-- ============================================================

DECLARE
    v_resena_id NUMBER := 1;
    v_total_resenas CONSTANT NUMBER := 800; -- no todos dejan reseña
    v_estrellas BINARY_FLOAT;
    v_comentario VARCHAR2(100);
BEGIN
    FOR i IN 1..v_total_resenas LOOP

        -- Estrellas entre 1 y 5
        v_estrellas := TRUNC(DBMS_RANDOM.VALUE(1, 6));

        -- Comentarios simples y realistas
        v_comentario := CASE v_estrellas
            WHEN 5 THEN 'Excelente producto, totalmente recomendado'
            WHEN 4 THEN 'Buen producto, cumple lo esperado'
            WHEN 3 THEN 'Producto aceptable, nada extraordinario'
            WHEN 2 THEN 'Calidad regular, podría mejorar'
            ELSE 'No cumplió con mis expectativas'
        END;

        INSERT INTO RESENA (
            RESENA_ID,
            PRODUCTO_RID,
            ESTRELLAS,
            COMENTARIO
        ) VALUES (
            v_resena_id,

            -- RID lógico del producto (otro módulo)
            TRUNC(DBMS_RANDOM.VALUE(1, 2001)),

            v_estrellas,
            v_comentario
        );

        v_resena_id := v_resena_id + 1;
    END LOOP;
END;
/
