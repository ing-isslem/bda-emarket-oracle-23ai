-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
------------------------------------------------------------
-- MÓDULO PRODUCTOS - eMARKET
-- Script DDL con tablespaces, LOBs e índices de FKs (Corregido)
-- Autor: HDM
-- Fecha: 08/12/2025
------------------------------------------------------------

CONNECT usr_productos/&PRODUCTOS_PASSWORD@pdb_productos;

------------------------------------------------------------
-- TABLA: CATEGORIA
------------------------------------------------------------
CREATE TABLE CATEGORIA(
    CATEGORIA_ID    NUMBER(18, 0) NOT NULL,
    DESCRIPCION     VARCHAR2(100) NOT NULL,
    NOMBRE          VARCHAR2(40)  NOT NULL,
    CONSTRAINT CATEGORIA_pk PRIMARY KEY (CATEGORIA_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs
)
TABLESPACE productos_c0_data_tbs;

------------------------------------------------------------
-- TABLA: USUARIO
------------------------------------------------------------
CREATE TABLE USUARIO(
    USUARIO_ID        NUMBER(18, 0) NOT NULL,
    TIPO_USUARIO      NUMBER(1, 0)  NOT NULL,
    USERNAME          VARCHAR2(20)  NOT NULL,
    NOMBRE            VARCHAR2(40)  NOT NULL,
    APELLIDO          VARCHAR2(40)  NOT NULL,
    CONTRASEÑA        VARCHAR2(20)  NOT NULL,
    FECHA_REGISTRO    DATE          NOT NULL,
    RFC               VARCHAR2(13)  NOT NULL,
    FOTO              BLOB          NOT NULL,
    EMAIL             VARCHAR2(40)  NOT NULL,
    CONSTRAINT USUARIO_pk PRIMARY KEY (USUARIO_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs
)
TABLESPACE productos_c0_data_tbs
PCTFREE 10
LOB (FOTO) STORE AS SECUREFILE (
    TABLESPACE productos_c2_lob_tbs
);

------------------------------------------------------------
-- TABLA: OCUPACION
------------------------------------------------------------
CREATE TABLE OCUPACION(
    OCUPACION_ID    NUMBER(18, 0) NOT NULL,
    DESCRIPCION     VARCHAR2(70)  NOT NULL,
    NOMBRE          VARCHAR2(40)  NOT NULL,
    CONSTRAINT OCUPACION_pk PRIMARY KEY (OCUPACION_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs
)
TABLESPACE productos_c0_data_tbs;

------------------------------------------------------------
-- TABLA: COMPRADOR
------------------------------------------------------------
CREATE TABLE COMPRADOR(
    COMPRADOR_ID    NUMBER(18, 0) NOT NULL,
    DESCRIPCION     VARCHAR2(40)  NOT NULL,
    OCUPACION_ID    NUMBER(18, 0) NOT NULL,
    CONSTRAINT COMPRADOR_pk PRIMARY KEY (COMPRADOR_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs,
    CONSTRAINT COMPRADOR_COMPRADOR_ID_fk FOREIGN KEY (COMPRADOR_ID)
        REFERENCES USUARIO(USUARIO_ID),
    CONSTRAINT COMPRADOR_OCUPACION_ID_fk FOREIGN KEY (OCUPACION_ID)
        REFERENCES OCUPACION(OCUPACION_ID)
)
TABLESPACE productos_c0_data_tbs;

CREATE INDEX COMPRADOR_OCUPACION_ID_idx
    ON COMPRADOR(OCUPACION_ID)
    TABLESPACE productos_c0_idx_tbs;

------------------------------------------------------------
-- TABLA: COMPRADOR_TELEFONO
------------------------------------------------------------
CREATE TABLE COMPRADOR_TELEFONO(
    COMPRADOR_TELEFONO_ID NUMBER(18, 0) NOT NULL,
    TELEFONO              VARCHAR2(12)  NOT NULL,
    COMPRADOR_ID          NUMBER(18, 0) NOT NULL,
    CONSTRAINT COMPRADOR_TELEFONO_pk PRIMARY KEY (COMPRADOR_TELEFONO_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs,
    CONSTRAINT COMPRADOR_TELEFONO_COMPRADOR_ID_fk FOREIGN KEY (COMPRADOR_ID)
        REFERENCES COMPRADOR(COMPRADOR_ID)
)
TABLESPACE productos_c0_data_tbs;

CREATE INDEX COMPRADOR_TELEFONO_COMPRADOR_ID_idx
    ON COMPRADOR_TELEFONO(COMPRADOR_ID)
    TABLESPACE productos_c0_idx_tbs;

------------------------------------------------------------
-- TABLA: VENDEDOR
------------------------------------------------------------
CREATE TABLE VENDEDOR(
    VENDEDOR_ID     NUMBER(18, 0) NOT NULL,
    TIPO            VARCHAR2(40)  NOT NULL,
    DIRECCION       VARCHAR2(40)  NOT NULL,
    CALIFICACION    BINARY_FLOAT  NOT NULL,
    CONSTRAINT VENDEDOR_pk PRIMARY KEY (VENDEDOR_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs,
    CONSTRAINT VENDEDOR_VENDEDOR_ID_fk FOREIGN KEY (VENDEDOR_ID)
        REFERENCES USUARIO(USUARIO_ID)
)
TABLESPACE productos_c0_data_tbs;

------------------------------------------------------------
-- TABLA: STATUS_PRODUCTO
------------------------------------------------------------
CREATE TABLE STATUS_PRODUCTO(
    STATUS_ID      NUMBER(18, 0) NOT NULL,
    FECHA          TIMESTAMP(6)  NOT NULL,
    CLAVE          VARCHAR2(40)  NOT NULL,
    DESCRIPCION    VARCHAR2(40)  NOT NULL,
    CONSTRAINT STATUS_PRODUCTO_pk PRIMARY KEY (STATUS_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs
)
TABLESPACE productos_c0_data_tbs
PCTFREE 10;

------------------------------------------------------------
-- TABLA: PRODUCTO
------------------------------------------------------------
CREATE TABLE PRODUCTO(
    PRODUCTO_ID       NUMBER(18, 0) NOT NULL,
    NOMBRE            VARCHAR2(40)  NOT NULL,
    DESCRIPCION       VARCHAR2(500) NOT NULL,
    PRECIO_INICIAL    NUMBER(8,2)   NOT NULL,
    DEFECTOS          VARCHAR2(40)  NOT NULL,
    VIDEO             BLOB,
    FECHA_INI_UTIL    TIMESTAMP(6)  NOT NULL,
    CATEGORIA_ID      NUMBER(18, 0) NOT NULL,
    STATUS_ID         NUMBER(18, 0) NOT NULL,
    VENDEDOR_ID       NUMBER(18, 0) NOT NULL,
    CONSTRAINT PRODUCTO_pk PRIMARY KEY (PRODUCTO_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs,
    CONSTRAINT PRODUCTO_VENDEDOR_ID_fk FOREIGN KEY (VENDEDOR_ID)
        REFERENCES VENDEDOR(VENDEDOR_ID),
    CONSTRAINT PRODUCTO_CATEGORIA_ID_fk FOREIGN KEY (CATEGORIA_ID)
        REFERENCES CATEGORIA(CATEGORIA_ID),
    CONSTRAINT PRODUCTO_STATUS_ID_fk FOREIGN KEY (STATUS_ID)
        REFERENCES STATUS_PRODUCTO(STATUS_ID)
)
TABLESPACE productos_c0_data_tbs
PCTFREE 10
LOB (VIDEO) STORE AS SECUREFILE (
    TABLESPACE productos_c2_lob_tbs
);

CREATE INDEX PRODUCTO_VENDEDOR_ID_idx ON PRODUCTO(VENDEDOR_ID)
    TABLESPACE productos_c0_idx_tbs;

CREATE INDEX PRODUCTO_CATEGORIA_ID_idx ON PRODUCTO(CATEGORIA_ID)
    TABLESPACE productos_c0_idx_tbs;

CREATE INDEX PRODUCTO_STATUS_ID_idx ON PRODUCTO(STATUS_ID)
    TABLESPACE productos_c0_idx_tbs;

------------------------------------------------------------
-- TABLA: FOTO
------------------------------------------------------------
CREATE TABLE FOTO(
    PRODUCTO_FOTO_ID NUMBER(18, 0) NOT NULL,
    FOTO             BLOB          NOT NULL,
    PRODUCTO_ID      NUMBER(18, 0) NOT NULL,
    CONSTRAINT FOTO_pk PRIMARY KEY (PRODUCTO_FOTO_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs,
    CONSTRAINT FOTO_PRODUCTO_ID_fk FOREIGN KEY (PRODUCTO_ID)
        REFERENCES PRODUCTO(PRODUCTO_ID)
)
TABLESPACE productos_c0_data_tbs
LOB (FOTO) STORE AS SECUREFILE (
    TABLESPACE productos_c2_lob_tbs
);

CREATE INDEX FOTO_PRODUCTO_ID_idx ON FOTO(PRODUCTO_ID)
    TABLESPACE productos_c0_idx_tbs;

------------------------------------------------------------
-- TABLA: HISTORICO_STATUS_PRODUCTO
------------------------------------------------------------
CREATE TABLE HISTORICO_STATUS_PRODUCTO(
    HISTORICO_ID NUMBER(18, 0) NOT NULL,
    FECHA_STATUS TIMESTAMP(6)  NOT NULL,
    PRODUCTO_ID  NUMBER(18, 0) NOT NULL,
    STATUS_ID    NUMBER(18, 0) NOT NULL,
    CONSTRAINT HISTORICO_STATUS_PRODUCTO_pk PRIMARY KEY (HISTORICO_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs,
    CONSTRAINT HISTORICO_STATUS_PRODUCTO_PRODUCTO_ID_fk FOREIGN KEY (PRODUCTO_ID)
        REFERENCES PRODUCTO(PRODUCTO_ID),
    CONSTRAINT HISTORICO_STATUS_PRODUCTO_STATUS_ID_fk FOREIGN KEY (STATUS_ID)
        REFERENCES STATUS_PRODUCTO(STATUS_ID)
)
TABLESPACE productos_c0_data_tbs;

CREATE INDEX HIST_STATUS_PROD_PRODUCTO_ID_idx
    ON HISTORICO_STATUS_PRODUCTO(PRODUCTO_ID)
    TABLESPACE productos_c0_idx_tbs;

CREATE INDEX HIST_STATUS_PROD_STATUS_ID_idx
    ON HISTORICO_STATUS_PRODUCTO(STATUS_ID)
    TABLESPACE productos_c0_idx_tbs;

------------------------------------------------------------
-- TABLA: SUBASTA
------------------------------------------------------------
CREATE TABLE SUBASTA(
    SUBASTA_ID      NUMBER(18, 0) NOT NULL,
    FECHA           TIMESTAMP(6)  NOT NULL,
    TOTAL_PRODUCTOS NUMBER(38, 0) NOT NULL,
    FECHA_FIN       DATE          NOT NULL,
    HORA_FIN        TIMESTAMP(6)  NOT NULL,
    CATEGORIA_ID    NUMBER(18, 0) NOT NULL,
    CONSTRAINT SUBASTA_pk PRIMARY KEY (SUBASTA_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs,
    CONSTRAINT SUBASTA_CATEGORIA_ID_fk FOREIGN KEY (CATEGORIA_ID)
        REFERENCES CATEGORIA(CATEGORIA_ID)
)
TABLESPACE productos_c0_data_tbs;

CREATE INDEX SUBASTA_CATEGORIA_ID_idx
    ON SUBASTA(CATEGORIA_ID)
    TABLESPACE productos_c0_idx_tbs;

------------------------------------------------------------
-- TABLA: OFERTA
------------------------------------------------------------
CREATE TABLE OFERTA(
    OFERTA_ID        NUMBER(18, 0) NOT NULL,
    ORDEN_COMPRA_RID NUMBER(18, 0) NOT NULL,
    RESEÑA_RID       NUMBER(18, 0),
    GANADOR          NUMBER(1, 0) NOT NULL,
    FECHA            TIMESTAMP(6) NOT NULL,
    IMPORTE          NUMBER(8, 2) NOT NULL,
    SUBASTA_ID       NUMBER(18, 0),
    COMPRADOR_ID     NUMBER(18, 0) NOT NULL,
    PRODUCTO_ID      NUMBER(18, 0) NOT NULL,
    CONSTRAINT OFERTA_pk PRIMARY KEY (OFERTA_ID)
        USING INDEX TABLESPACE productos_c0_idx_tbs,
    CONSTRAINT OFERTA_PRODUCTO_ID_fk FOREIGN KEY (PRODUCTO_ID)
        REFERENCES PRODUCTO(PRODUCTO_ID),
    CONSTRAINT OFERTA_COMPRADOR_ID_fk FOREIGN KEY (COMPRADOR_ID)
        REFERENCES COMPRADOR(COMPRADOR_ID),
    CONSTRAINT OFERTA_SUBASTA_ID_fk FOREIGN KEY (SUBASTA_ID)
        REFERENCES SUBASTA(SUBASTA_ID)
)
TABLESPACE productos_c0_data_tbs;

CREATE INDEX OFERTA_PRODUCTO_ID_idx ON OFERTA(PRODUCTO_ID)
    TABLESPACE productos_c0_idx_tbs;

CREATE INDEX OFERTA_COMPRADOR_ID_idx ON OFERTA(COMPRADOR_ID)
    TABLESPACE productos_c0_idx_tbs;

CREATE INDEX OFERTA_SUBASTA_ID_idx ON OFERTA(SUBASTA_ID)
    TABLESPACE productos_c0_idx_tbs;


