--Tabla lugar_geografico
INSERT INTO lugar_geografico(nombre,tipo,continente)VALUES('Alemania','P','EU');
INSERT INTO lugar_geografico(nombre,tipo,continente,id_padre)VALUES('BUNDESLAND','EST','EU',1);
INSERT INTO lugar_geografico(nombre,tipo,continente,id_padre)VALUES('DUSSELDORF','CIU','EU',2);
INSERT INTO lugar_geografico(nombre,tipo,continente,id_padre)VALUES('FRANCFORT DEL MENO','CIU','EU',2);
--Tabla museos
INSERT INTO museos(nombre,tipo_institucion,fecha_fundacion,mision,id_lugar)VALUES('Museum kunstpalast','PUBLICA','1913','
Preservar, investigar y hacer accesible 
el arte europeo desde el siglo XIV 
hasta la actualidad, fomentando la 
educación y el diálogo intercultural.',3);
INSERT INTO museos(nombre,tipo_institucion,fecha_fundacion,mision,id_lugar)VALUES('Städel Museum','PUBLICA','1815','
Ser un espacio interdisciplinario que integra artes visuales, música y teatro, reflejando la diversidad cultural de Renania.',4);
--Tabla EMPLEADO_PROFESIONAL
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('C01X23456','Franz','Muller','Bergow','05-03-1990','+49 151 1234 5678');
--Tabla FORMACION_PROFESIONAL
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(1,'Artes','23-06-2008','Especializado en reconstruccion de pinturas');
--Tabla IDIOMAS 
INSERT INTO IDIOMAS(nombre)VALUES('Aleman');
--Tabla E_I
INSERT INTO E_I(id_empleado,id_idioma)VALUES(1,1);
--Tabla EMPLEADO_MANT_VIG
INSERT INTO EMPLEADO_MANT_VIG(doc_identidad,nombre,apellido,tipo)VALUES('T4XL9Z7P2','LUKAS','SCHMIDT','MANTENIMIENTO');
--Tabla dia_horario
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'TUESDAY','11:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'WEDNESDAY','11:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'THURSDAY','11:00:00','21:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'FRIDAY','11:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'SATURDAY','11:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'SUNDAY','11:00:00','18:00:00');

INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'TUESDAY','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'WEDNESDAY','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'THURSDAY','10:00:00','21:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'FRIDAY','10:00:00','21:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'SATURDAY','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'SUNDAY','10:00:00','18:00:00');

--Tabla estructura_fisica 
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,direccion) VALUES(3,'EDIFICIO KUNSTPALAST','EDIFICIO','Complejo arquitectónico Ehrenhof (2001)','Ehrenhof 4-5, 40479 Düsseldorf');
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'PLANTA BAJA','PISO','Colección permanente y recepción',3,1);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'PISO 1','PISO','Pintura alemana s. XIX y Escuela de Düsseldorf',3,1);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'PISO 2','PISO','Arte gráfico y gabinete de dibujos',3,1);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'SALA RUBENS','AREA','Obras flamencas y barrocas',3,2);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'GALERIA MODERNA','AREA','Expresionismo y vanguardias',3,3);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'ATRIO CENTRAL','AREA','Esculturas y eventos temporales',3,2);

INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,direccion) VALUES(4,'EDIFICIO PRINCIPAL','EDIFICIO','Sede histórica neorrenacentista (1878)','Schaumainkai 63, 60596 Frankfurt');
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'SOTANO','PISO','Exposiciones temporales y arte contemporáneo',4,8);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'PLANTA BAJA','PISO','Colección medieval, renacimiento y barroco',4,8);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'PISO 1','PISO','Arte moderno (s. XIX-XX)',4,8);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'SALA DURERO','AREA','Obras de Alberto Durero y maestros alemanes',4,11);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'GALERIA REMBRANDT','AREA','Pinturas del Siglo de Oro holandés',4,11);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'ALA IMPRESIONISTA','AREA','Monet, Van Gogh y postimpresionismo',4,12);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'SALA BACON','AREA','Arte contemporáneo (s. XX-XXI)',4,10);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'JARDIN ESCULTURAS','AREA','Exterior con esculturas modernas','Acceso por Holbeinsteg',4,8);

--tabla de obras
--KUNSTPALAST pinturas
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('El juicio de Paris','01-01-1639','PINTURA','MITOLOGIA','144x194','BARROCO','Barroco flamenco con composición dinámica','Óleo sobre lienzo');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Retrato de una dama','01-01-1780','PINTURA','RETRATO','75x60','ROCOCÓ','Elegancia rococó con detalles delicados','Óleo sobre lienzo');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Paisaje del Rin','01-01-1835','PINTURA','PAISAJE','90x120','ROMANTICO','Romanticismo alemán con luz atmosférica','Óleo sobre lienzo');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Naturaleza muerta','01-01-1655','PINTURA','BODEGON','60x80','BARROCO','Bodegón barroco con simbolismo','Óleo sobre lienzo');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Escena de taberna','01-01-1620','PINTURA','COSTUMBRI','70x90','BARROCO','Iluminación tenebrista','Óleo sobre lienzo');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Composición en azul','01-01-1923','PINTURA','ABSTRACTO','80x80','MODERNO','Abstracción geométrica','Óleo sobre lienzo');
--STADEL pinturas
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('El geógrafo','01-01-1669','PINTURA','RETRATO','51x45','BARROCO','Obra maestra del barroco holandés','Óleo sobre lienzo');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Retrato de Goethe','01-01-1787','PINTURA','RETRATO','80x65','NEOCLASICO','Retrato icónico del escritor','Óleo sobre lienzo');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Paisaje con arco iris','01-01-1830','PINTURA','PAISAJE','110x150','ROMANTICO','Romanticismo alemán con simbolismo','Óleo sobre lienzo');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Bodegón con limones','01-01-1640','PINTURA','BODEGON','50x60','BARROCO','Vanitas con detalles meticulosos','Óleo sobre lienzo');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Bailarinas','01-01-1880','PINTURA','FIGURA','60x45','IMPRESION','Estudio de movimiento impresionista','Pastel sobre papel');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('La anunciación','01-01-1450','PINTURA','RELIGION','80x60','GOTICO','Pintura devocional gótica','Óleo y temple sobre tabla');
--KUNSTPALAST escultura
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Diana cazadora','01-01-1760','ESCULTURA','MITOLOGIA','150x60x60','ROCOCÓ','Escultura rococó con movimiento elegante','Mármol de Carrara');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('El pensador','01-01-1910','ESCULTURA','FIGURA','70x50x50','EXPRESION','Versión expresionista del famoso tema','Bronce patinado');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Busto de Goethe','01-01-1825','ESCULTURA','RETRATO','60x40x40','NEOCLASICO','Retrato idealizado del poeta','Mármol');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Maternidad','01-01-1955','ESCULTURA','FIGURA','90x50x50','MODERNO','Figura simplificada con formas puras','Piedra caliza');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Torso masculino','01-01-1920','ESCULTURA','FIGURA','50x30x25','EXPRESION','Fragmentación expresionista del cuerpo','Bronce');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Ángel guardián','01-01-1890','ESCULTURA','RELIGION','180x80x80','REALISMO','Figura angelical con detalles realistas','Mármol blanco');
--stadel escultura
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Eva','01-01-1881','ESCULTURA','RELIGION','180x60x60','REALISMO','Figura bíblica con tratamiento moderno','Mármol');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Busto de Schiller','01-01-1805','ESCULTURA','RETRATO','60x50x50','NEOCLASICO','Retrato idealizado del poeta','Yeso original');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Torso femenino','01-01-1925','ESCULTURA','FIGURA','50x40x30','MODERNO','Fragmento corporal modernista','Bronce');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Máscara de dolor','01-01-1922','ESCULTURA','RETRATO','35x25x20','EXPRESION','Expresión intensa del sufrimiento','Madera tallada');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Retrato de Beethoven','01-01-1830','ESCULTURA','RETRATO','70x50x50','ROMANTICO','Retrato romántico del compositor','Mármol');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Cabeza arcaica','01-01-1930','ESCULTURA','RETRATO','40x30x30','MODERNO','Influencia de escultura primitiva','Piedra arenisca');

--PINTURAS MUSEO PICASSO
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES ('LAS TRES GRACIAS','01-01-1923','PINTURA','MITOLOGIA','CLASICISMO','CUBISMO CON INFLUENCIA CLASICA','OLEO Y CARBONCILLO EN LIENZO','200 X 150 CM');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES ('CHICA DE LA CALLE','01-01-1899','PINTURA','REALISMO','MODERNISMO','REALISMO SOCIAL CON INFLUENCIA MODERNISTA','OLEO EN LIENZO','46 X 55 CM');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES('MATERNIDAD','01-01-1923','PINTURA','MATERNIDAD','NEOCLASICISMO','NEOCLASICISMO CON INFLUENCIA SENTIMENTAL','CARBONCILLO EN LIENZO COLOREADA','130 X 97 CM');
