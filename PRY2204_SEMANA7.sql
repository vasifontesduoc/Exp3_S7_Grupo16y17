-- caso 1 creación de tablas
CREATE TABLE REGION (
id_region     NUMBER(2) GENERATED ALWAYS AS IDENTITY (START WITH 7 INCREMENT BY 2) NOT NULL,
nombre_region VARCHAR2(25) NOT NULL,
CONSTRAINT REGION_PK PRIMARY KEY (id_region)
);

CREATE TABLE IDIOMA (
id_idioma     NUMBER(3) GENERATED ALWAYS AS IDENTITY (START WITH 25 INCREMENT BY 3) NOT NULL,
nombre_idioma VARCHAR2(30) NOT NULL,
CONSTRAINT IDIOMA_PK PRIMARY KEY (id_idioma)
);

CREATE TABLE ESTADO_CIVIL (
id_estado_civil       NUMBER(8) NOT NULL,
descripcion_est_civil VARCHAR2(25),
CONSTRAINT ESTADO_CIVIL_PK PRIMARY KEY (id_estado_civil)
);

CREATE TABLE GENERO (
id_genero          VARCHAR2(2) NOT NULL,
descripcion_genero VARCHAR2(25),
CONSTRAINT GENERO_PK PRIMARY KEY (id_genero)
);

CREATE TABLE TITULO (
id_titulo          VARCHAR2(2) NOT NULL,
descripcion_titulo VARCHAR2(60),
CONSTRAINT TITULO_PK PRIMARY KEY (id_titulo)
);

CREATE SEQUENCE COMUNA_SEQ
START WITH 1101
INCREMENT BY 6;

CREATE TABLE COMUNA (
    id_comuna       NUMBER(5) NOT NULL,
    comuna_nombre   VARCHAR2(25) NOT NULL,
    cod_region      NUMBER(2)
);

ALTER TABLE COMUNA
ADD CONSTRAINT COMUNA_PK PRIMARY KEY (id_comuna);

ALTER TABLE COMUNA
ADD CONSTRAINT COMUNA_FK_REGION FOREIGN KEY (cod_region)
REFERENCES REGION(id_region);

CREATE SEQUENCE COMPANIA_SEQ
START WITH 10
INCREMENT BY 5;

CREATE TABLE COMPANIA (
    id_empresa          NUMBER(5) NOT NULL,
    nombre_empresa      VARCHAR2(60) NOT NULL,
    direccion_empresa   VARCHAR2(100) NOT NULL,
    sueldo_promedio     NUMBER(10),
    pct_aumento         NUMBER(5,2),
    id_comuna           NUMBER(5) NOT NULL
);

ALTER TABLE COMPANIA
ADD CONSTRAINT COMPANIA_PK PRIMARY KEY (id_empresa);

ALTER TABLE COMPANIA
ADD CONSTRAINT COMPANIA_FK_COMUNA FOREIGN KEY (id_comuna)
REFERENCES COMUNA(id_comuna);

CREATE TABLE PERSONA (
    rut_persona         NUMBER(8) NOT NULL,
    dv_persona          CHAR(1) NOT NULL,
    nombres             VARCHAR2(60) NOT NULL,
    apellido_paterno    VARCHAR2(25) NOT NULL,
    apellido_materno    VARCHAR2(25),
    id_genero           VARCHAR2(2) NOT NULL,
    id_estado_civil     NUMBER(8) NOT NULL,
    id_titulo           VARCHAR2(2) NOT NULL,
    fecha_nacimiento    DATE,
    email               VARCHAR2(60),
    direccion           VARCHAR2(100),
    id_comuna           NUMBER(5) NOT NULL
);

ALTER TABLE PERSONA
ADD CONSTRAINT PERSONA_PK PRIMARY KEY (rut_persona);

ALTER TABLE PERSONA
ADD CONSTRAINT PERSONA_FK_GENERO FOREIGN KEY (id_genero)
REFERENCES GENERO(id_genero);

ALTER TABLE PERSONA
ADD CONSTRAINT PERSONA_FK_ESTADO_CIVIL FOREIGN KEY (id_estado_civil)
REFERENCES ESTADO_CIVIL(id_estado_civil);

ALTER TABLE PERSONA
ADD CONSTRAINT PERSONA_FK_TITULO FOREIGN KEY (id_titulo)
REFERENCES TITULO(id_titulo);

ALTER TABLE PERSONA
ADD CONSTRAINT PERSONA_FK_COMUNA FOREIGN KEY (id_comuna)
REFERENCES COMUNA(id_comuna);

CREATE TABLE TELEFONO (
    rut_persona         NUMBER(8) NOT NULL,
    numero_telefono     NUMBER(9) NOT NULL,
    tipo_telefono       VARCHAR2(20),
    CONSTRAINT TELEFONO_PK PRIMARY KEY (rut_persona, numero_telefono),
    CONSTRAINT TELEFONO_FK_PERSONA FOREIGN KEY (rut_persona)
    REFERENCES PERSONA(rut_persona)
);

CREATE TABLE PERSONA_IDIOMA (
    rut_persona     NUMBER(8) NOT NULL,
    id_idioma       NUMBER(3) NOT NULL,
    nivel_idioma    VARCHAR2(20),
    CONSTRAINT PERSONA_IDIOMA_PK PRIMARY KEY (rut_persona, id_idioma),
    CONSTRAINT PI_FK_PERSONA FOREIGN KEY (rut_persona)
    REFERENCES PERSONA(rut_persona),
    CONSTRAINT PI_FK_IDIOMA FOREIGN KEY (id_idioma)
    REFERENCES IDIOMA(id_idioma)
);

-- caso 2 modificaciones solicitadas

ALTER TABLE PERSONA
ADD CONSTRAINT PERSONA_UN_EMAIL UNIQUE (email);

ALTER TABLE PERSONA
ADD CONSTRAINT PERSONA_CK_DV CHECK (dv_persona IN ('0','1','2','3','4','5','6','7','8','9','K'));

ALTER TABLE COMPANIA
ADD CONSTRAINT COMPANIA_CK_SUELDO CHECK (sueldo_promedio >= 450000);

-- caso 3 población de los datos

INSERT INTO REGION (nombre_region) VALUES ('ARICA Y PARINACOTA');
INSERT INTO REGION (nombre_region) VALUES ('METROPOLITANA');
INSERT INTO REGION (nombre_region) VALUES ('LA ARAUCANIA');

INSERT INTO IDIOMA (nombre_idioma) VALUES ('Ingles');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Chino');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Aleman');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Espanol');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Frances');

INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (COMUNA_SEQ.NEXTVAL, 'Arica', 7);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (COMUNA_SEQ.NEXTVAL, 'Santiago', 9);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (COMUNA_SEQ.NEXTVAL, 'Temuco', 11);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'CCyRojas', 'Amapolas 506', 1857000, 0.005, 1101);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'SenTty', 'Los Alamos 3490', 897000, 0.025, 1101);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'Praxia LTDA', 'Las Camelias 11098', 2157000, 0.035, 1107);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'TIC spa', 'FLORES S.A. 4357', 857000, NULL, 1107);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'SANTANA LTDA', 'AVDA VIC. MACKENA 106', 757000, 0.015, 1101);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'FLORES Y ASOCIADOS', 'PEDRO LATORRE 557', 589000, 0.015, 1107);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'J.A. HOFFMAN', 'LATINA D.32 509', 1857000, 0.025, 1113);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'CAGLIARI D.', 'ALAMEDA 206', 1857000, NULL, 1107);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'Rojas HNOS LTDA', 'SUCRE 106', 957000, 0.005, 1113);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, direccion_empresa, sueldo_promedio, pct_aumento, id_comuna) VALUES (COMPANIA_SEQ.NEXTVAL, 'FRIENDS P. S.A', 'SUECIA 506', 857000, 0.015, 1107);

-- caso 4 recuperación de datos

-- información de la empresa

SELECT
    nombre_empresa AS "Nombre Empresa",
    direccion_empresa AS "Dirección",
    sueldo_promedio AS "Renta Promedio",
    sueldo_promedio + (sueldo_promedio * NVL(pct_aumento, 0)) AS "Simulación de Renta"
FROM
    COMPANIA
ORDER BY
    sueldo_promedio DESC,
    nombre_empresa ASC;

-- mejora salarial

SELECT
    id_empresa AS "CODIGO",
    nombre_empresa AS "EMPRESA",
    sueldo_promedio AS "PROM RENTA ACTUAL",
    NVL(pct_aumento, 0) + 0.15 AS "PCT AUMENTADO EN 15%",
    sueldo_promedio + (sueldo_promedio * (NVL(pct_aumento, 0) + 0.15)) AS "RENTA AUMENTADA"
FROM
    COMPANIA
ORDER BY
    "PROM RENTA ACTUAL" ASC,
    "EMPRESA" DESC;