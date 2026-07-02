------------------------------------------------------------
-- @Autor: HDM
-- @Descripción: Carga inicial de COMPRADOR
-- Respeta FK a USUARIO y FK a OCUPACION
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;

DECLARE
    -- Cursor de usuarios válidos para comprador
    CURSOR c_users IS
        SELECT USUARIO_ID
        FROM USUARIO
        WHERE TIPO_USUARIO = 0
        ORDER BY USUARIO_ID;

    v_ocup OCUPACION.OCUPACION_ID%TYPE;
BEGIN
    FOR u IN c_users LOOP
        
        -- Selección segura de ocupación (usa rangos reales existentes)
        SELECT OCUPACION_ID
        INTO v_ocup
        FROM (
            SELECT OCUPACION_ID
            FROM OCUPACION
            ORDER BY DBMS_RANDOM.VALUE
        )
        WHERE ROWNUM = 1;

        -- Inserción respetando ambas FKs
        INSERT INTO COMPRADOR (
            COMPRADOR_ID,
            DESCRIPCION,
            OCUPACION_ID
        )
        VALUES (
            u.USUARIO_ID,
            'Comprador registrado',
            v_ocup
        );

    END LOOP;

    COMMIT;
END;
/

PROMPT '>>> Carga de COMPRADOR completada correctamente.';
