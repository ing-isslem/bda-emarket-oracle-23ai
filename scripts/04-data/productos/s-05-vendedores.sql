------------------------------------------------------------
-- @Autor: HDM
-- @Descripción: Carga inicial de VENDEDOR
-- Respeta FK hacia USUARIO (USUARIO_ID)
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;

DECLARE
    CURSOR c_vendedores IS
        SELECT USUARIO_ID
        FROM USUARIO
        WHERE TIPO_USUARIO = 1       -- Solo usuarios vendedores
        ORDER BY USUARIO_ID;

    v_tipo VARCHAR2(40);
    v_direccion VARCHAR2(40);
    v_calif BINARY_FLOAT;
BEGIN
    FOR v IN c_vendedores LOOP

        -- Selección aleatoria de tipo vendedor
        IF DBMS_RANDOM.VALUE < 0.5 THEN
            v_tipo := 'Individual';
        ELSE
            v_tipo := 'Empresa';
        END IF;

        -- Dirección aleatoria sencilla (puedes mejorarla si quieres)
        v_direccion := 'Calle ' || TRUNC(DBMS_RANDOM.VALUE(1, 200)) || ' #' ||
                       TRUNC(DBMS_RANDOM.VALUE(1, 999));

        -- Calificación entre 1.0 y 5.0
        v_calif := ROUND(DBMS_RANDOM.VALUE(1, 5), 2);

        -- Inserción
        INSERT INTO VENDEDOR (
            VENDEDOR_ID,
            TIPO,
            DIRECCION,
            CALIFICACION
        )
        VALUES (
            v.USUARIO_ID,   -- Respeta la FK
            v_tipo,
            v_direccion,
            v_calif
        );

    END LOOP;

    COMMIT;
END;
/

PROMPT '>>> Carga de VENDEDOR completada correctamente.';
