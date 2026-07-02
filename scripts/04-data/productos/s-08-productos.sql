------------------------------------------------------------
-- @Autor: HDM
-- @Descripción: Carga realista de PRODUCTO
-- Requiere: VENDEDOR (500+), CATEGORIA (7), STATUS_PRODUCTO (7)
------------------------------------------------------------

ALTER SESSION SET CONTAINER = pdb_productos;
SET SERVEROUTPUT ON;

DECLARE
    v_nombre    VARCHAR2(40);
    v_desc      VARCHAR2(500);
    v_precio    NUMBER(8,2);
    v_defecto   VARCHAR2(40);
    v_categoria NUMBER(18);
    v_status    NUMBER(18);
    v_vendedor  NUMBER(18);
BEGIN
    FOR i IN 1..1500 LOOP

        ------------------------------------------------------------
        -- 1. Selección de categoría (1 a 7)
        ------------------------------------------------------------
        v_categoria := TRUNC(DBMS_RANDOM.VALUE(1, 8));

        ------------------------------------------------------------
        -- 2. Datos realistas por categoría
        ------------------------------------------------------------
        CASE v_categoria
            WHEN 1 THEN  -- Cómputo
                v_nombre := DBMS_RANDOM.STRING('U', 6) || ' Laptop';
                v_desc   := 'Laptop usada en buen estado, ideal para tareas escolares y trabajo.';
                v_precio := TRUNC(DBMS_RANDOM.VALUE(3000, 25000), 2);

            WHEN 2 THEN -- Hogar
                v_nombre := 'Articulo hogar ' || DBMS_RANDOM.STRING('U', 4);
                v_desc   := 'Producto doméstico en condiciones funcionales.';
                v_precio := TRUNC(DBMS_RANDOM.VALUE(200, 5000), 2);

            WHEN 3 THEN -- Ropa
                v_nombre := 'Prenda ' || DBMS_RANDOM.STRING('U', 3);
                v_desc   := 'Ropa seminueva con poco uso.';
                v_precio := TRUNC(DBMS_RANDOM.VALUE(50, 1500), 2);

            WHEN 4 THEN -- Juguetes
                v_nombre := 'Juguete modelo ' || DBMS_RANDOM.STRING('A', 5);
                v_desc   := 'Juguete para niño/niña, funcional.';
                v_precio := TRUNC(DBMS_RANDOM.VALUE(80, 2000), 2);

            WHEN 5 THEN -- Telefonía
                v_nombre := 'Smartphone ' || DBMS_RANDOM.STRING('U', 3);
                v_desc   := 'Teléfono inteligente con funciones operativas.';
                v_precio := TRUNC(DBMS_RANDOM.VALUE(1000, 20000), 2);

            WHEN 6 THEN -- Autos (AJUSTADO)
                v_nombre := 'Auto usado ' || DBMS_RANDOM.STRING('U', 2);
                v_desc   := 'Vehículo usado en condiciones variables.';
                v_precio := TRUNC(DBMS_RANDOM.VALUE(50000, 250000), 2);

            WHEN 7 THEN -- Inmuebles (AJUSTADO)
                v_nombre := 'Inmueble ' || DBMS_RANDOM.STRING('U', 2);
                v_desc   := 'Propiedad con documentación en regla.';
                v_precio := TRUNC(DBMS_RANDOM.VALUE(300000, 900000), 2);
        END CASE;

        ------------------------------------------------------------
        -- 3. Defectos
        ------------------------------------------------------------
        IF DBMS_RANDOM.VALUE(0,1) < 0.3 THEN
            v_defecto := 'Detalles de uso';
        ELSE
            v_defecto := 'Ninguno';
        END IF;

        ------------------------------------------------------------
        -- 4. Status (1 a 7)
        ------------------------------------------------------------
        v_status := TRUNC(DBMS_RANDOM.VALUE(1, 8));

        ------------------------------------------------------------
        -- 5. Vendedor existente (real)
        ------------------------------------------------------------
        SELECT VENDEDOR_ID
        INTO v_vendedor
        FROM (
            SELECT VENDEDOR_ID
            FROM VENDEDOR
            ORDER BY DBMS_RANDOM.VALUE
        )
        WHERE ROWNUM = 1;

        ------------------------------------------------------------
        -- 6. Inserción
        ------------------------------------------------------------
        INSERT INTO PRODUCTO(
            PRODUCTO_ID,
            NOMBRE,
            DESCRIPCION,
            PRECIO_INICIAL,
            DEFECTOS,
            FECHA_INI_UTIL,
            CATEGORIA_ID,
            STATUS_ID,
            VENDEDOR_ID
        ) VALUES (
            i,
            v_nombre,
            v_desc,
            v_precio,
            v_defecto,
            SYSTIMESTAMP - TRUNC(DBMS_RANDOM.VALUE(30, 1500)),
            v_categoria,
            v_status,
            v_vendedor
        );

    END LOOP;

    COMMIT;
END;
/

PROMPT '>>> 1500 productos cargados correctamente.';

