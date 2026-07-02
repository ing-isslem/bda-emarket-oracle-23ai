------------------------------------------------------------
-- @Autor: HDM
-- @Descripción: Carga inicial para COMPRADOR_TELEFONO
-- Respeta FK hacia COMPRADOR(COMPRADOR_ID)
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;

DECLARE
    CURSOR c_compradores IS
        SELECT COMPRADOR_ID
        FROM COMPRADOR
        ORDER BY COMPRADOR_ID;

    v_num_telefonos NUMBER;
    v_telefono VARCHAR2(12);
    v_id NUMBER := 1;  -- Para generar COMPRADOR_TELEFONO_ID
BEGIN
    FOR c IN c_compradores LOOP

        -- Cada comprador tendrá entre 1 y 3 teléfonos
        v_num_telefonos := TRUNC(DBMS_RANDOM.VALUE(1, 4));

        FOR i IN 1 .. v_num_telefonos LOOP

            -- Generación de número telefónico sintético (55XXXXXXX)
            v_telefono :=
                '55' ||
                TRUNC(DBMS_RANDOM.VALUE(10000000, 99999999));

            INSERT INTO COMPRADOR_TELEFONO (
                COMPRADOR_TELEFONO_ID,
                TELEFONO,
                COMPRADOR_ID
            )
            VALUES (
                v_id,
                v_telefono,
                c.COMPRADOR_ID
            );

            v_id := v_id + 1; -- Siguiente ID
        END LOOP;

    END LOOP;

    COMMIT;
END;
/

PROMPT '>>> Carga de COMPRADOR_TELEFONO completada correctamente.';
