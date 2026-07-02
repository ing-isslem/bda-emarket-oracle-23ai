-- NOTE: Credentials were replaced with SQL*Plus substitution variables for public repository safety.
------------------------------------------------------------
-- MÓDULO COMPRAS - eMARKET (con TABLESPACES e ÍNDICES)
-- Autor: HDM
-- Fecha: 08/12/2025
------------------------------------------------------------

CONNECT usr_compras/&COMPRAS_PASSWORD@pdb_compras;

------------------------------------------------------------
-- TABLE: BANCO
------------------------------------------------------------
CREATE TABLE BANCO(
    BANCO_ID       NUMBER(18,0)    NOT NULL,
    DESCRIPCION    VARCHAR2(40)    NOT NULL,
    NOMBRE         VARCHAR2(40)    NOT NULL,
    CONSTRAINT BANCO_BANCO_ID_pk PRIMARY KEY (BANCO_ID)
        USING INDEX TABLESPACE compras_c0_idx_tbs
)
TABLESPACE compras_c0_data_tbs;

CREATE INDEX BANCO_NOMBRE_idx 
    ON BANCO(NOMBRE)
    TABLESPACE compras_c0_idx_tbs;

------------------------------------------------------------
-- TABLE: PAQUETERIA
------------------------------------------------------------
CREATE TABLE PAQUETERIA(
    PAQUETERIA_ID     NUMBER(18,0)    NOT NULL,
    PAQUETERIA_AUX    NUMBER(18,0),
    RFC               VARCHAR2(13)    NOT NULL,
    NOMBRE            VARCHAR2(40)    NOT NULL,
    CONSTRAINT PAQUETERIA_PAQUETERIA_ID_pk PRIMARY KEY (PAQUETERIA_ID)
        USING INDEX TABLESPACE compras_c0_idx_tbs,
    CONSTRAINT PAQUETERIA_PAQUETERIA_AUX_fk FOREIGN KEY (PAQUETERIA_AUX)
        REFERENCES PAQUETERIA(PAQUETERIA_ID)
)
TABLESPACE compras_c0_data_tbs;

CREATE INDEX PAQUETERIA_AUX_idx 
    ON PAQUETERIA(PAQUETERIA_AUX)
    TABLESPACE compras_c0_idx_tbs;

------------------------------------------------------------
-- TABLE: ORDEN_COMPRA
------------------------------------------------------------
CREATE TABLE ORDEN_COMPRA(
    ORDEN_COMPRA_ID   NUMBER(18,0)    NOT NULL,
    FOLIO             VARCHAR2(15)    NOT NULL,
    FECHA             TIMESTAMP(6)    NOT NULL,
    DIRECCION         VARCHAR2(40)    NOT NULL,
    TOTAL             NUMBER(8,2)     NOT NULL,
    COMPRADOR_RID     NUMBER(18,0)    NOT NULL,
    CONSTRAINT ORDEN_COMPRA_ORDEN_COMPRA_ID_pk PRIMARY KEY (ORDEN_COMPRA_ID)
        USING INDEX TABLESPACE compras_c0_idx_tbs
)
TABLESPACE compras_c0_data_tbs;

CREATE INDEX ORDEN_COMPRA_FOLIO_idx 
    ON ORDEN_COMPRA(FOLIO)
    TABLESPACE compras_c0_idx_tbs;

------------------------------------------------------------
-- TABLE: FACTURA
------------------------------------------------------------
CREATE TABLE FACTURA(
    FACTURA_ID        NUMBER(18,0)    NOT NULL,
    FOLIO             VARCHAR2(6)     NOT NULL,
    MONTO_TOTAL       NUMBER(8,2)     NOT NULL,
    COMISION          NUMBER(8,2)     NOT NULL,
    PAQUETERIA_ID     NUMBER(18,0)    NOT NULL,
    ORDEN_COMPRA_ID   NUMBER(18,0)    NOT NULL,
    CONSTRAINT FACTURA_FACTURA_ID_pk PRIMARY KEY (FACTURA_ID)
        USING INDEX TABLESPACE compras_c0_idx_tbs,
    CONSTRAINT FACTURA_PAQUETERIA_ID_fk FOREIGN KEY (PAQUETERIA_ID)
        REFERENCES PAQUETERIA(PAQUETERIA_ID),
    CONSTRAINT FACTURA_ORDEN_COMPRA_ID_fk FOREIGN KEY (ORDEN_COMPRA_ID)
        REFERENCES ORDEN_COMPRA(ORDEN_COMPRA_ID)
)
TABLESPACE compras_c0_data_tbs;

CREATE INDEX FACTURA_PAQUETERIA_ID_idx 
    ON FACTURA(PAQUETERIA_ID)
    TABLESPACE compras_c0_idx_tbs;

CREATE INDEX FACTURA_ORDEN_COMPRA_ID_idx 
    ON FACTURA(ORDEN_COMPRA_ID)
    TABLESPACE compras_c0_idx_tbs;

------------------------------------------------------------
-- TABLE: MONITOREO
------------------------------------------------------------
CREATE TABLE MONITOREO(
    MONITOREO_ID     NUMBER(18,0)     NOT NULL,
    FECHA            TIMESTAMP(6)     NOT NULL,
    LATITUD          NUMBER(9,7)      NOT NULL,
    LONGITUD         NUMBER(9,7)      NOT NULL,
    FACTURA_ID       NUMBER(18,0)     NOT NULL,
    CONSTRAINT MONITOREO_MONITOREO_ID_pk PRIMARY KEY (MONITOREO_ID)
        USING INDEX TABLESPACE compras_c0_idx_tbs,
    CONSTRAINT MONITOREO_FACTURA_ID_fk FOREIGN KEY (FACTURA_ID)
        REFERENCES FACTURA(FACTURA_ID)
)
TABLESPACE compras_c0_data_tbs;

CREATE INDEX MONITOREO_FACTURA_ID_idx 
    ON MONITOREO(FACTURA_ID)
    TABLESPACE compras_c0_idx_tbs;

------------------------------------------------------------
-- TABLE: TARJETA
------------------------------------------------------------
CREATE TABLE TARJETA(
    TARJETA_ID      NUMBER(18,0)     NOT NULL,
    NUMERO          VARCHAR2(16)     NOT NULL,
    ANO_EXP         VARCHAR2(4)      NOT NULL,
    MES_EXP         VARCHAR2(2)      NOT NULL,
    CVV             VARCHAR2(3)      NOT NULL,
    BANCO_ID        NUMBER(18,0)     NOT NULL,
    COMPRADOR_RID   NUMBER(18,0)     NOT NULL,
    CONSTRAINT TARJETA_TARJETA_ID_pk PRIMARY KEY (TARJETA_ID)
        USING INDEX TABLESPACE compras_c0_idx_tbs,
    CONSTRAINT TARJETA_BANCO_ID_fk FOREIGN KEY (BANCO_ID)
        REFERENCES BANCO(BANCO_ID)
)
TABLESPACE compras_c0_data_tbs;

CREATE INDEX TARJETA_BANCO_ID_idx 
    ON TARJETA(BANCO_ID)
    TABLESPACE compras_c0_idx_tbs;

------------------------------------------------------------
-- TABLE: PAGO
------------------------------------------------------------
CREATE TABLE PAGO(
    PAGO_ID           NUMBER(18,0)    NOT NULL,
    IMPORTE           NUMBER(8,2)     NOT NULL,
    FECHA             TIMESTAMP(6)    NOT NULL,
    COMPRADOR_RID     NUMBER(18,0)    NOT NULL,
    ORDEN_COMPRA_ID   NUMBER(18,0)    NOT NULL,
    TARJETA_ID        NUMBER(18,0)    NOT NULL,
    CONSTRAINT PAGO_PAGO_ID_pk PRIMARY KEY (PAGO_ID)
        USING INDEX TABLESPACE compras_c0_idx_tbs,
    CONSTRAINT PAGO_TARJETA_ID_fk FOREIGN KEY (TARJETA_ID)
        REFERENCES TARJETA(TARJETA_ID),
    CONSTRAINT PAGO_ORDEN_COMPRA_ID_fk FOREIGN KEY (ORDEN_COMPRA_ID)
        REFERENCES ORDEN_COMPRA(ORDEN_COMPRA_ID)
)
TABLESPACE compras_c0_data_tbs;

CREATE INDEX PAGO_TARJETA_ID_idx 
    ON PAGO(TARJETA_ID)
    TABLESPACE compras_c0_idx_tbs;

CREATE INDEX PAGO_ORDEN_COMPRA_ID_idx 
    ON PAGO(ORDEN_COMPRA_ID)
    TABLESPACE compras_c0_idx_tbs;

------------------------------------------------------------
-- TABLE: RESENA
------------------------------------------------------------
CREATE TABLE RESENA(
    RESENA_ID        NUMBER(18,0)     NOT NULL,
    PRODUCTO_RID     NUMBER(18,0)     NOT NULL,
    ESTRELLAS        BINARY_FLOAT     NOT NULL,
    COMENTARIO       VARCHAR2(100)    NOT NULL,
    CONSTRAINT RESENA_RESENA_ID_pk PRIMARY KEY (RESENA_ID)
        USING INDEX TABLESPACE compras_c0_idx_tbs
)
TABLESPACE compras_c0_data_tbs;

