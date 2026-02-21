--ELIMINACION DE TABLAS:

DROP TABLE DOMINIO CASCADE CONSTRAINTS;
DROP TABLE TITULACION CASCADE CONSTRAINTS;
DROP TABLE PERSONAL CASCADE CONSTRAINTS;
DROP TABLE COMPANIA CASCADE CONSTRAINTS;
DROP TABLE COMUNA CASCADE CONSTRAINTS;
DROP TABLE TITULO CASCADE CONSTRAINTS;
DROP TABLE IDIOMA CASCADE CONSTRAINTS;
DROP TABLE GENERO CASCADE CONSTRAINTS;
DROP TABLE ESTADO_CIVIL CASCADE CONSTRAINTS;
DROP TABLE REGION CASCADE CONSTRAINTS;


--CREACION DE TABLAS Y SUS RESPECTIVAS PK Y FK
--CASO NUMERO : 1

CREATE TABLE REGION (
    id_region NUMBER(2) GENERATED ALWAYS AS IDENTITY (START WITH 7 INCREMENT BY 2),
    nombre_region VARCHAR2(25) NOT NULL
);

    ALTER TABLE REGION
    ADD CONSTRAINT region_pk 
    PRIMARY KEY (id_region);


CREATE TABLE ESTADO_CIVIL (
    id_estado_civil VARCHAR2(2) CONSTRAINT estado_civil_pk PRIMARY KEY,
    descripcion_est_civil VARCHAR2(25) NOT NULL
);

CREATE TABLE GENERO (
    id_genero VARCHAR2(3) CONSTRAINT genero_pk PRIMARY KEY,
    descripcion_genero VARCHAR2(25) NOT NULL
);

CREATE TABLE IDIOMA (
    id_idioma NUMBER(3)GENERATED ALWAYS AS IDENTITY (START WITH 25 INCREMENT BY 3),
    nombre_idioma VARCHAR2(30) NOT NULL
);

ALTER TABLE IDIOMA 
ADD CONSTRAINT idioma_pk 
PRIMARY KEY (id_idioma);


CREATE TABLE TITULO (
    id_titulo VARCHAR2(3)CONSTRAINT titulo_pk PRIMARY KEY,
    descripcion_titulo VARCHAR2(60) NOT NULL
);




CREATE TABLE COMUNA (
    id_comuna NUMBER(5),
    comuna_nombre VARCHAR2(25) NOT NULL,
    id_region NUMBER(2) NOT NULL
);  
    
    ALTER TABLE COMUNA
    ADD CONSTRAINT comuna_pk 
    PRIMARY KEY (id_comuna, id_region);
    
    
    ALTER TABLE COMUNA
    ADD CONSTRAINT comuna_region_fk 
    FOREIGN KEY (id_region) 
    REFERENCES region(id_region); 
    
    
    
    --CASO NUMERO : 3
    
    CREATE SEQUENCE seq_comuna
    START WITH 1101
    INCREMENT BY 6;




CREATE TABLE COMPANIA (
    id_empresa NUMBER(2) CONSTRAINT compania_pk PRIMARY KEY,
    nombre_empresa VARCHAR2(25) NOT NULL,
    calle VARCHAR2(50) NOT NULL,
    numeracion NUMBER(5) NOT NULL,
    renta_promedio NUMBER(10) NOT NULL,
    pct_aumento NUMBER(4,3) NOT NULL,
    cod_comuna NUMBER(5) NOT NULL,
    cod_region NUMBER(2) NOT NULL
 ); 
 
 
    ALTER TABLE COMPANIA
    ADD CONSTRAINT compania_nombre_empresa_un
    UNIQUE (nombre_empresa);
 
 
    ALTER TABLE COMPANIA
    ADD CONSTRAINT compania_comuna_fk 
    FOREIGN KEY (cod_comuna, cod_region) 
    REFERENCES comuna (id_comuna, id_region);
    
    
    ALTER TABLE COMPANIA 
    ADD CONSTRAINT compania_pct_aumento_ck 
    CHECK (pct_aumento >= 0);
    
    
    
    --CASO NUMERO: 3
    
    CREATE SEQUENCE seq_compania
    START WITH 10
    INCREMENT BY 5;
    
    


CREATE TABLE PERSONAL (
    rut_persona NUMBER(8) CONSTRAINT personal_pk PRIMARY KEY,
    dv_persona CHAR(1) NOT NULL,
    primer_nombre VARCHAR2(25) NOT NULL,
    segundo_nombre VARCHAR2(25),
    primer_apellido VARCHAR2(25) NOT NULL,
    segundo_apellido VARCHAR2(25),
    fecha_contratacion DATE NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    email VARCHAR2(100),
    calle VARCHAR2(50) NOT NULL,
    numeracion NUMBER(5) NOT NULL,
    sueldo NUMBER(10) NOT NULL,
    cod_comuna NUMBER(5) NOT NULL,
    cod_region NUMBER(2) NOT NULL,
    cod_genero VARCHAR2(3) NOT NULL,
    cod_estado_civil VARCHAR2(2) NOT NULL,
    cod_empresa NUMBER(2) NOT NULL,
    encargado_rut NUMBER(8)
);    
    
    ALTER TABLE PERSONAL
    ADD CONSTRAINT personal_compania_fk 
    FOREIGN KEY (cod_empresa) 
    REFERENCES compania (id_empresa);
    
    ALTER TABLE PERSONAL
    ADD CONSTRAINT personal_comuna_fk 
    FOREIGN KEY (cod_comuna, cod_region) 
    REFERENCES comuna (id_comuna, id_region);
    
    ALTER TABLE PERSONAL
    ADD CONSTRAINT personal_estado_civil_fk 
    FOREIGN KEY (cod_estado_civil) 
    REFERENCES estado_civil (id_estado_civil);
    
    ALTER TABLE PERSONAL
    ADD CONSTRAINT personal_genero_fk 
    FOREIGN KEY (cod_genero) 
    REFERENCES genero (id_genero);
    
    ALTER TABLE PERSONAL
    ADD CONSTRAINT personal_personal_fk 
    FOREIGN KEY (encargado_rut) 
    REFERENCES personal (rut_persona);
    
    
    --CASO NUMERO: 2
    
    ALTER TABLE PERSONAL 
    ADD CONSTRAINT personal_sueldo_min_ck 
    CHECK (sueldo >= 450000);
    
    ALTER TABLE PERSONAL 
    ADD CONSTRAINT personal_dv_persona_ck 
    CHECK (dv_persona IN ('0','1','2','3','4','5','6','7','8','9','K'));
    
    
    ALTER TABLE PERSONAL
    ADD CONSTRAINT personal_email_un
    UNIQUE (email);
    



CREATE TABLE TITULACION (
    cod_titulo VARCHAR2(3),
    persona_rut NUMBER(8),
    fecha_titulacion DATE NOT NULL,
    
    PRIMARY KEY (cod_titulo, persona_rut),
    CONSTRAINT titulacion_titulo_fk FOREIGN KEY (cod_titulo) REFERENCES titulo (id_titulo),
    CONSTRAINT titulacion_personal_fk FOREIGN KEY (persona_rut) REFERENCES personal (rut_persona)
);



CREATE TABLE DOMINIO (
    id_idioma NUMBER(3),
    persona_rut NUMBER(8),
    nivel VARCHAR2(25) NOT NULL,
    
    
    CONSTRAINT dominio_pk PRIMARY KEY (id_idioma, persona_rut),
    CONSTRAINT dominio_idioma_fk FOREIGN KEY (id_idioma) REFERENCES IDIOMA (id_idioma),
    CONSTRAINT dominio_personal_fk FOREIGN KEY (persona_rut) REFERENCES PERSONAL (rut_persona)
);





--CASO NUMERO : 3

--TABLA REGION:

INSERT INTO REGION (nombre_region) VALUES ('ARICA Y PARINACOTA'); -- ID 7
INSERT INTO REGION (nombre_region) VALUES ('SANTIAGO');           -- ID 9
INSERT INTO REGION (nombre_region) VALUES ('LA ARAUCANIA');       -- ID 11



--TABLA IDIOMA:

INSERT INTO IDIOMA (nombre_idioma) VALUES ('Ingles');  -- ID 25
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Chino');   -- ID 28
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Aleman');  -- ID 31
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Espanol'); -- ID 34
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Frances'); -- ID 37

--TABLA COMUNA:

INSERT INTO COMUNA (id_comuna, comuna_nombre, id_region) 
VALUES (seq_comuna.NEXTVAL, 'Arica', 7);    -- ID 1101

INSERT INTO COMUNA (id_comuna, comuna_nombre, id_region) 
VALUES (seq_comuna.NEXTVAL, 'Santiago', 9); -- ID 1107

INSERT INTO COMUNA (id_comuna, comuna_nombre, id_region) 
VALUES (seq_comuna.NEXTVAL, 'Temuco', 11);  -- ID 1113



--TABLA COMPAÑIA:

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'CCyRojas', 'Amapolas', 506, 1857000, 0.5, 1101, 7); -- ID 10

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'SenTTy', 'Los Alamos', 3490, 897000, 0.025, 1101, 7); -- ID 15

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'Praxia LTDA', 'Las Camelias', 11098, 2157000, 0.035, 1107, 9); -- ID 20

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'TIC spa', 'FLORES S.A.', 4357, 857000, NULL, 1107, 9); -- ID 25

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'SANTANA LTDA', 'AVDA VIC. MACKENA', 106, 757000, 0.015, 1101, 7); -- ID 30

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'FLORES Y ASOCIADOS', 'PEDRO LATORRE', 557, 589000, 0.015, 1107, 9); -- ID 35

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'J.A. HOFFMAN', 'LATINA D.32', 509, 1857000, 0.025, 1113, 11); -- ID 40

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'CAGLIARI D.', 'ALAMEDA', 206, 1857000, NULL, 1107, 9); -- ID 45

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'Rojas HNOS LTDA', 'SUCRE', 106, 957000, 0.005, 1113, 11); -- ID 50

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region)
VALUES (seq_compania.NEXTVAL, 'FRIENDS P. S.A', 'SUECIA', 506, 857000, 0.015, 1113, 11); -- ID 55



--CASO NUMERO : 4


SELECT nombre_empresa AS Nombre_Empresa,
       calle || ' ' || numeracion AS Direccion,
       renta_promedio AS Renta_Promedio,
       renta_promedio + (renta_promedio * pct_aumento) AS Simulacion_Renta
FROM COMPANIA
ORDER BY Renta_Promedio DESC, 
         Nombre_Empresa ASC;



--CASO NUMERO : 5


SELECT id_empresa AS CODIGO,
       nombre_empresa AS EMPRESA,
       renta_promedio AS PROM_RENTA_ACTUAL,
       pct_aumento + 0.15 AS PCT_AUMENTADO_EN_15,
       renta_promedio * (pct_aumento + 0.15) AS RENTA_AUMENTADA
FROM COMPANIA
ORDER BY PROM_RENTA_ACTUAL ASC, 
         EMPRESA DESC;









