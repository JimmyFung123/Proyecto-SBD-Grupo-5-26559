
CREATE SEQUENCE id_empleado_profesional_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9999
CACHE 1;

CREATE TABLE EMPLEADO_PROFESIONAL(
	id NUMERIC(4,0) DEFAULT nextval(' id_empleado_profesional_secuencia') PRIMARY KEY,
	doc_identidad VARCHAR(15) NOT NULL UNIQUE,
	primer_nombre VARCHAR(15) NOT NULL,
	primer_apellido VARCHAR(15) NOT NULL,
	segundo_apellido VARCHAR (15) NOT NULL,
	nacimiento DATE NOT NULL,
	numerotlf VARCHAR (15) NOT NULL,
	segundo_nombre VARCHAR(15)
);

CREATE SEQUENCE id_formacion_profesional_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9999
CACHE 1;

CREATE TABLE FORMACION_PROFESIONAL(
	id NUMERIC(4,0) DEFAULT nextval('id_formacion_profesional_secuencia') NOT NULL,
	id_empleado NUMERIC (4,0) NOT NULL,
	titulo VARCHAR(50) NOT NULL,
	fecha DATE NOT NULL,
	descripcion_esp VARCHAR(150) NOT NULL,
	CONSTRAINT FK_empleado FOREIGN KEY (id_empleado) REFERENCES EMPLEADO_PROFESIONAL(id),
	CONSTRAINT PK_formacion PRIMARY KEY (id_empleado,id)
);

CREATE SEQUENCE id_idiomas_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 999
CACHE 1;

CREATE TABLE IDIOMAS(
	id NUMERIC(3,0) DEFAULT nextval('id_idiomas_secuencia') PRIMARY KEY,
	nombre VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE E_I(
	id_empleado numeric(4,0) NOT NULL,
	id_idioma numeric(3,0) NOT NULL,
	CONSTRAINT FK_emp FOREIGN KEY (id_empleado) REFERENCES EMPLEADO_PROFESIONAL (id),
	CONSTRAINT FK_idioma FOREIGN KEY (id_idioma) REFERENCES IDIOMAS (id),
	CONSTRAINT PK_E_I PRIMARY KEY (id_empleado,id_idioma)
);

CREATE SEQUENCE id_empleado_mant_vig_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9999
CACHE 1;

CREATE TABLE EMPLEADO_MANT_VIG(
	id NUMERIC(4,0) DEFAULT nextval('id_empleado_mant_vig_secuencia') PRIMARY KEY,
	doc_identidad VARCHAR(15) NOT NULL UNIQUE,
	nombre VARCHAR(30) NOT NULL,
	apellido VARCHAR(30) NOT NULL,
	tipo VARCHAR (13) NOT NULL,
	CONSTRAINT tipo_empleado CHECK(tipo IN ('VIGILANCIA','MANTENIMIENTO'))
);

CREATE SEQUENCE id_lugar_geografico_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9999
CACHE 1;

CREATE TABLE lugar_geografico (
    id NUMERIC(4,0) DEFAULT nextval('id_lugar_geografico_secuencia')PRIMARY KEY,
    nombre VARCHAR(25) NOT NULL,
    tipo VARCHAR(3) NOT NULL,
    continente VARCHAR(2),
    id_padre NUMERIC(4,0),
	CONSTRAINT fk_padre FOREIGN KEY (id_padre) REFERENCES lugar_geografico(id),
    CONSTRAINT tipo_lugar CHECK (tipo IN ('P','CIU','EST')),
    CONSTRAINT continente_lugar CHECK (continente IN ('AM','AF','AS','EU','OC'))
);

CREATE SEQUENCE id_museos_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 8
CACHE 1;

CREATE TABLE museos(
	id numeric (1,0) DEFAULT nextval('id_museos_secuencia') PRIMARY KEY,
	nombre varchar(50) NOT NULL,
	tipo_institucion varchar(7) NOT NULL,
	fecha_fundacion DATE NOT NULL,
	mision varchar(200) NOT NULL,
	id_lugar NUMERIC(4,0) NOT NULL,
	CONSTRAINT FK_lugar FOREIGN KEY(id_lugar) REFERENCES lugar_geografico(id),
	CONSTRAINT tipo_de_institucion CHECK(tipo_institucion IN ('PUBLICA','PRIVADA'))
); 

CREATE SEQUENCE id_eventos_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
CACHE 1;

CREATE TABLE EVENTOS (
	id NUMERIC(4,0) DEFAULT nextval('id_eventos_secuencia') NOT NULL,
	id_museo NUMERIC(1,0) NOT NULL,
	fecha_inicio DATE NOT NULL,
	fecha_fin DATE NOT NULL,
	nombre VARCHAR(20) NOT NULL,
	tipo VARCHAR(10) NOT NULL,
	descripcion VARCHAR(100) NOT NULL,
	costo_dolares NUMERIC (4,2),
	cantidad_visitantes NUMERIC (4,0),
	institucion_educacional VARCHAR (30),
	CONSTRAINT FK_museo FOREIGN KEY (id_museo) REFERENCES MUSEOS (id),
	CONSTRAINT PK_evento PRIMARY KEY (id_museo, id),
	CONSTRAINT tipo_evento CHECK (tipo IN ('EVENTO', 'EXPOSICION'))
);


CREATE TABLE tipo_tickets(
    id_museo NUMERIC(1,0) NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date,
    precio_dolares numeric(6,2)NOT NULL,
    tipo varchar(20) NOT NULL,
    constraint check_tipo CHECK(tipo in ('ADULTO','INFANTE','ESTUDIANTE','TERCERA EDAD')),
    constraint FK_museo Foreign Key(id_museo) references museos(id),
    constraint PK_museo Primary Key(id_museo,fecha_inicio)
);


CREATE SEQUENCE id_tickets_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
CACHE 1;

CREATE TABLE tickets(
    id_museo NUMERIC(1,0) not null, 
    id NUMERIC(5,0) DEFAULT nextval('id_tickets_secuencia') not null,
    fecha_hora_emision TIMESTAMP not null, 
    monto_dolares numeric(8,2) not null,
    tipo varchar(20) not null, 
    constraint check_tipo check(tipo in ('ADULTO','INFANTE','ESTUDIANTE','TERCERA EDAD')),
    constraint FK_museo Foreign Key (id_museo) references museos(id),
    constraint PK_museo_ticket Primary Key(id_museo,id)
);


CREATE SEQUENCE id_artistas_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9999
CACHE 1;

CREATE TABLE artistas (
	id NUMERIC(4,0) DEFAULT nextval('id_artistas_secuencia') PRIMARY KEY,
	p_nombre VARCHAR(15),
	s_nombre VARCHAR(15),	
	p_apellido VARCHAR(15),
	s_apellido VARCHAR(15),	
	apodo VARCHAR(15),
	nacimiento DATE,
	deceso DATE,
	id_lugar NUMERIC (4,0),
	CONSTRAINT FK_lugar FOREIGN KEY(id_lugar) REFERENCES lugar_geografico(id)
);

CREATE TABLE dia_horario(
    id_museo numeric(1,0) not null,
    dia date not null,
    hora_apertura time not null,
    hora_cierre time not null,
    constraint FK_id_museo Foreign Key(id_museo)
        references museos(id),
    constraint PK_dia_horario Primary Key(id_museo,dia)
);

CREATE SEQUENCE id_obras_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9999
CACHE 1;

CREATE table obras(
	id NUMERIC (4,0) DEFAULT nextval('id_obras_secuencia') PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL,
	fecha_elaboracion DATE NOT NULL,
	tipo VARCHAR(9) NOT NULL,
	tematica VARCHAR(40) NOT NULL,
	tamano varchar(55) NOT NULL,
	periodo varchar(40),
	descrip_mov_art_est varchar(100),
	descrip_material varchar(100),
	CONSTRAINT tipo_de_obra CHECK(tipo IN('PINTURA','ESCULTURA'))
);

CREATE TABLE art_ob(
	id_artista NUMERIC(4,0) NOT NULL,
	id_obra NUMERIC (4,0) NOT NULL,
	CONSTRAINT FK_artista FOREIGN KEY (id_artista) REFERENCES artistas(id),
	CONSTRAINT FK_obra FOREIGN KEY (id_obra) REFERENCES obras(id),
	CONSTRAINT PK_art_ob PRIMARY KEY (id_artista, id_obra)
);

CREATE TABLE historico_historia_museo(
	id_museo NUMERIC(1,0) NOT NULL,
	anio DATE NOT NULL,
	hechos varchar(350) NOT NULL,
	CONSTRAINT FK_museo FOREIGN KEY(id_museo) REFERENCES museos(id),
	CONSTRAINT PK_historico_historia_museo PRIMARY KEY(id_museo, anio)
);
CREATE SEQUENCE id_estructura_fisica_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 99999
CACHE 1;

CREATE TABLE estructura_fisica(
	id_museo NUMERIC(1,0) NOT NULL,
	id NUMERIC(5,0) DEFAULT nextval('id_estructura_fisica_secuencia') NOT NULL,
	nombre varchar(50) NOT NULL,
	tipo varchar(8) NOT NULL,
	descripcion varchar(150),
	direccion varchar(75),
	id_padre_museo numeric(1,0),
	id_padre_estructura NUMERIC(5,0), 
	CONSTRAINT tipo_estructura CHECK (tipo IN('EDIFICIO','PISO','AREA')),
	CONSTRAINT FK_museo FOREIGN KEY (id_museo) REFERENCES museos(id),
	CONSTRAINT PK_estructura PRIMARY KEY(id_museo,id),
	CONSTRAINT FK_padre_museo FOREIGN KEY (id_padre_museo, id_padre_estructura) REFERENCES estructura_fisica(id_museo, id)
);

CREATE SEQUENCE id_sala_exp_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 999
CACHE 1;

CREATE TABLE sala_exp(
	id_museo NUMERIC(1,0) NOT NULL,
	id_estructura_fisica NUMERIC(5,0) NOT NULL,
	id NUMERIC(3,0) DEFAULT nextval('id_sala_exp_secuencia') NOT NULL,
	nombre varchar(50) NOT NULL,
	descripcion varchar(150),
	CONSTRAINT FK_estructura FOREIGN KEY (id_museo,id_estructura_fisica) REFERENCES estructura_fisica(id_museo,id),
	CONSTRAINT PK_sala PRIMARY KEY (id_museo,id_estructura_fisica,id)
);

CREATE SEQUENCE id_estructura_org_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 999
CACHE 1;

CREATE TABLE estructura_org(
	id_museo numeric(1,0) NOT NULL,
	id NUMERIC(3,0) DEFAULT nextval('id_estructura_org_secuencia') NOT NULL,
	nombre varchar(50) NOT NULL,
	tipo varchar(15) NOT NULL,
	nivel NUMERIC(1,0) NOT NULL,
	descripcion varchar(200) NOT NULL,
	id_padre_museo NUMERIC(1,0),
	id_padre_estructura NUMERIC(3,0),
	CONSTRAINT tipo_estructura CHECK(tipo IN('DIRECCION','DEPARTAMENTO','SECCION','SUBDEPARTAMENTO','SUBSECCION')),
	CONSTRAINT FK_museo FOREIGN KEY (id_museo) REFERENCES museos(id),
	CONSTRAINT PK_estructura_org PRIMARY KEY (id_museo, id),
	CONSTRAINT FK_padre FOREIGN KEY (id_padre_museo,id_padre_estructura) REFERENCES estructura_org(id_museo,id)
);

CREATE SEQUENCE id_colecciones_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 999
CACHE 1;

CREATE TABLE colecciones(
    id_museo numeric(1,0) not null,
    id_estructura_org NUMERIC(3,0) not null,
    id numeric(3,0) DEFAULT nextval('id_colecciones_secuencia') not null,
    nombre varchar(50) not null,
    descripcion varchar(500) not null,
    palabra_clave varchar(20) not null,
    orden_recorrido numeric(4,0) not null,
	constraint FK_id_estructura_org Foreign Key(id_museo,id_estructura_org) references estructura_org(id_museo,id),
    constraint PK_colecciones Primary Key(id_museo,id_estructura_org,id) 
);


CREATE TABLE historico_cierre(
	id_museo NUMERIC(1,0) NOT NULL,
	id_estructura_fisica NUMERIC(5,0) NOT NULL,
	id_sala NUMERIC(3,0) NOT NULL,
	fecha_inicio DATE NOT NULL,
	fecha_fin DATE,
	CONSTRAINT FK_sala FOREIGN KEY(id_museo,id_estructura_fisica,id_sala) REFERENCES sala_exp(id_museo,id_estructura_fisica,id),
	CONSTRAINT PK_historico_cierre PRIMARY KEY(id_museo,id_estructura_fisica,id_sala,fecha_inicio)
);


CREATE TABLE historico_empleado(
	id_museo NUMERIC(1,0) NOT NULL,
	id_estructura_org NUMERIC(3,0) NOT NULL,
	id_empleado NUMERIC(4,0) NOT NULL,
	fecha_inicio DATE NOT NULL,
	cargo varchar(13),
	fecha_fin DATE,
	CONSTRAINT tipo_cargo CHECK(cargo IN('DIRECTOR','CURADOR','RESTAURADOR','ADMINISTRADOR')),
	CONSTRAINT FK_estructura_org FOREIGN KEY(id_museo,id_estructura_org) REFERENCES estructura_org(id_museo,id),
	CONSTRAINT FK_empleado FOREIGN KEY(id_empleado) REFERENCES EMPLEADO_PROFESIONAL(id),
	CONSTRAINT PK_historico_empleado PRIMARY KEY(id_museo,id_estructura_org,id_empleado,fecha_inicio)	
);


CREATE TABLE ASIGNACION_MENSUAL(
	mes_anio DATE NOT NULL,
	id_empleado NUMERIC(4,0) NOT NULL,
	id_museo NUMERIC(1,0) NOT NULL,
	id_estructura_fisica NUMERIC(5,0) NOT NULL,
	turno VARCHAR (10) NOT NULL,
	CONSTRAINT FK_empleado FOREIGN KEY (id_empleado) REFERENCES EMPLEADO_MANT_VIG (id),
	CONSTRAINT FK_estructura FOREIGN KEY (id_estructura_fisica,id_museo) REFERENCES ESTRUCTURA_FISICA (id,id_museo),
	CONSTRAINT PK_asignacion PRIMARY KEY (id_museo, mes_anio, id_empleado, id_estructura_fisica),
	CONSTRAINT tipo_turno CHECK (turno IN ('MATUTINO','NOCTURNO','VESPERTINO'))
);

CREATE TABLE COL_SAL(
	id_museo1 NUMERIC(1,0) NOT NULL,
	id_estructura_org NUMERIC(3,0) NOT NULL,
	id_coleccion NUMERIC(3,0) NOT NULL,
	id_museo2 NUMERIC(1,0) NOT NULL,
	id_estructura_fisica NUMERIC(5,0) NOT NULL,
	id_sala NUMERIC(3,0) NOT NULL,
	orden NUMERIC (2,0) NOT NULL,
	CONSTRAINT FK_sala FOREIGN KEY (id_museo2, id_estructura_fisica, id_sala) REFERENCES SALA_EXP (id_museo,id_estructura_fisica,id),
	CONSTRAINT FK_coleccion FOREIGN KEY (id_museo1, id_estructura_org, id_coleccion) REFERENCES COLECCIONES (id_museo,id_estructura_org,id),
	CONSTRAINT PK_col_sal PRIMARY KEY(id_museo1,id_estructura_org,id_coleccion,id_museo2, id_estructura_fisica,id_sala)
);
CREATE SEQUENCE idcatmuseo_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 99999
CACHE 1;

CREATE TABLE historico_obras_mov(
    id_obra NUMERIC(4,0) NOT NULL,
    idcatmuseo NUMERIC(5,0) DEFAULT nextval('idcatmuseo_secuencia') NOT NULL,
    fecha_adquisicion date NOT NULL,
    tipo_llegada varchar(50) NOT NULL,
    destacadas varchar(20) NOT NULL,
    id_emp_pro NUMERIC(4,0) NOT NULL,
    id_museo1 NUMERIC(1,0) NOT NULL,
    id_estructura_org NUMERIC(3,0) NOT NULL,
    id_coleccion NUMERIC(3,0) NOT NULL,
    id_museo2 NUMERIC(1,0) NOT NULL,
    id_estructura_fis NUMERIC(5,0) NOT NULL,
    id_sala_expo NUMERIC(3,0) NOT NULL,
	fecha_fin date,
	orden_recorrido numeric(4,0),
	valor_monetario numeric(12,2),
    constraint check_tipo_llegada CHECK(tipo_llegada in('COMPRADA','DONADA','COMPRADA A OTRO MUSEO','DONADO POR OTRO MUSEO')),
    constraint check_destacadas CHECK(destacadas in('SI','NO')),
    constraint PK_obra PRIMARY KEY(id_obra,idcatmuseo),
    constraint FK_Obra FOREIGN KEY(id_obra) REFERENCES obras(id),
    constraint FK_emp  FOREIGN KEY(id_emp_pro) REFERENCES EMPLEADO_PROFESIONAL(id),
    constraint FK_coleccion FOREIGN KEY(id_museo1,id_estructura_org,id_coleccion) REFERENCES colecciones(id_museo,id_estructura_org,id),
    constraint FK_sala_exp FOREIGN KEY(id_museo2,id_estructura_fis,id_sala_expo) REFERENCES sala_exp(id_museo,id_estructura_fisica,id)
);

CREATE SEQUENCE id_programa_mantenimiento_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9999
CACHE 1;

CREATE TABLE programa_mantenimiento(
    id_obra NUMERIC(4,0) not null,
	idcatmuseo NUMERIC(5,0) not null,
    id NUMERIC(4,0) DEFAULT nextval ('id_programa_mantenimiento_secuencia') not null,
    actividad varchar(100) not null,
    frecuencia varchar(10) not null,
    tipo_responsable varchar(11) not null,
    constraint check_tip_respons check(tipo_responsable in('CURADOR','RESTAURADOR')),
	constraint check_frecuencia check(frecuencia in('DIARIA','SEMANAL','MENSUAL','TRIMESTRAL','ANUAL','SEMESTRAL')),
    constraint FK_id_obra Foreign Key(id_obra,idcatmuseo) references historico_obras_mov(id_obra,idcatmuseo), 
    constraint PK_programa Primary Key(idcatmuseo,id_obra,id)
);

CREATE SEQUENCE id_act_mantenimiento_secuencia
START WITH 1
INCREMENT BY 1
MINVALUE 1
MAXVALUE 9999
CACHE 1;

CREATE TABLE ACT_MANTENIMIENTO( 
    id NUMERIC(4,0) DEFAULT nextval('id_act_mantenimiento_secuencia') NOT NULL, 
    id_programa NUMERIC(4,0) NOT NULL, 
    id_obra NUMERIC(4,0) NOT NULL, 
    id_empleado NUMERIC(4,0) NOT NULL, 
    idcatmuseo NUMERIC(5,0) NOT NULL, 
    fecha_inicio DATE NOT NULL, 
    descripcion VARCHAR(100) NOT NULL, 
    fecha_fin DATE, 
    CONSTRAINT FK_empleado FOREIGN KEY (id_empleado) REFERENCES EMPLEADO_PROFESIONAL (id), 
    CONSTRAINT FK_programa FOREIGN KEY (id_programa,id_obra,idcatmuseo) REFERENCES programa_mantenimiento (id, id_obra, idcatmuseo), 
    CONSTRAINT PK_act PRIMARY KEY (id_programa,id,id_obra,idcatmuseo) 
);

--TRIGGERS Y PROGRAMAS ALMACENADOS: PostgreSQL requiere que cada trigger tenga un programa almacenado

--verificar jerarquia de lugar_geografico
CREATE OR REPLACE FUNCTION verificar_jerarquia_lugar()
RETURNS TRIGGER AS
$$
DECLARE 
 tipo_padre VARCHAR(3);
BEGIN
	if NEW.tipo='P' THEN
	 	IF NEW.continente IS NULL THEN
		RAISE EXCEPTION 'ERROR: no hay continente referenciado';
		END IF;
	IF NEW.id_padre IS NOT NULL THEN
		RAISE EXCEPTION 'ERROR: no se puede asignar un id padre a un pais';
	END IF;
	ELSE
	BEGIN
	select COALESCE(tipo, 'XXX') into tipo_padre from lugar_geografico where id=COALESCE(NEW.id_padre, -1);
		IF NEW.continente IS NOT NULL THEN
		RAISE EXCEPTION 'ERROR: el continente no puede estar lleno si el tipo de lugar no es un pais';
		END IF;
		IF NEW.tipo ='CIU' AND tipo_padre <>'EST' THEN
		RAISE EXCEPTION 'ERROR: El lugar referenciado no es un estado';
		END IF;
		IF NEW.tipo ='EST' AND tipo_padre<>'P' THEN
		RAISE EXCEPTION 'ERROR: El lugar referenciado no es un pais';
		END IF;
		IF tipo_padre='XXX' THEN
		RAISE EXCEPTION 'ERROR: no existe el lugar referenciado';
		END IF;
	END;
	END IF;
	
	RETURN NEW;
END;
$$
LANGUAGE plpgsql;

create or replace trigger verificacion_lugar_geografico
before INSERT or UPDATE on lugar_geografico
for each row
EXECUTE FUNCTION verificar_jerarquia_lugar();

--verificar jerarquia de estructura fisica
CREATE OR REPLACE FUNCTION verificar_jerarquia_estructura_fisica()
RETURNS TRIGGER AS
$$
DECLARE 
 tipo_padre VARCHAR(8);
BEGIN
	if NEW.tipo='EDIFICIO' THEN
	 	IF NEW.direccion IS NULL THEN
		RAISE EXCEPTION 'ERROR: Cada edificio debe tener una direccion referenciada';
		END IF;
		IF NEW.id_padre_estructura IS NOT NULL OR NEW.id_padre_museo IS NOT NULL THEN
		RAISE EXCEPTION 'ERROR: un edificio no puede tener un id padre de museo o estructura';
		END IF;
		IF NEW.descripcion IS NOT NULL THEN
		RAISE EXCEPTION 'ERROR: un edificio no puede tener una descripcion';
		END IF;
	ELSE
	BEGIN
	select COALESCE(tipo, 'XXX') into tipo_padre from estructura_fisica where id=COALESCE(NEW.id_padre_estructura, -1);
		IF NEW.direccion IS NOT NULL THEN
		RAISE EXCEPTION 'ERROR: la direccion no puede estar llena si el tipo de estructura fisica no es un edificio';
		END IF;
		IF NEW.tipo ='AREA' AND tipo_padre <>'PISO' THEN
		RAISE EXCEPTION 'ERROR: La estructura referenciada no es un piso';
		END IF;
		IF NEW.tipo ='AREA' AND NEW.descripcion IS NULL THEN
		RAISE EXCEPTION 'ERROR: Cada estructura de tipo Area necesita una descripcion';
		END IF;
		IF NEW.descripcion IS NOT NULL AND NEW.tipo <> 'AREA' THEN
		RAISE EXCEPTION 'ERROR: La descripcion no puede estar llena si el tipo de estructura no es Area';
		END IF;
		IF NEW.tipo ='PISO' AND tipo_padre<>'EDIFICIO' THEN
		RAISE EXCEPTION 'ERROR:  La estructura referenciada no es un edificio';
		END IF;
		IF tipo_padre='XXX' THEN
		RAISE EXCEPTION 'ERROR: no existe la estructura referenciada';
		END IF;
	END;
	END IF;
	
	RETURN NEW;
END;
$$
LANGUAGE plpgsql;

create or replace trigger verificacion_estructura_fisica
before INSERT or UPDATE on estructura_fisica
for each row
EXECUTE FUNCTION verificar_jerarquia_estructura_fisica();

--verificar jerarquia en estructura organizacional
CREATE OR REPLACE FUNCTION verificar_jerarquia_estructura_organizacional()
RETURNS TRIGGER AS
$$
DECLARE 
 tipo_padre VARCHAR(15);
BEGIN
	if NEW.tipo='DIRECCION' THEN
	 	IF NEW.nivel <> 1 THEN
		RAISE EXCEPTION 'ERROR: La direccion general debe ser de nivel 1';
		END IF;
		IF NEW.id_padre_estructura IS NOT NULL OR NEW.id_padre_museo IS NOT NULL THEN
		RAISE EXCEPTION 'ERROR: La direccion general no puede tener un id padre de museo o estructura organizacional';
		END IF;
	ELSE
	BEGIN
	select COALESCE(tipo, 'XXX') into tipo_padre from estructura_org where id=COALESCE(NEW.id_padre_estructura, -1);
		IF NEW.tipo ='DEPARTAMENTO' AND tipo_padre <>'DIRECCION' THEN
		RAISE EXCEPTION 'ERROR: La estructura referenciada no es una DIRECCION';
		END IF;
		IF NEW.tipo ='DEPARTAMENTO' AND NEW.nivel <>2 THEN
		RAISE EXCEPTION 'ERROR: Los departamentos deben ser de nivel 2';
		END IF;
		IF NEW.tipo ='SECCION' AND tipo_padre <>'DEPARTAMENTO' THEN
		RAISE EXCEPTION 'ERROR: La estructura referenciada no es un DEPARTAMENTO';
		END IF;
		IF NEW.tipo ='SECCION' AND NEW.nivel <>3 THEN
		RAISE EXCEPTION 'ERROR: Las secciones deben ser de nivel 3';
		END IF;
		IF NEW.tipo ='SUBDEPARTAMENTO' AND tipo_padre <>'SECCION' THEN
		RAISE EXCEPTION 'ERROR: La estructura referenciada no es una SECCION';
		END IF;
		IF NEW.tipo ='SUBDEPARTAMENTO' AND NEW.nivel <>3  THEN
		RAISE EXCEPTION 'ERROR: Los subdepartamentos deben ser de nivel 3';
		END IF;
		IF NEW.tipo ='SUBSECCION' AND tipo_padre <>'SUBDEPARTAMENTO' THEN
		RAISE EXCEPTION 'ERROR: La estructura referenciada no es un SUBDEPARTAMENTO';
		END IF;
		IF NEW.tipo ='SUBSECCION' AND NEW.nivel <>3 THEN
		RAISE EXCEPTION 'ERROR: Las subsecciones deben ser de nivel 3';
		END IF;
		IF tipo_padre='XXX' THEN
		RAISE EXCEPTION 'ERROR: no existe la estructura referenciada';
		END IF;
	END;
	END IF;
	
	RETURN NEW;
END;
$$
LANGUAGE plpgsql;

create or replace trigger verificacion_estructura_organizacional
before INSERT or UPDATE on estructura_org
for each row
EXECUTE FUNCTION verificar_jerarquia_estructura_organizacional();

--funcion de calculo de ingresos por TICKETS ANUALES
CREATE OR REPLACE FUNCTION calcular_ingresos_tickets_anuales(idMuseo NUMERIC(1,0))
RETURNS TABLE(
	nombre_museo VARCHAR(50),
	ingresos_anuales NUMERIC(10,2)
) AS
$$
BEGIN
	RETURN QUERY SELECT m.nombre nombre_museo, COALESCE(SUM(t.monto_dolares),0) ingresos_anuales FROM museos m, tickets t WHERE t.id_museo=idMuseo AND m.id=t.id_museo AND t.fecha_hora_emision >= (CURRENT_DATE - INTERVAL '1 year') GROUP BY m.id, m.nombre;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION calcular_ingresos_tickets_semestrales(idMuseo NUMERIC(1,0))
RETURNS TABLE(
	nombre_museo VARCHAR(50),
	ingresos_semestrales NUMERIC(10,2)
) AS
$$
BEGIN
	RETURN QUERY SELECT m.nombre nombre_museo, COALESCE(SUM(t.monto_dolares),0) ingresos_semestrales FROM museos m, tickets t WHERE t.id_museo=idMuseo AND m.id=t.id_museo AND t.fecha_hora_emision >= (CURRENT_DATE - INTERVAL '6 months') GROUP BY m.id, m.nombre;
END;
$$
LANGUAGE plpgsql;

--funcion de calculo de ingresos por TICKETS TOTALES
CREATE OR REPLACE FUNCTION calcular_ingresos_tickets_totales(idMuseo NUMERIC(1,0))
RETURNS TABLE(
	nombre_museo VARCHAR(50),
	ingresos_tickets NUMERIC(10,2)
) AS
$$
BEGIN
	RETURN QUERY SELECT m.nombre nombre_museo, COALESCE(SUM(t.monto_dolares),0) ingresos_tickets FROM museos m, tickets t WHERE m.id=idMuseo AND m.id=t.id_museo  GROUP BY m.id, m.nombre;
END;
$$
LANGUAGE plpgsql;

--funcion de calculo de ingresos totales por EVENTOS 
CREATE OR REPLACE FUNCTION calcular_ingresos_eventos_totales(idMuseo NUMERIC(1,0))
RETURNS TABLE(
	nombre_museo VARCHAR(50),
	ingresos_eventos NUMERIC(10,2)
) AS
$$
BEGIN
	RETURN QUERY SELECT m.nombre nombre_museo, COALESCE(SUM(e.costo_dolares * e.cantidad_visitantes),0) ingresos_eventos FROM museos m, eventos e WHERE m.id=idMuseo AND e.cantidad_visitantes IS NOT NULL AND e.fecha_fin IS NOT NULL AND m.id=e.id_museo  GROUP BY m.id, m.nombre;
END;
$$
LANGUAGE plpgsql;

--funcion de calculo de ingresos por TOTALES en cualquier momento
CREATE OR REPLACE FUNCTION calcular_ingresos_totales_anuales(idMuseo NUMERIC(1,0), anio NUMERIC(4,0))
RETURNS TABLE(
	nombre_museo VARCHAR(50),
	ingresos_totales NUMERIC(10,2)
) AS
$$
DECLARE
ingreso_tickets NUMERIC(10,2);
ingreso_eventos NUMERIC(10,2);
BEGIN
	SELECT COALESCE(SUM(t.monto_dolares),0) INTO ingreso_tickets FROM museos m, tickets t WHERE t.id_museo=idMuseo AND m.id=t.id_museo AND EXTRACT (YEAR FROM t.fecha_hora_emision) = anio;
	SELECT COALESCE(SUM(costo_dolares * cantidad_visitantes),0) INTO ingreso_eventos FROM eventos WHERE id_museo=idMuseo AND cantidad_visitantes IS NOT NULL AND EXTRACT (YEAR FROM fecha_fin) = anio;
	RETURN QUERY SELECT m.nombre nombre_museo, (COALESCE(ingreso_tickets,0) + COALESCE(ingreso_eventos,0)) ingresos_totales FROM museos m WHERE m.id=idMuseo;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION calcular_ingresos_totales_semestrales(idMuseo NUMERIC(1,0), anio NUMERIC(4,0), semestre NUMERIC(1,0))
RETURNS TABLE(
	nombre_museo VARCHAR(50),
	ingresos_totales NUMERIC(10,2)
) AS
$$
DECLARE
ingreso_tickets NUMERIC(10,2);
ingreso_eventos NUMERIC(10,2);
BEGIN
	IF semestre!=1 AND semestre!=2 THEN
		RAISE EXCEPTION 'El semestre debe estar entre 1 y 2';
	END IF;
	IF semestre=1 THEN
		SELECT COALESCE(SUM(t.monto_dolares),0) INTO ingreso_tickets FROM museos m, tickets t WHERE t.id_museo=idMuseo AND m.id=t.id_museo AND EXTRACT(YEAR FROM t.fecha_hora_emision)=anio AND EXTRACT(MONTH FROM t.fecha_hora_emision)IN (1,2,3,4,5,6); 
		SELECT COALESCE(SUM(costo_dolares * cantidad_visitantes),0) INTO ingreso_eventos FROM eventos WHERE id_museo=idMuseo AND cantidad_visitantes IS NOT NULL AND EXTRACT(YEAR FROM fecha_fin)=anio AND EXTRACT(MONTH FROM fecha_fin)IN (1,2,3,4,5,6);
	END IF;
	IF semestre=2 THEN
		SELECT COALESCE(SUM(t.monto_dolares),0) INTO ingreso_tickets FROM museos m, tickets t WHERE t.id_museo=idMuseo AND m.id=t.id_museo AND EXTRACT(YEAR FROM t.fecha_hora_emision)=anio AND EXTRACT(MONTH FROM t.fecha_hora_emision)IN (7,8,9,10,11,12); 
		SELECT COALESCE(SUM(costo_dolares * cantidad_visitantes),0) INTO ingreso_eventos FROM eventos WHERE id_museo=idMuseo AND cantidad_visitantes IS NOT NULL AND EXTRACT(YEAR FROM fecha_fin)=anio AND EXTRACT(MONTH FROM fecha_fin)IN (7,8,9,10,11,12);
	END IF;
	RETURN QUERY SELECT m.nombre nombre_museo, (COALESCE(ingreso_tickets,0) + COALESCE(ingreso_eventos,0)) ingresos_totales FROM museos m WHERE m.id=idMuseo;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION validarFechaNuevaHistoricoObras()
RETURNS TRIGGER AS
$$
DECLARE 
fecha_llegada DATE;
fecha_salida DATE;
BEGIN
    select fecha_adquisicion,fecha_fin into fecha_llegada, fecha_salida from historico_obras_mov where id_obra = NEW.id_obra ORDER BY fecha_adquisicion ASC;
    IF TG_OP = 'INSERT' THEN
	      IF (NEW.fecha_adquisicion <= fecha_llegada) THEN --valida todas las fechas
		        RAISE EXCEPTION 'ERROR: la fecha llegada nueva que desea ingresar esta por detras de una de las fechas llegadas antiguas';
		  ELSE
		        select fecha_adquisicion, fecha_fin into fecha_llegada, fecha_salida from historico_obras_mov where id_obra = NEW.id_obra and fecha_fin IS NULL order by fecha_adquisicion desc limit 1; --busca el ultimo registro para saber si esta null fecha fin

				IF fecha_llegada IS NOT NULL AND fecha_salida IS NULL THEN --Si detecta que llegada es not null y salida null, el registro aun no ha sido cerrado
			        RAISE EXCEPTION 'ERROR: el registro antiguo más reciente aun no ha sido cerrado';
				END IF;

				select fecha_adquisicion, fecha_fin into fecha_llegada, fecha_salida from historico_obras_mov where id_obra = NEW.id_obra and fecha_fin IS NOT NULL order by fecha_adquisicion desc limit 1; --BUSCA EL REGISTRO mas reciente que esta cerrado 

				IF NEW.fecha_adquisicion <= fecha_salida THEN -- evalua si la fecha reciente es antes o igual que la fecha salida mas reciente
                    RAISE EXCEPTION 'ERROR: la fecha nueva de adquisicion es antes o igual que la antigua fecha de salida del registro mas reciente';
				END IF;

				IF NEW.fecha_adquisicion >= NEW.fecha_fin THEN 
                    RAISE EXCEPTION 'ERROR: la fecha inicio y fin no deben de coincidir o la fecha fin no debe de estar antes que la de inicio';
				END IF;

		  END IF;
		  
	END IF;
	IF TG_OP = 'UPDATE' THEN 
	      IF (NEW.fecha_fin <= fecha_llegada) THEN
              RAISE EXCEPTION 'ERROR: la fecha fin nueva que desea ingresar esta por detras de una de las fechas fin antiguas';
	      ELSE 
              select fecha_adquisicion, fecha_fin into fecha_llegada, fecha_salida from historico_obras_mov where id_obra = NEW.id_obra order by fecha_adquisicion desc limit 1; 

			  IF fecha_salida IS NOT NULL THEN 
				RAISE EXCEPTION 'ERROR: La fecha salida mas reciente esta cerrada, intente ingresar un nuevo registro';
			  END IF;

			  select fecha_adquisicion, fecha_fin into fecha_llegada, fecha_salida from historico_obras_mov where id_obra = NEW.id_obra and fecha_fin IS not NULL order by fecha_adquisicion asc;

			  IF NEW.fecha_fin <= fecha_salida THEN 
                RAISE EXCEPTION 'ERROR: la fecha fin nueva coincide o es antes con la fecha salida antigua mas reciente';
			  END IF;

			  IF NEW.fecha_fin <= NEW.fecha_adquisicion THEN 
                RAISE EXCEPTION 'ERROR: la fecha fin nueva no debe de coincidir o antes con la fecha adquisicion del mismo registro';
			  END IF;
		  END IF;
		  
	END IF;

   RETURN NEW;
   
END;
$$
LANGUAGE plpgsql;


CREATE OR REPLACE TRIGGER verificar_fechas_historico_obras
before INSERT OR UPDATE on historico_obras_mov
for each row 
execute function validarFechaNuevaHistoricoObras();

CREATE OR REPLACE FUNCTION validar_fechas_mantenimiento()
RETURNS TRIGGER AS
$$
BEGIN
	IF NEW.fecha_fin IS NOT NULL AND (NEW.fecha_fin < NEW.fecha_inicio) THEN
		RAISE EXCEPTION 'ERROR: la fecha de fin no puede ser menor que la fecha de inicio';
	END IF;
	return new;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER verificar_historico_mantenimiento
BEFORE INSERT OR UPDATE ON act_mantenimiento
FOR EACH ROW
EXECUTE FUNCTION validar_fechas_mantenimiento();

CREATE OR REPLACE FUNCTION validar_fecha_historico_empleados()
RETURNS TRIGGER AS 
$$
DECLARE
   fecha_inicio_viejo DATE;
   fecha_fin_viejo DATE;
BEGIN
    select fecha_inicio, fecha_fin into fecha_inicio_viejo, fecha_fin_viejo from  historico_empleado where id_empleado = NEW.id_empleado order by fecha_inicio asc; 
	   IF TG_OP = 'INSERT' THEN
	       IF NEW.fecha_inicio < fecha_fin_viejo THEN 
		       RAISE EXCEPTION 'ERROR: la nueva fecha de inicio es antes o igual que una de las fechas de inicio antiguas';
		   ELSE
		       select fecha_inicio, fecha_fin into fecha_inicio_viejo, fecha_fin_viejo from historico_empleado where id_empleado = NEW.id_empleado order by fecha_inicio desc limit 1; 
			   IF fecha_inicio_viejo IS NOT NULL AND fecha_fin_viejo IS NULL THEN 
			       RAISE EXCEPTION 'ERROR: la fecha fin del historico anterior reciente no esta lleno, se debe de llenar para registrar un nuevo cargo';
			   END IF;

		   END IF;
		   
	   END IF;

	   IF TG_OP = 'UPDATE' THEN
	       IF NEW.fecha_fin <= fecha_inicio_viejo THEN 
		       RAISE EXCEPTION 'la fecha fin no debe de ser antes o igual a la fecha inicio de anteriores registros';
		   ELSE
               select fecha_inicio, fecha_fin into fecha_inicio_viejo, fecha_fin_viejo from historico_empleado where id_empleado = NEW.id_empleado order by fecha_inicio desc limit 1;
		       IF fecha_inicio_viejo IS NOT NULL AND fecha_fin_viejo IS NOT NULL THEN 
                  RAISE EXCEPTION 'Un registro anterior reciente tiene la fecha fin llena, intente registrar un nuevo registro';
			   END IF;

               select fecha_inicio, fecha_fin into fecha_inicio_viejo, fecha_fin_viejo from historico_empleado where id_empleado = NEW.id_empleado and fecha_fin IS NOT NULL order by fecha_inicio asc;
			   IF NEW.fecha_fin <= fecha_fin_viejo THEN
                  RAISE EXCEPTION 'la fecha fin nueva no debe de coincidir o estar antes de fechas fin anteriores recientes';
 			   END IF;

			   IF NEW.fecha_fin <= NEW.fecha_inicio THEN 
		          RAISE EXCEPTION 'ERROR: la fecha de fin no puede coincidir con la fecha de inicio o antes';
		       END IF;
			   
		   END IF;
	
	   END IF;

	RETURN NEW;
END;
$$
LANGUAGE plpgsql;


CREATE TRIGGER validar_fecha_empleados
BEFORE INSERT OR UPDATE ON historico_empleado
FOR EACH ROW
execute function validar_fecha_historico_empleados();

CREATE OR REPLACE FUNCTION calculo_de_tiempo_de_trabajo(idEmp NUMERIC(4,0))
RETURNS VARCHAR(70) AS
$$
DECLARE
   tiempoDeTrabajo INTERVAL;
   fechaFinalTrabajo DATE;
   tiempoTraducido VARCHAR(70);
   nombreDelEmpleado VARCHAR(20);
   apellidoDelEmpleado VARCHAR(20); 
BEGIN
    select AGE(NOW(),h.fecha_inicio),h.fecha_fin, e.primer_nombre, e.primer_apellido
	into tiempoDeTrabajo, fechaFinalTrabajo, nombreDelEmpleado, apellidoDelEmpleado
	from historico_empleado h, empleado_profesional e
	where h.id_empleado = idEmp and e.id = h.id_empleado
	order by fecha_inicio desc
	LIMIT 1;
	
	IF fechaFinalTrabajo IS NOT NULL THEN
	   RAISE EXCEPTION 'ERROR: el empleado probablemente fue despedido';
	END IF;

	tiempoTraducido := 'El empleado ' || nombreDelEmpleado  || ' ' || apellidoDelEmpleado || ' trabajó ' || EXTRACT(YEAR FROM tiempoDeTrabajo) || ' años, ' || EXTRACT(MONTH FROM tiempoDeTrabajo) || ' meses, ' || EXTRACT(DAY FROM tiempoDeTrabajo) || ' dias';
	
	RETURN tiempoTraducido;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION calcular_edad_de_empleado(idEmp NUMERIC(4,0))
RETURNS VARCHAR(60) AS
$$
DECLARE 
   edadCalculada VARCHAR(60);
   edadDeEmpleado VARCHAR(10);
   nombreEmpleado VARCHAR(10);
   apellidoEmpleado VARCHAR(10);
BEGIN
   select EXTRACT(YEAR FROM AGE(NOW(),nacimiento)), primer_nombre, primer_apellido into edadDeEmpleado, nombreEmpleado, apellidoEmpleado from EMPLEADO_PROFESIONAL where id = idEmp limit 1;
   edadCalculada := 'El empleado ' || nombreEmpleado || ' ' || apellidoEmpleado || ' tiene ' ||  edadDeEmpleado || ' años';
   return edadCalculada;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION validar_cierre()
RETURNS TRIGGER AS
$$
DECLARE 
fecha_final_mayor DATE;
BEGIN
	IF NEW.fecha_fin IS NOT NULL AND NEW.fecha_fin <= NEW.fecha_inicio THEN
    	RAISE EXCEPTION 'ERROR: la fecha de fin no puede ser menor o igual que la fecha de inicio';
	END IF;
	IF EXISTS ( SELECT * FROM historico_cierre WHERE id_museo = NEW.id_museo AND id_estructura_fisica = NEW.id_estructura_fisica AND id_sala = NEW.id_sala AND fecha_fin IS NULL
    ) THEN
        RAISE EXCEPTION 'ERROR: Ya existe un cierre sin fecha de fin para esta sala';
    END IF;
	SELECT max(fecha_fin) INTO fecha_final_mayor FROM historico_cierre WHERE id_museo = NEW.id_museo AND id_estructura_fisica = NEW.id_estructura_fisica AND id_sala = NEW.id_sala;
	IF fecha_final_mayor IS NOT NULL AND NEW.fecha_inicio <= fecha_final_mayor THEN
		RAISE EXCEPTION 'ERROR: La fecha de inicio debe ser posterior a la ultima fecha de fin registrada para esta sala';
	END IF;
	
	RETURN NEW;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER fechas_historico_cierre
BEFORE INSERT OR UPDATE ON historico_cierre
FOR EACH ROW
EXECUTE FUNCTION validar_cierre();

CREATE OR REPLACE FUNCTION validar_fechas_eventos()
RETURNS TRIGGER AS
$$
BEGIN
	IF new.fecha_inicio>new.fecha_fin THEN
	RAISE EXCEPTION 'ERROR: la fecha de inicio de un evento debe ser antes que la fecha de fin del mismo';
	END IF;
	
	RETURN NEW;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER verificar_evento
BEFORE INSERT OR UPDATE ON EVENTOS
for each row
EXECUTE FUNCTION validar_fechas_eventos();


CREATE OR REPLACE FUNCTION verificar_fechas_tipo_tickets()
RETURNS TRIGGER AS
$$
DECLARE
    fecha_vigente DATE;
    fecha_antiguo_ticket DATE;
BEGIN
    IF NEW.fecha_fin IS NOT NULL AND NEW.fecha_inicio >= NEW.fecha_fin THEN
        RAISE EXCEPTION 'La fecha de inicio debe ser menor a la fecha final';
    END IF;

    IF TG_OP = 'INSERT' THEN
        SELECT fecha_inicio INTO fecha_vigente FROM tipo_tickets WHERE id_museo = NEW.id_museo AND tipo = NEW.tipo AND fecha_fin IS NULL;
        IF fecha_vigente IS NOT NULL THEN
            RAISE EXCEPTION 'Ya hay un ticket de este tipo vigente, asignele una fecha final y vuelva a intentar';
        END IF;

        SELECT fecha_inicio INTO fecha_antiguo_ticket FROM tipo_tickets WHERE id_museo = NEW.id_museo AND tipo = NEW.tipo AND NEW.fecha_inicio <= fecha_fin;
        IF fecha_antiguo_ticket IS NOT NULL THEN
            RAISE EXCEPTION 'La fecha de inicio debe ser posterior a la fecha final de los anteriores registros de ese tipo de ticket';
        END IF;
    END IF;

    RETURN NEW;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER validar_fechas_tipo_tickets
BEFORE INSERT OR UPDATE ON tipo_tickets
for each row
EXECUTE FUNCTION verificar_fechas_tipo_tickets();


CREATE OR REPLACE FUNCTION validar_artista()
RETURNS TRIGGER AS
$$
BEGIN
	IF new.p_nombre IS NULL AND new.s_nombre IS NULL AND new.p_apellido IS NULL AND new.s_apellido IS NULL AND new.apodo IS NULL AND new.nacimiento IS NULL AND new.deceso IS NULL AND new.id_lugar IS NULL THEN
		RAISE EXCEPTION 'ERROR: al menos un campo debe estar lleno';
	END IF;
	IF new.p_nombre IS NULL AND new.s_nombre IS NULL AND new.p_apellido IS NULL AND new.s_apellido IS NULL AND new.apodo IS NULL AND new.nacimiento IS NULL AND new.deceso IS NULL AND new.id_lugar IS NOT NULL THEN
		RAISE EXCEPTION 'ERROR: al menos un campo ademas del lugar debe estar lleno';
	END IF;
	IF new.p_nombre IS NULL AND new.s_nombre IS NULL AND new.p_apellido IS NULL AND new.s_apellido IS NULL AND new.apodo IS NULL THEN
		RAISE EXCEPTION 'ERROR: Debe conocerse algun nombre, apellido o apodo del artista para registrarlo';
	END IF;
	IF new.p_nombre IS NULL AND new.s_nombre IS NOT NULL THEN
		RAISE EXCEPTION 'ERROR: Si se conoce el segundo nombre del artista, debe conocerse el primero para registrarlo';
	END IF;
	IF new.p_apellido IS NULL AND new.s_apellido IS NOT NULL THEN
		RAISE EXCEPTION 'ERROR: Si se conoce el segundo apellido del artista, debe conocerse el primero para registrarlo';
	END IF;

	RETURN NEW;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER control_artista
BEFORE INSERT ON artistas
FOR EACH ROW
EXECUTE FUNCTION validar_artista();



CREATE OR REPLACE FUNCTION BUSCAR_OBRAS_POR_MUSEO(idMuseo NUMERIC(1,0))
RETURNS TABLE(
	Museo varchar,
    Obra varchar,
    tipo varchar,
    tipo_llegada varchar,
    fecha_adquisicion DATE
) AS
$$
BEGIN
	RETURN QUERY Select mus.nombre Museo, o.nombre Obra, o.tipo,hist.tipo_llegada, hist.fecha_adquisicion from obras o, historico_obras_mov hist, museos mus  where hist.id_museo1=idMuseo and mus.id=idMuseo and o.id=hist.id_obra and mus.id=hist.id_museo1;
END
$$
LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION BUSCAR_OBRAS_POR_ARTISTA(idArtista numeric(4,0))
RETURNS TABLE(
	Obra varchar,
    Artista text,
    fecha_elaboracion TEXT,
    tipo varchar
) AS
$$
BEGIN
	RETURN QUERY Select o.nombre Obra, COALESCE(a.p_nombre,'')||' ' || COALESCE(a.s_nombre,'') ||' ' ||  COALESCE(a.p_apellido,'')||' ' || COALESCE(a.s_apellido,'') Artista, TO_CHAR(o.fecha_elaboracion, 'YYYY'), o.tipo from obras o, artistas a, art_ob ao  where ao.id_artista=idArtista and a.id=ao.id_artista and o.id=ao.id_obra;
END
$$
LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION BUSCAR_OBRAS_POR_EMPLEADO(idEmpleado NUMERIC(4,0))
RETURNS TABLE(
	Museo varchar,
	Empleado text,
    doc_identidad  varchar,
    nombre varchar,
    tipo varchar,
	cargo varchar) AS
$$
BEGIN
	RETURN QUERY Select mus.nombre Museo, COALESCE(emp.primer_nombre,'')||' ' || COALESCE(emp.segundo_nombre,'') ||' ' ||  COALESCE(emp.primer_apellido,'')||' ' || COALESCE(emp.segundo_apellido,'') Empleado, emp.doc_identidad , o.nombre, o.tipo, hist_emp.cargo 
	from obras o, empleado_profesional emp , historico_empleado hist_emp, historico_obras_mov hist_ob, museos mus 
	where  emp.id=idEmpleado and emp.id=hist_emp.id_empleado and o.id=hist_ob.id_obra and emp.id=hist_ob.id_emp_pro and mus.id=hist_ob.id_museo1;
END
$$
LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION BUSCAR_OBRAS_POR_COLECCION(idColeccion NUMERIC(3,0), idMuseo NUMERIC(1,0), id_estruct_org NUMERIC(3,0))
RETURNS TABLE(
	Coleccion varchar,
	Obra varchar,
	Tipo varchar,
	descripcion varchar,
	museo varchar,
	fecha_adquisicion DATE
) AS
$$
BEGIN
	RETURN QUERY Select mus.nombre Museo, col.nombre Coleccion, o.nombre Obra, o.tipo Tipo, o.descrip_mov_art_est descripcion, h.fecha_adquisicion
	from museos mus, colecciones col, obras o, historico_obras_mov h
	where col.id=idColeccion and col.id_museo=idMuseo and col.id_estructura_org=id_estruct_org and mus.id=idMuseo and h.id_museo1=idMuseo and h.id_estructura_org=id_estruct_org and h.id_coleccion=idColeccion and o.id=h.id_obra;
END
$$
LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION buscar_por_zona (idMuseo NUMERIC(4,0),idZona NUMERIC(4,0))
RETURNS TABLE (
    museo varchar,
	zona varchar,
	obra varchar,
	tipo varchar,
	fecha_adquirido text
) AS
$$
BEGIN
    RETURN QUERY select m.nombre, e.nombre, o.nombre, o.tipo, TO_CHAR(h.fecha_adquisicion,'DD-MM-YYYY')
	from museos m, estructura_fisica e, obras o, historico_obras_mov h
	where m.id = idMuseo and m.id = h.id_museo1 and e.id = idZona and e.tipo <> 'EDIFICIO' and e.id = h.id_estructura_fis and h.id_obra = o.id and h.fecha_fin IS NULL;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION verificar_tickets()
RETURNS TRIGGER AS
$$
DECLARE
tipo_nuevo VARCHAR;
precio_nuevo VARCHAR;
fecha_vigente DATE;
hora_emision time;
hora_apertura_dia time;
hora_cierre_dia time;
fecha_emision DATE;
BEGIN
	select tipo into tipo_nuevo from tipo_tickets where id_museo=new.id_museo AND tipo=new.tipo AND (fecha_fin IS NULL OR fecha_fin>CURRENT_DATE);
	if tipo_nuevo IS NULL THEN
		RAISE EXCEPTION 'ERROR: el ticket debe pertenecer a algun tipo de ticket registrado y vigente';
	END IF;
	select precio_dolares into precio_nuevo from tipo_tickets where id_museo=new.id_museo AND tipo=new.tipo AND (fecha_fin IS NULL OR fecha_fin>CURRENT_DATE) AND precio_dolares=new.monto_dolares;
	IF precio_nuevo IS NULL THEN
		RAISE EXCEPTION 'ERROR: el precio del ticket debe pertenecer a algun tipo de ticket ya registrado';
	END IF;
	select fecha_inicio into fecha_vigente from tipo_tickets where id_museo=new.id_museo AND tipo=new.tipo AND (fecha_fin IS NULL OR fecha_fin>CURRENT_DATE);
	IF NEW.fecha_hora_emision < fecha_vigente THEN
		RAISE EXCEPTION 'ERROR: la fecha de emision del ticket no puede ser menor a la fecha de vigencia del tipo de ticket actual';
	end if;
	fecha_emision := DATE(NEW.fecha_hora_emision);
	hora_emision := CAST(NEW.fecha_hora_emision AS TIME);
	SELECT hora_apertura, hora_cierre
    INTO hora_apertura_dia, hora_cierre_dia
    FROM dia_horario
    WHERE id_museo = NEW.id_museo AND TO_CHAR(dia,'DY') = TO_CHAR(fecha_emision,'DY');

	IF hora_emision> hora_cierre_dia OR hora_emision<hora_apertura_dia THEN
		RAISE EXCEPTION 'ERROR: el museo no se encuentra abierto a la hora asignada';
	END IF;

	IF hora_apertura_dia IS NULL AND hora_cierre_dia IS NULL THEN
		RAISE EXCEPTION 'ERROR: el museo no se encuentra abierto el dia de impresion asignada';
	END IF;
	RETURN NEW;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER control_tickets
BEFORE INSERT ON tickets
for each row
EXECUTE FUNCTION verificar_tickets();

CREATE OR REPLACE FUNCTION calcular_volumen_visitas(idMuseo NUMERIC(1,0))
RETURNS NUMERIC(8) AS
$$
DECLARE
	volumen NUMERIC(8);
	volumen_eventos NUMERIC(5);
BEGIN
	SELECT COUNT(*) INTO volumen
	FROM tickets 
	WHERE id_museo = idMuseo AND fecha_hora_emision >= (CURRENT_DATE - INTERVAL '1 year');
	SELECT  COALESCE(SUM(cantidad_visitantes),0) INTO volumen_eventos
	FROM eventos 
	WHERE id_museo = idMuseo AND fecha_inicio >= (CURRENT_DATE - INTERVAL '1 year');
	volumen := volumen + volumen_eventos;
	RETURN volumen;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION calcular_promedio_empleados(idMuseo NUMERIC(1))
RETURNS NUMERIC(1) AS
$$
DECLARE
	promedio numeric(5,2);
BEGIN
	SELECT AVG(EXTRACT(YEAR FROM AGE(CURRENT_DATE,fecha_inicio))) INTO promedio
	FROM historico_empleado
	WHERE id_museo = idMuseo AND fecha_fin IS NULL;
	IF promedio >= 10 THEN
		RETURN 1;
	END IF;
	IF promedio < 10 AND promedio >= 5 THEN
		RETURN 2;
	END IF;
	IF promedio < 5 THEN
		RETURN 3;
	END IF;
	RETURN 0;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION calcular_ranking_mundial()
RETURNS TABLE(
	museo varchar,
	promedio_empleados numeric(1),
	volumen_visitas numeric(8)
) AS
$$
BEGIN
	RETURN QUERY
	SELECT m.nombre, calcular_promedio_empleados(m.id) AS promedio_empleados, calcular_volumen_visitas(m.id) AS volumen_visitas
	FROM museos m
	GROUP BY m.id
	ORDER BY promedio_empleados ASC, volumen_visitas DESC;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION calcular_ranking_nacional(idPais numeric(4,0))
RETURNS TABLE(
	museo varchar,
	promedio_empleados numeric(1),
	volumen_visitas numeric(8)
) AS
$$
BEGIN
	IF NOT EXISTS (SELECT 1 FROM lugar_geografico WHERE id = idPais AND tipo = 'P') THEN
    	RAISE EXCEPTION 'ERROR: El idPais debe ser un país válido';
	END IF;
	RETURN QUERY
	SELECT m.nombre, calcular_promedio_empleados(m.id) AS promedio_empleados, calcular_volumen_visitas(m.id) AS volumen_visitas
	FROM museos m
	WHERE m.id_lugar IN (SELECT id FROM lugar_geografico WHERE id_padre IN (SELECT id FROM lugar_geografico WHERE id_padre = idPais))
	GROUP BY m.id
	ORDER BY promedio_empleados ASC, volumen_visitas DESC;
END;
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION VALIDAR_SALA_EXPOSICION()
RETURNS TRIGGER AS
$$
DECLARE
tipo_sala VARCHAR(8);
BEGIN
	select tipo into tipo_sala from estructura_fisica where id=new.id_estructura_fisica;
	IF TIPO_SALA <> 'AREA' THEN
		RAISE EXCEPTION 'ERROR: la estructura fisica referenciada debe ser un area';
	END IF;
	return NEW;
END;
$$
LANGUAGE PLPGSQL;

CREATE OR REPLACE TRIGGER VERIFICAR_SALA_EXPOSICION
BEFORE INSERT OR UPDATE ON sala_exp
for each row
EXECUTE FUNCTION VALIDAR_SALA_EXPOSICION();

--Trigger para ajustar el orden de recorrido de las salas de las colecciones

CREATE OR REPLACE FUNCTION ajustar_orden_col_sal()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE COL_SAL
    SET orden = orden - 1
    WHERE   id_museo1 = OLD.id_museo1 AND id_estructura_org = OLD.id_estructura_org 
	AND id_coleccion = OLD.id_coleccion AND orden IS NOT NULL 
	AND orden > OLD.orden;
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER ajustar_orden_col_sal_al_eliminar
AFTER DELETE ON COL_SAL
FOR EACH ROW
EXECUTE FUNCTION ajustar_orden_col_sal();

--Trigger para ajustar el orden de recorrido de colecciones

CREATE OR REPLACE FUNCTION ajustar_orden_coleccion_al_eliminar()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE colecciones
    SET orden_recorrido = orden_recorrido - 1
    WHERE id_museo = OLD.id_museo  AND orden_recorrido IS NOT NULL 
	AND orden_recorrido > OLD.orden_recorrido;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER ajustar_orden_coleccion_al_eliminar
AFTER DELETE ON colecciones
FOR EACH ROW
EXECUTE FUNCTION ajustar_orden_coleccion_al_eliminar();

CREATE OR REPLACE VIEW vista_obras_formulario_artista AS
SELECT o.id AS id_obra, o.nombre AS obra, o.tipo, 
    o.descrip_mov_art_est AS descripcion,
    m.nombre AS museo, ao.id_artista
FROM obras o, art_ob ao, historico_obras_mov h, museos m
WHERE ao.id_obra = o.id AND o.id = h.id_obra AND h.id_museo1 = m.id;

CREATE OR REPLACE FUNCTION planificar_eventos_exposiciones(idMuseo NUMERIC(4,0),fecha_inicio_evento DATE, fecha_fin_evento DATE, nombre_evento_exp VARCHAR(20), tipo VARCHAR(10), descripcion VARCHAR(100), costo_dolares NUMERIC(4,2),institucion_educacional VARCHAR(30))
RETURNS TEXT AS 
$$
DECLARE 
   nombre_museo VARCHAR(50);
BEGIN
   IF fecha_inicio_evento < CURRENT_DATE THEN 
       RAISE EXCEPTION 'ERROR: no puedes crear eventos en una fecha anterior a la actual, solo puedes crear un evento desde la fecha actual hacia delante';
   ELSIF fecha_inicio_evento >= CURRENT_DATE THEN 
       IF costo_dolares IS NULL AND institucion_educacional IS NULL THEN
          INSERT INTO eventos(id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes, institucion_educacional) VALUES (idMuseo, fecha_inicio_evento, fecha_fin_evento, UPPER(nombre_evento_exp), UPPER(tipo), UPPER(descripcion), NULL, NULL, NULL);
	      select nombre into nombre_museo from museos where id = idMuseo;
		  IF UPPER(tipo) = 'EVENTO' THEN 
              RETURN 'Evento ' || nombre_evento_exp ||  ' con entrada gratuita ha sido planificado con exito y empieza en ' || TO_CHAR(fecha_inicio_evento,'DD-MM-YYYY') || ' y termina en ' || TO_CHAR(fecha_fin_evento,'DD-MM-YYYY') || ' para el museo ' || nombre_museo;
		  ELSIF UPPER(tipo) = 'EXPOSICION'THEN
              RETURN 'Exposición ' || nombre_evento_exp ||  ' con entrada gratuita ha sido planificado con exito y empieza en ' || TO_CHAR(fecha_inicio_evento,'DD-MM-YYYY') || ' y termina en ' || TO_CHAR(fecha_fin_evento,'DD-MM-YYYY') || ' para el museo ' || nombre_museo;
		  END IF;
	   END IF;

	   IF costo_dolares IS NULL AND institucion_educacional IS NOT NULL THEN
          INSERT INTO eventos(id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes, institucion_educacional) VALUES (idMuseo, fecha_inicio_evento, fecha_fin_evento, UPPER(nombre_evento_exp), UPPER(tipo), UPPER(descripcion), NULL, NULL, UPPER(institucion_educacional));
	      select nombre into nombre_museo from museos where id = idMuseo;
		  IF UPPER(tipo) = 'EVENTO' THEN 
              RETURN 'Evento ' || nombre_evento_exp ||  ' con entrada gratuita con la institución ' || institucion_educacional  || ' ha sido planificado con exito y empieza en ' || TO_CHAR(fecha_inicio_evento,'DD-MM-YYYY') || ' y termina en ' || TO_CHAR(fecha_fin_evento,'DD-MM-YYYY') || ' para el museo ' || nombre_museo;
		  ELSIF UPPER(tipo) = 'EXPOSICION'THEN
              RETURN 'Exposición ' || nombre_evento_exp ||  ' con entrada gratuita con la institución' || institucion_educacional  || ' ha sido planificado con exito y empieza en ' || TO_CHAR(fecha_inicio_evento,'DD-MM-YYYY') || ' y termina en ' || TO_CHAR(fecha_fin_evento,'DD-MM-YYYY') || ' para el museo ' || nombre_museo;
		  END IF;
	   END IF;

	   IF costo_dolares IS NOT NULL AND institucion_educacional IS NULL THEN
          INSERT INTO eventos(id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes, institucion_educacional) VALUES (idMuseo, fecha_inicio_evento, fecha_fin_evento, UPPER(nombre_evento_exp), UPPER(tipo), UPPER(descripcion), costo_dolares, NULL, NULL);
	      select nombre into nombre_museo from museos where id = idMuseo;
		  IF UPPER(tipo) = 'EVENTO' THEN 
              RETURN 'Evento ' || nombre_evento_exp ||  ' con entrada de pago con un precio de ' || costo_dolares || ' ha sido planificado con exito y empieza en ' || TO_CHAR(fecha_inicio_evento,'DD-MM-YYYY') || ' y termina en ' || TO_CHAR(fecha_fin_evento,'DD-MM-YYYY') || ' para el museo ' || nombre_museo;
		  ELSIF UPPER(tipo) = 'EXPOSICION'THEN
              RETURN 'Exposición ' || nombre_evento_exp ||  ' con entrada de pago con un precio de ' || costo_dolares || ' ha sido planificado con exito y empieza en ' || TO_CHAR(fecha_inicio_evento,'DD-MM-YYYY') || ' y termina en ' || TO_CHAR(fecha_fin_evento,'DD-MM-YYYY') || ' para el museo ' || nombre_museo;
		  END IF;
	   END IF;

	   IF costo_dolares IS NOT NULL AND institucion_educacional IS NOT NULL THEN
	      INSERT INTO eventos(id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes, institucion_educacional) VALUES (idMuseo, fecha_inicio_evento, fecha_fin_evento, UPPER(nombre_evento_exp), UPPER(tipo), UPPER(descripcion), costo_dolares, NULL, UPPER(institucion_educacional));
	      select nombre into nombre_museo from museos where id = idMuseo;
		  IF UPPER(tipo) = 'EVENTO' THEN 
              RETURN 'Evento ' || nombre_evento_exp ||  ' con entrada de pago con un precio de ' || costo_dolares || ' con la institucion ' || institucion_educacional || ' ha sido planificado con exito y empieza en ' || TO_CHAR(fecha_inicio_evento,'DD-MM-YYYY') || ' y termina en ' || TO_CHAR(fecha_fin_evento,'DD-MM-YYYY') || ' para el museo ' || nombre_museo;
		  ELSIF UPPER(tipo) = 'EXPOSICION'THEN
              RETURN 'Exposición ' || nombre_evento_exp ||  ' con entrada de pago con un precio de ' || costo_dolares || ' con la institucion ' || institucion_educacional || ' ha sido planificado con exito y empieza en ' || TO_CHAR(fecha_inicio_evento,'DD-MM-YYYY') || ' y termina en ' || TO_CHAR(fecha_fin_evento,'DD-MM-YYYY') || ' para el museo ' || nombre_museo;
		  END IF;
	   END IF;
	   RETURN 'No se pudo planificar el evento';
   END IF;
END;
$$
LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION calcular_cantidad_ganada(idEvento NUMERIC(4,0))
RETURNS NUMERIC(4,2) AS
$$
DECLARE
   cantidad_total NUMERIC(8,2);
   cantidad_actual NUMERIC(4,2);
   cantidad_visitantes NUMERIC(4,0);
BEGIN
   select costo_dolares, COALESCE(eventos.cantidad_visitantes,1) into cantidad_actual, cantidad_visitantes from eventos where id = idEvento;  
   cantidad_total := cantidad_actual * cantidad_visitantes;
   return cantidad_total;
END;
$$
LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION evento_terminado(idEvento NUMERIC(4,0), cantidad_de_visitantes NUMERIC(4,0))
RETURNS TEXT AS 
$$
DECLARE
   nombre_evento VARCHAR(20);
   fecha_inicio_evento DATE;
   fecha_fin_evento DATE;
   tipo_evento VARCHAR(10);
   costo_dolares_eventos NUMERIC(4,2);
   valor_recaudado NUMERIC(8,2);
   id_museo_evento NUMERIC(4,0);
   nombre_museo VARCHAR(50);
   visitantes_llenos NUMERIC(4,0);
BEGIN
   select id_museo, nombre, TO_CHAR(fecha_inicio,'DD-MM-YYYY'), TO_CHAR(fecha_fin,'DD-MM-YYYY'), tipo, cantidad_visitantes into id_museo_evento, nombre_evento, fecha_inicio_evento, fecha_fin_evento, tipo_evento, visitantes_llenos from eventos where id = idEvento;
   IF  fecha_fin_evento > CURRENT_DATE THEN 
      RAISE EXCEPTION 'ERROR: el evento o la exposicion aun no ha finalizado';
   ELSIF fecha_fin_evento <= CURRENT_DATE THEN
      IF visitantes_llenos IS NOT NULL THEN
         RAISE EXCEPTION 'ERROR: el evento o exposicion ha sido cerrado';
	  END IF;
	  
	  UPDATE eventos SET cantidad_visitantes = cantidad_de_visitantes WHERE id = idEvento;
	  select costo_dolares into costo_dolares_eventos from eventos where id = idEvento;
	  select nombre into nombre_museo from museos where id = id_museo_evento;
	  IF costo_dolares_eventos IS NOT NULL THEN 
         select * into valor_recaudado from calcular_cantidad_ganada(idEvento);
		 IF tipo_evento = 'EXPOSICION' THEN
            RETURN 'LA exposicion ' || nombre_evento || ' posee ' || cantidad_de_visitantes || ' visitantes y ha recaudado ' || valor_recaudado || '$ y empezo en la fecha '|| fecha_inicio_evento || ' y terminado en la fecha ' || fecha_fin_evento || ' para el museo ' || nombre_museo;
		 END IF;

		 IF tipo_evento = 'EVENTO' THEN
            RETURN 'El evento ' || nombre_evento || ' posee ' || cantidad_de_visitantes || ' visitantes y ha recaudado ' || valor_recaudado || '$ y empezo en la fecha '|| fecha_inicio_evento || ' y terminado en la fecha ' || fecha_fin_evento || ' para el museo ' || nombre_museo;
		 END IF;
		 
	  ELSIF costo_dolares_eventos IS NULL THEN
	     IF tipo_evento = 'EXPOSICION' THEN
            RETURN 'LA exposicion ' || nombre_evento || ' posee ' || cantidad_de_visitantes || ' visitantes y empezo en la fecha '|| fecha_inicio_evento || ' y terminado en la fecha ' || fecha_fin_evento || ' para el museo ' || nombre_museo;
		 END IF;

		 IF tipo_evento = 'EVENTO' THEN
            RETURN 'El evento ' || nombre_evento || ' posee ' || cantidad_de_visitantes || ' visitantes y empezo en la fecha '|| fecha_inicio_evento || ' y terminado en la fecha ' || fecha_fin_evento || ' para el museo ' || nombre_museo;
		 END IF;   
	  END IF;
	  
   END IF;
END;
$$
LANGUAGE plpgsql;


CREATE OR REPLACE PROCEDURE actualizar_historico_empleado(idMuseo NUMERIC (1,0), idEstructura_org NUMERIC(4,0), idEmpleado NUMERIC(4,0), cargo_nuevo VARCHAR, fecha_partida DATE)
LANGUAGE PLPGSQL
AS
$$
DECLARE
museo_viejo NUMERIC(1,0);
cargo_viejo VARCHAR;
estructura_vieja NUMERIC(4,0);
BEGIN
	IF fecha_partida IS NULL OR idEmpleado IS NULL THEN
		RAISE EXCEPTION 'ERROR: idEmpleado y fecha_partida deben ser ingresados';
	END IF;
	IF cargo_nuevo IS NULL AND idEstructura_org IS NULL AND idMuseo IS NULL THEN
		RAISE EXCEPTION 'ERROR: debe cambiar el museo, la estructura organizacional o el cargo para abrir otro historico';
	END IF;
	select id_museo,id_estructura_org, cargo into museo_viejo,estructura_vieja,cargo_viejo from historico_empleado where id_empleado=idEmpleado AND fecha_fin IS NULL;
	if  estructura_vieja IS NOT NULL THEN
		UPDATE historico_empleado set fecha_fin=CURRENT_DATE WHERE id_empleado=idEmpleado AND fecha_fin IS NULL;
	END IF;
	IF idEstructura_org IS NULL THEN
		idEstructura_org:=estructura_vieja;
	END IF;
	IF cargo_nuevo IS NULL THEN
		cargo_nuevo:=cargo_viejo;
	END IF;
	IF idMuseo IS NULL THEN
		idMuseo:=museo_viejo;
	END IF;
	IF idEstructura_org IS NULL OR idMuseo  IS NULL THEN
		RAISE EXCEPTION 'ERROR: debe asignar un museo y una estructura organizacional para abrir otro historico';
	END IF;
	INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (idMuseo, idEstructura_org, idEmpleado, fecha_partida, cargo_nuevo, NULL);
END;
$$;

CREATE OR REPLACE PROCEDURE ASIGNAR_TURNO (idMuseo NUMERIC(4,0),id_empleado_mant_vig NUMERIC (4,0), id_estructura_fisica_nueva NUMERIC (5,0), turnoNuevo VARCHAR (10), mes_anio_nuevo DATE)
LANGUAGE PLPGSQL AS
$$
DECLARE 
tipo_estructura VARCHAR(8);
mes_anio_actual DATE;
BEGIN
	SELECT tipo INTO tipo_estructura FROM ESTRUCTURA_FISICA where id_museo=idMuseo AND id=id_estructura_fisica_nueva;
	IF tipo_estructura<>'AREA' THEN
		RAISE EXCEPTION 'La estructura provista debe ser un Area';
	END IF;
	SELECT mes_anio INTO mes_anio_actual FROM ASIGNACION_MENSUAL 
	WHERE id_museo=idMuseo AND id_estructura_fisica=id_estructura_fisica_nueva AND id_empleado=id_empleado_mant_vig AND turno=turnoNuevo AND EXTRACT (MONTH FROM mes_anio)=EXTRACT(MONTH FROM mes_anio_nuevo) AND EXTRACT (YEAR FROM mes_anio)=EXTRACT(YEAR FROM mes_anio_nuevo);
	IF mes_anio_actual IS NOT NULL THEN
		RAISE EXCEPTION 'Esta asignacion ya esta hecha para este mes, por favor realice otra asignacion o cambie la fecha';
	END IF;
	INSERT INTO ASIGNACION_MENSUAL(mes_anio,id_museo,id_empleado,id_estructura_fisica,turno) VALUES (mes_anio_nuevo,idMuseo,id_empleado_mant_vig,id_estructura_fisica_nueva,turnoNuevo);
END;
$$;

CREATE OR REPLACE PROCEDURE public.movimientosobra(IN tipooperacion character varying, IN idobra numeric, IN fechaadquisicionnueva date, IN tipollegar character varying, IN destacada character varying, IN idemppro numeric, IN idmuseo1 numeric, IN idestructuraorg numeric, IN idcoleccion numeric, IN idmuseo2 numeric, IN idestructurafisica numeric, IN idsalaexp numeric, IN fechafinnueva date, IN ordenrecorrido numeric, IN valormonetario numeric)
LANGUAGE plpgsql
AS 
$$
DECLARE 
   obra NUMERIC;
   fechasLlegadasViejas DATE;
   fechaFinVieja DATE;
   obraCatalogo NUMERIC;
BEGIN 
   select id into obra from obras where id = idObra;
   IF obra is null THEN
        RAISE EXCEPTION 'ERROR: la obra no esta registrada';
   END IF;
   IF UPPER(tipoOperacion) = 'INSERT' THEN
        select fecha_adquisicion,fecha_fin into fechasLlegadasViejas, fechaFinVieja from historico_obras_mov where id_obra = idObra order by fecha_fin desc limit 1;
        IF fechasLlegadasViejas IS NOT NULL AND fechaFinVieja IS NULL THEN 
            RAISE EXCEPTION 'ERROR: el historico actual de la obra aun no ha sido cerrado';
        END IF;
        
		select fecha_adquisicion into fechasLlegadasViejas from historico_obras_mov where id_obra = idObra order by fecha_adquisicion asc;
        IF (fechasLlegadasViejas IS NOT NULL AND fechaAdquisicionNueva <= fechasLlegadasViejas) THEN 
            RAISE EXCEPTION 'ERROR: la fecha adqusicion nueva del historico es previo a las fechas de antiguos historicos';
        END IF;

		select fecha_fin into fechaFinVieja from historico_obras_mov where id_obra = idObra;
		IF fechaFinVieja IS NOT NULL AND fechaAdquisicionNueva <= fechaFinVieja THEN 
            RAISE EXCEPTION 'ERROR: la fecha adqusicion nueva del historico es previo o coincide con la fecha fin del historico antiguo reciente';
		END IF;

		IF fechaFinNueva IS NOT NULL AND fechaAdquisicionNueva >= fechaFinNueva THEN
            RAISE EXCEPTION 'ERROR: la fecha adqusicion nueva del historico coincide o es mayor a la fecha fin nueva del historico';
		END IF;

		IF destacada = 'SI' AND ordenrecorrido IS NULL THEN
            RAISE EXCEPTION 'ERROR: si la obra es destacada, se le debe de asignar un orden de recorrido';
		END IF;

		INSERT INTO historico_obras_mov(id_obra,fecha_adquisicion, tipo_llegada,destacadas, id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin ,valor_monetario,orden_recorrido)VALUES(idObra,fechaAdquisicionNueva,tipoLlegar,destacada,idEmpPro,idmuseo1,idEstructuraOrg,idColeccion,idmuseo2,idEstructuraFisica,idSalaExp,fechaFinNueva,valorMonetario,ordenRecorrido);
   END IF;

   IF UPPER(tipoOperacion) = 'UPDATE' THEN
        select fecha_adquisicion,fecha_fin into fechasLlegadasViejas, fechaFinVieja from historico_obras_mov where id_obra = idObra order by fecha_fin desc limit 1;  
		IF fechasLlegadasViejas IS NOT NULL AND fechaFinVieja IS NOT NULL THEN
            RAISE EXCEPTION 'ERROR: el historico reciente esta cerrado, intente registrar un nuevo historico';
		END IF;
		
		select fecha_adquisicion into fechasLlegadasViejas from historico_obras_mov where id_obra = idObra order by fecha_adquisicion asc;
		IF fechaFinNueva <= fechasLlegadasViejas THEN
            RAISE EXCEPTION 'ERROR: la fecha fin nueva es anterior a las fechas llegadas anteriores o igual a la mas reciente';
		END IF;

		select fecha_fin into fechaFinVieja from historico_obras_mov where id_obra = idObra order by fecha_adquisicion asc;
		IF fechaFinNueva <= fechaFinVieja THEN 
            RAISE EXCEPTION 'ERROR: la fecha fin nueva coincide o es antes con la fecha salida antigua mas reciente';
		END IF; 

		select idcatmuseo into obraCatalogo from historico_obras_mov where id_obra = idObra limit 1;
		UPDATE historico_obras_mov set fecha_fin = fechaFinNueva where id_obra = idObra and idcatmuseo = obraCatalogo;
   END IF;
END;
$$;


CREATE OR REPLACE PROCEDURE generar_ticket(idMuseo NUMERIC(1,0), tipoTicket VARCHAR(20), cantidad NUMERIC(4,0))
LANGUAGE PLPGSQL
AS
$$
DECLARE
	costo NUMERIC(8,2);
	x NUMERIC (4,0) :=1;
BEGIN
	SELECT precio_dolares INTO costo FROM  tipo_tickets
	WHERE id_museo = idMuseo AND tipo = UPPER(tipoTicket) AND fecha_fin IS NULL;	
	IF NOT FOUND THEN
  		RAISE EXCEPTION 'No se encontró precio para el tipo de ticket % en el museo %', tipoTicket, idMuseo;
	END IF;
	LOOP
		INSERT INTO tickets (id_museo, tipo, monto_dolares, fecha_hora_emision) VALUES (idMuseo, UPPER(tipoTicket), costo, CURRENT_TIMESTAMP);
		x := x + 1;
		IF x > cantidad THEN
			EXIT;
		END IF;
	END LOOP;
END;
$$