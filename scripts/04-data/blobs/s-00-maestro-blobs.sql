WHENEVER SQLERROR EXIT ROLLBACK
SET SERVEROUTPUT ON

PROMPT >>> Iniciando carga de BLOBs ficticios (SCRIPT CORREGIDO)

DECLARE
    v_blob   BLOB;
    v_raw    RAW(32000);  -- chunk seguro (<32767)
BEGIN
    ----------------------------------------------------------------
    -- 1. FOTOS DE USUARIOS (~4 KB)
    ----------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('Cargando fotos de usuarios...');

    v_raw := UTL_RAW.CAST_TO_RAW(RPAD('U', 4000, 'U'));

    FOR r IN (
        SELECT usuario_id
        FROM usuario
        WHERE DBMS_LOB.GETLENGTH(foto) = 0
        AND ROWNUM <= 2000
    ) LOOP
        UPDATE usuario
        SET foto = EMPTY_BLOB()
        WHERE usuario_id = r.usuario_id
        RETURNING foto INTO v_blob;

        DBMS_LOB.WRITEAPPEND(v_blob, 4000, v_raw);
    END LOOP;

    ----------------------------------------------------------------
    -- 2. FOTOS DE PRODUCTOS (~3 KB)
    ----------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('Cargando fotos de productos...');

    v_raw := UTL_RAW.CAST_TO_RAW(RPAD('P', 3000, 'P'));

    FOR r IN (
        SELECT producto_foto_id
        FROM foto
        WHERE DBMS_LOB.GETLENGTH(foto) = 0
    ) LOOP
        UPDATE foto
        SET foto = EMPTY_BLOB()
        WHERE producto_foto_id = r.producto_foto_id
        RETURNING foto INTO v_blob;

        DBMS_LOB.WRITEAPPEND(v_blob, 3000, v_raw);
    END LOOP;

    ----------------------------------------------------------------
    -- 3. VIDEOS (~550 KB)
    ----------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('Cargando videos de productos...');

    -- chunk de 32 KB, válido para PL/SQL
    v_raw := UTL_RAW.CAST_TO_RAW(RPAD('V', 32000, 'V'));

    FOR r IN (
        SELECT producto_id
        FROM producto
        WHERE video IS NULL
        AND ROWNUM <= 300
    ) LOOP
        UPDATE producto
        SET video = EMPTY_BLOB()
        WHERE producto_id = r.producto_id
        RETURNING video INTO v_blob;

        -- 17 chunks de 32 KB ≈ 544 KB
        FOR i IN 1..17 LOOP
            DBMS_LOB.WRITEAPPEND(v_blob, 32000, v_raw);
        END LOOP;

    END LOOP;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('>>> Carga de BLOBs completada correctamente.');
END;
/

