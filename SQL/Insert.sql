--lugares geograficos CORREN
INSERT INTO lugar_geografico (nombre, tipo,continente) VALUES ('ARGENTINA','P','AM');
INSERT INTO lugar_geografico(nombre,tipo,continente)VALUES('ALEMANIA','P','EU');
INSERT INTO lugar_geografico (nombre, tipo, continente) VALUES ('FRANCIA','P','EU');
INSERT INTO lugar_geografico(nombre,tipo, continente) VALUES ('ESPAÑA','P','EU');
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('CIUDAD AUTONOMA','EST',1);
INSERT INTO lugar_geografico(nombre,tipo,id_padre)VALUES('BUNDESLAND','EST',2);
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('BUENOS AIRES','CIU',5);
INSERT INTO lugar_geografico(nombre,tipo,id_padre)VALUES('DUSSELDORF','CIU',6);
INSERT INTO lugar_geografico(nombre,tipo,id_padre)VALUES('FRANCFORT DEL MENO','CIU',6);
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('ILE-DE-FRANCE','EST',3);
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('PARIS','CIU',10);
INSERT INTO lugar_geografico(nombre,tipo, id_padre) VALUES ('CATALUNA','EST',4);
INSERT INTO lugar_geografico(nombre, tipo, id_padre) VALUES ('BARCELONA','CIU',12);
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('CIUDAD AUTONOMA','EST',4);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('MALAGA','CIU',14);

--museos CORREN
INSERT INTO MUSEOS (nombre, tipo_institucion,fecha_fundacion, mision, id_lugar) VALUES ('MUSEO NACIONAL DE BELLAS ARTES','PUBLICA','16-07-1895','La misión principal del MNBA se centra en la conservación, exhibición, investigación y difusión del arte y conocimiento cultural.',5);
INSERT INTO MUSEOS (nombre, tipo_institucion,fecha_fundacion, mision, id_lugar) VALUES ('MUSEO DE ARTE MODERNO DE BUENOS AIRES','PUBLICA','11-04-1956','El MAMBA busca ser un centro de referencia para el arte de nuestro tiempo, impulsando la experimentación, el diálogo y el acceso a las prácticas artísticas más relevantes.',5);
INSERT INTO museos(nombre,tipo_institucion,fecha_fundacion,mision,id_lugar)VALUES('MUSEUM KUNSPALAST','PUBLICA','12-10-1913','Preservar, investigar y hacer accesible el arte europeo desde el siglo XIV hasta la actualidad, fomentando la educación y el diálogo intercultural.',8);
INSERT INTO museos(nombre,tipo_institucion,fecha_fundacion,mision,id_lugar)VALUES('STADEL MUSEUM','PUBLICA','15-03-1815','Ser un espacio interdisciplinario que integra artes visuales, música y teatro, reflejando la diversidad cultural de Renania.',9);
INSERT INTO museos (nombre, tipo_institucion, fecha_fundacion, mision, id_lugar) VALUES('MUSÉE NATIONAL DES ARTE ASIATIQUES - GUIMET','PUBLICA','01-01-1889','PROMOVER EL CONOCIMIENTO Y APRECIACION DE LAS CULTURAS ASIATICAS A TRAVÉS DE SUS EXPOSICIONES Y ACTIVIDADES EDUCATIVAS.',11);
INSERT INTO museos (nombre, tipo_institucion, fecha_fundacion, mision, id_lugar) VALUES(' MUSÉE CARNAVALET – HISTOIRE DE PARIS','PUBLICA','25-02-1880','PRESERVAR Y COMPARTIR LA HISTORIA DE PARIS DESDE LA PREHISTORIA HASTA LA ACTUALIDAD.',11);
INSERT INTO museos (nombre, tipo_institucion, fecha_fundacion, mision, id_lugar) VALUES ('MUSEO PICASSO MALAGA', 'PUBLICA','27-10-2003','EXHIBIR EL ARTE DE PICASSO CON SU CIUDAD',15);
INSERT INTO museos(nombre, tipo_institucion, fecha_fundacion, mision, id_lugar) VALUES ('MUSEO NACIONAL DART DE CATALUNYA', 'PUBLICA','11-11-1934', 'SER ESPACIO DE CONOCIMIENTO, DEBATE, VINCULO SOCIAL Y PARTICIPACION PARA EL SERVICIO PUBLICO',13);

--empleados profesionales 
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('C01X23456','Franz','Muller','Bergow','05-03-1990','+4915112345678');
--formacion_profesional
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(1,'Artes','23-06-2008','Especializado en reconstruccion de pinturas');
--idiomas CORREN
INSERT INTO IDIOMAS(nombre)VALUES('ALEMAN');
INSERT INTO IDIOMAS(nombre)VALUES('ESPAÑOL');
INSERT INTO IDIOMAS(nombre)VALUES('FRANCES');

--E-I
INSERT INTO E_I(id_empleado,id_idioma)VALUES(1,1);

INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'01-06-2025','11:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'03-06-2025','11:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'04-06-2025','11:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'05-06-2025','11:00:00','21:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'06-06-2025','11:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(3,'07-06-2025','11:00:00','18:00:00');

INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'01-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'03-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'04-06-2025','10:00:00','21:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'05-06-2025','10:00:00','21:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'06-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(4,'07-06-2025','10:00:00','18:00:00');

--estructura fisica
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
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,direccion,id_padre_museo,id_padre_estructura) VALUES(4,'JARDIN ESCULTURAS','AREA','Exterior con esculturas modernas','Acceso por Holbeinsteg',4,8);

--obras CORREN
--MUSEO NACIONAL DE BELLAS ARTES
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('EL NACIMIENTO DE LA VIRGEN', '01-01-1685','PINTURA','RELIGIOSA','ARTE DEL SIGLO XII AL SIGLO XVIII','ESCUELA ESPAÑOLA S.XVII CON ESTILO BARROCO','SOBRE TELA AL ÓLEO', 'LARGO X ANCHO: 50.5 X 64.5 CM');  
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('LA FLAGELACION', '01-01-1600','PINTURA','RELIGIOSA','ARTE DEL SIGLO XII AL SIGLO XVIII','ESCUELA ITALIANA DEL SIGLO XVI CON ESTILO MANIERISMO','SOBRE PAPEL SOBRE CARTON CON TINTA MARRÓN Y PLUMA', 'LARGO X ANCHO: 28.8 X 23.8 CM'); 
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('SANTA URSULA', '01-01-1427','PINTURA','GÓTICO/RELIGIOSO','ARTE DEL SIGLO XII AL SIGLO XVIII','ESCUELA ITALIANA DEL SIGLO XIV CON ESTILO MEDIEVAL','SOBRE TABLA CON TEMPLE Y ORO', 'LARGO X ANCHO: 31.5 X 21.5 CM');
--MUSEO DE ARTE MODERNO DE BUENOS AIRES
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('EL SALON DE LA BELLA SOMBRA', '01-01-2019','PINTURA','SURREALISMO','ARTE CONTEMPORÁNEO','REALISMO MAGICO/NEOSURREALISMO CON ELEMENTOS DE FIGURACION CONTEMPORÁNEA,','SOBRE TELA AL ÓLEO', 'LARGO X ANCHO: 50 X 40 CM');
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('RETRATO DE MARTA Y TOMÁS', '01-01-1955','PINTURA','RETRATO DOBLE','ARTE CONTEMPORÁNEO','NEOFIGURACIÓN/ARTE CONCEPTUAL CON ELEMENTOS DEL ESTILO PICÓRICO','TÉMPERA SOBRE PAPEL', 'LARGO X ANCHO: 64 X 50 CM');
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('SEÑORA EN LAS VÍAS', '01-01-2021','PINTURA','INTROSPECCIÓN COTIDIANA','ARTE CONTEMPORÁNEO','MOVIMIENTO DE FIGURACION CONTEMPORANEA Y REALISMO ATMÓSFERICO','SOBRE TELA AL ÓLEO', 'LARGO X ANCHO: 113 X 99 CM');
--Guimet
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('BUDA DE GANDHARA', '0100-01-01', 'ESCULTURA', 'RELIGIOSO', ' PERIODO GRECO-BÚDICO', 'INFLUENCIA GRECO-BÚDICA, EXPRESIÓN SERENA', 'PIEDRA TALLADA', 'LARGO X ANCHO X PROFUNDIDAD: 150 X 80 X 50 CM');
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('BUDA Y BODHISATTVAS', '1100-01-01', 'ESCULTURA', 'RELIGIOSO', 'DINASTÍA SONG', 'ICONOGRAFÍA BUDISTA, DETALLES DORADOS', 'BRONCE', 'LARGO X ANCHO X PROFUNDIDAD: 160 X 90 X 60 CM');
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('RETRATO DE EMPERADOR', '1700-01-01', 'PINTURA', 'HISTÓRICO', 'DINASTÍA QING', 'DINASTÍA QING, DETALLES REALISTAS', 'ÓLEO SOBRE SEDA', 'LARGO X ANCHO: 100 X 70 X 2 CM');
--carnavalet
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('ESTATUA DE LUIS XIV', '1700-01-01', 'ESCULTURA', 'HISTÓRICO', 'PERIODO BARROCO', 'ESTILO BARROCO, DETALLES ORNAMENTALES', 'BRONCE', 'LARGO X ANCHO X PROFUNDIDAD: 220 X 120 X 90 CM');
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES  ('LA BASTILLA EN LLAMAS', '1789-07-14', 'PINTURA', 'HISTÓRICO', 'REVOLUCIÓN FRANCESA', 'MOVIMIENTO EXPRESIVO, COLORES INTENSOS', 'ÓLEO SOBRE TELA', 'LARGO X ANCHO: 130 X 95 X 3 CM');
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('VISTA DE NOTRE-DAME', '1600-01-01', 'PINTURA', 'ARQUITECTURA', 'RENACIMIENTO FRANCÉS', 'PERSPECTIVA DETALLADA, JUEGO DE LUCES', 'ÓLEO SOBRE MADERA', 'LARGO X ANCHO: 135 X 95 X 3 CM');
--KUNSTPALAST escultura
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Diana cazadora','01-01-1760','ESCULTURA','MITOLOGIA','150x60x60','ROCOCÓ','Escultura rococó con movimiento elegante','Mármol de Carrara');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('El pensador','01-01-1910','ESCULTURA','FIGURA','70x50x50','EXPRESION','Versión expresionista del famoso tema','Bronce patinado');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Busto de Goethe','01-01-1825','ESCULTURA','RETRATO','60x40x40','NEOCLASICO','Retrato idealizado del poeta','Mármol');
--stadel escultura
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Eva','01-01-1881','ESCULTURA','RELIGION','180x60x60','REALISMO','Figura bíblica con tratamiento moderno','Mármol');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Busto de Schiller','01-01-1805','ESCULTURA','RETRATO','60x50x50','NEOCLASICO','Retrato idealizado del poeta','Yeso original');
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('Torso femenino','01-01-1925','ESCULTURA','FIGURA','50x40x30','MODERNO','Fragmento corporal modernista','Bronce');
--PINTURAS MUSEO PICASSO
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES ('LAS TRES GRACIAS','01-01-1923','PINTURA','MITOLOGIA','CLASICISMO','CUBISMO CON INFLUENCIA CLASICA','OLEO Y CARBONCILLO EN LIENZO','200 X 150 CM');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES ('CHICA DE LA CALLE','01-01-1899','PINTURA','REALISMO','MODERNISMO','REALISMO SOCIAL CON INFLUENCIA MODERNISTA','OLEO EN LIENZO','46 X 55 CM');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES('MATERNIDAD','01-01-1923','PINTURA','MATERNIDAD','NEOCLASICISMO','NEOCLASICISMO CON INFLUENCIA SENTIMENTAL','CARBONCILLO EN LIENZO COLOREADA','130 X 97 CM');
--ESCULTURAS MUSEO DE CATALUNYA
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES('TROFEO ALEGORICO DEL COMERCIO MARITIMO','01-01-1802','ESCULTURA','ALEGORIA','NEOCLASISMO','ESCULTURA NEOCLASICA CON INFLUENCIA ACADEMICA','TERRACOTA','23 X 11.5 X 8.5 CM');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES('LEON CON EL ESCUDO DE BARCELONA', '01-01-1801','ESCULTURA','HERALDICA','NEOCLASISMO','ESCULTURA HERALDICA CON INFLUENCIA NEOCLASICA','MARMOL','NO ESPECIFICADAS');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES('CAPITEL DE CASTELLTERCOL','01-01-1101','ESCULTURA','ARQUITECTURA','ROMANICO','ELEMENTO ARQUITECTONICO ROMANICO','PIEDRA CALIZA','NO ESPECIFICADAS');

--empleado_mant_vig
INSERT into empleado_mant_vig(doc_identidad, nombre, apellido, tipo) VALUES ('3947','JUAN','GARCIA','VIGILANCIA');
INSERT into empleado_mant_vig(doc_identidad, nombre, apellido, tipo) values ('8521','MARIA','RODRIGUEZ','MANTENIMIENTO');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('1276','CARLOS','FERNANDEZ','MANTENIMIENTO');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('6039','ANA','MARTINEZ','VIGILANCIA');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('4712','JOSE','SANCHEZ','MANTENIMIENTO');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('9854', 'LAURA', 'LOPEZ','VIGILANCIA');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('5728','PIERRE','DUPONT','VIGILANCIA');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('9341','MARIE','LEFEBVRE','MANTENIMIENTO');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('2865','HANS','MULLER','VIGILANCIA');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('6174','KATRIN','SCHNEIDER','MANTENIMIENTO');





