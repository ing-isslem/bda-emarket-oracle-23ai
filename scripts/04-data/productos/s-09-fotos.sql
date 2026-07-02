------------------------------------------------------------
-- @Autor: HDM
-- @Descripción: Carga inicial de registros en FOTO (sin BLOB)
-- Requiere: PRODUCTO ya cargado
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;
SET SERVEROUTPUT ON;

DECLARE
    v_foto_id NUMBER(18);
    v_prod_id NUMBER(18);
    v_num_fotos NUMBER := 0;
BEGIN
    v_foto_id := 1; -- Inicia consecutivo

    -- Recorrer todos los productos cargados
    FOR p IN (SELECT PRODUCTO_ID FROM PRODUCTO ORDER BY PRODUCTO_ID) LOOP

        ------------------------------------------------------------
        -- Número aleatorio de fotos por producto (1 a 5)
        ------------------------------------------------------------
        v_num_fotos := TRUNC(DBMS_RANDOM.VALUE(1, 6)); 

        FOR i IN 1..v_num_fotos LOOP
            INSERT INTO FOTO(
                PRODUCTO_FOTO_ID,
                FOTO,
                PRODUCTO_ID
            ) VALUES (
                v_foto_id,
                EMPTY_BLOB(),    -- se actualizará luego con BFILE
                p.PRODUCTO_ID
            );

            v_foto_id := v_foto_id + 1;

        END LOOP;

    END LOOP;

    COMMIT;
END;
/

PROMPT '>>> Carga inicial de FOTO completada (sin BLOB).';
