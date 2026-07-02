------------------------------------------------------------
-- CARGA MASIVA DE USUARIOS (SIN BLOB REAL)
-- Autor: HDM
-- Fecha: DD/MM/YYYY
-- Inserta 2000 usuarios con datos aleatorios realistas
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;

-- Secuencia para IDs (si no existe, la creamos)
BEGIN
    EXECUTE IMMEDIATE 'CREATE SEQUENCE USUARIO_SEQ START WITH 1 INCREMENT BY 1';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -955 THEN RAISE; END IF;  -- ignora si ya existe
END;
/

-- Procedimiento de inserción masiva
DECLARE
    v_nombre     VARCHAR2(40);
    v_apellido   VARCHAR2(40);
    v_username   VARCHAR2(20);
    v_email      VARCHAR2(40);
    v_rfc        VARCHAR2(13);
BEGIN
    FOR i IN 1..2000 LOOP
        
        -- Generar datos aleatorios
        v_nombre := INITCAP(DBMS_RANDOM.STRING('A', 8));
        v_apellido := INITCAP(DBMS_RANDOM.STRING('A', 10));
        v_username := LOWER(SUBSTR(v_nombre,1,1) || v_apellido || i);
        v_email := LOWER(v_nombre || '.' || v_apellido || i || '@mail.com');

        -- RFC aleatorio (estructura simple)
        v_rfc := SUBSTR(DBMS_RANDOM.STRING('U',4),1,4) ||
                 TO_CHAR(TRUNC(DBMS_RANDOM.VALUE(1950,2020))) ||
                 LPAD(TRUNC(DBMS_RANDOM.VALUE(10,99)),2,'0');

        INSERT INTO USUARIO(
            USUARIO_ID,
            TIPO_USUARIO,
            USERNAME,
            NOMBRE,
            APELLIDO,
            CONTRASEÑA,
            FECHA_REGISTRO,
            RFC,
            FOTO,
            EMAIL
        ) VALUES (
            USUARIO_SEQ.NEXTVAL,
            TRUNC(DBMS_RANDOM.VALUE(0,2)),       -- 0 = comprador, 1 = vendedor
            v_username,
            v_nombre,
            v_apellido,
            DBMS_RANDOM.STRING('A', 10),         -- contraseña temporal
            SYSDATE - TRUNC(DBMS_RANDOM.VALUE(0,365)),
            v_rfc,
            EMPTY_BLOB(),                         -- FOTO temporal
            v_email
        );
    END LOOP;

    COMMIT;
END;
/

PROMPT '>>> Carga de 2000 usuarios completada.';
