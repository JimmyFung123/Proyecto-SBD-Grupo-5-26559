-- lugares geograficos CORREN    
INSERT INTO lugar_geografico (nombre, tipo,continente) VALUES ('ARGENTINA','P','AM');
INSERT INTO lugar_geografico(nombre,tipo,continente)VALUES('ALEMANIA','P','EU');
INSERT INTO lugar_geografico (nombre, tipo, continente) VALUES ('FRANCIA','P','EU');
INSERT INTO lugar_geografico(nombre,tipo, continente) VALUES ('ESPAÑA','P','EU');
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('CIUDAD AUTONOMA','EST',1);
INSERT INTO lugar_geografico(nombre,tipo,id_padre)VALUES('NORDRHEIN-WESTFALEN','EST',2);
INSERT INTO lugar_geografico(nombre,tipo,id_padre)VALUES('HESSE','EST',2);
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('BUENOS AIRES','CIU',5);
INSERT INTO lugar_geografico(nombre,tipo,id_padre)VALUES('DUSSELDORF','CIU',6);
INSERT INTO lugar_geografico(nombre,tipo,id_padre)VALUES('FRANCFORT DEL MENO','CIU',7);
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('ILE-DE-FRANCE','EST',3);
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('PARIS','CIU',11);
INSERT INTO lugar_geografico(nombre,tipo, id_padre) VALUES ('CATALUNA','EST',4);
INSERT INTO lugar_geografico(nombre, tipo, id_padre) VALUES ('BARCELONA','CIU',13);
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('MERIDA','EST',4);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('BADAJOZ','CIU',15);
INSERT INTO lugar_geografico(nombre,tipo,continente) VALUES ('AUSTRIA','P','EU');
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('SALZBURGO','EST',17);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('SALZBURGO','CIU',18);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('RENANIA NORTE-WESTFALIA','EST',2);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('DUISBURG','CIU',20);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('BAD AROLSEN','CIU',7);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('WÜRTTEMBERG','EST',2);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('STUTTGART','CIU',23);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('ANDALUCIA','EST',4);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('SEVILLA','CIU',25);
INSERT INTO lugar_geografico(nombre,tipo, continente) VALUES ('ITALIA','P','EU');
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('VENETO','EST',27);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('VENECIA','CIU',28);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('TOSCANA','EST',27);
INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ('FLORENCIA','CIU',30);
INSERT INTO lugar_geografico (nombre,tipo,id_padre) VALUES ('AUVERNIA-RÓDANO-ALPES', 'EST', 3); 
INSERT INTO lugar_geografico (nombre,tipo,id_padre) VALUES ('LYON', 'CIU', 32); 
INSERT INTO lugar_geografico (nombre,tipo,id_padre) VALUES ('BORGOÑA-FRANCO CONDADO', 'EST', 3);
INSERT INTO lugar_geografico (nombre,tipo,id_padre) VALUES ('DIJON', 'CIU', 34);
insert into lugar_geografico(nombre,tipo,id_padre) values('CAMPANIA','EST',27);
insert into lugar_geografico(nombre,tipo,id_padre) values ('NAPOLES','CIU',36);
INSERT INTO LUGAR_GEOGRAFICO(NOMBRE, TIPO, ID_PADRE) VALUES ('NORDRHEIN-WESTFALEN','EST',2);
INSERT INTO LUGAR_GEOGRAFICO(NOMBRE, TIPO, ID_PADRE) VALUES ('SIEGEN','CIU',38);
INSERT INTO LUGAR_GEOGRAFICO(NOMBRE,TIPO,CONTINENTE) VALUES('GRECIA','P','EU');
INSERT INTO LUGAR_GEOGRAFICO(NOMBRE,TIPO,ID_PADRE) VALUES ('CRETA','EST',40);
INSERT INTO LUGAR_GEOGRAFICO(NOMBRE,TIPO,ID_PADRE) VALUES ('CANDÍA','CIU',41);

--museos CORREN
INSERT INTO MUSEOS (nombre, tipo_institucion,fecha_fundacion, mision, id_lugar) VALUES ('MUSEO NACIONAL DE BELLAS ARTES','PUBLICA','16-07-1895','LA MISIÓN PRINCIPAL DEL MNBA SE CENTRA EN LA CONSERVACIÓN, EXHIBICIÓN, INVESTIGACIÓN Y DIFUSIÓN DEL ARTE Y CONOCIMIENTO CULTURAL.',8);
INSERT INTO MUSEOS (nombre, tipo_institucion,fecha_fundacion, mision, id_lugar) VALUES ('MUSEO DE ARTE MODERNO DE BUENOS AIRES','PUBLICA','11-04-1956','EL MAMBA BUSCA SER UN CENTRO DE REFERENCIA PARA EL ARTE DE NUESTRO TIEMPO, IMPULSANDO LA EXPERIMENTACIÓN, EL DIÁLOGO Y EL ACCESO A LAS PRÁCTICAS ARTÍSTICAS MÁS RELEVANTES.',8);
INSERT INTO museos(nombre,tipo_institucion,fecha_fundacion,mision,id_lugar)VALUES('MUSEUM KUNSPALAST','PUBLICA','12-10-1913','PRESERVAR, INVESTIGAR Y HACER ACCESIBLE EL ARTE EUROPEO DESDE EL SIGLO XIV HASTA LA ACTUALIDAD, FOMENTANDO LA EDUCACIÓN Y EL DIÁLOGO INTERCULTURAL.',9);
INSERT INTO museos(nombre,tipo_institucion,fecha_fundacion,mision,id_lugar)VALUES('STADEL MUSEUM','PUBLICA','15-03-1815','SER UN ESPACIO INTERDISCIPLINARIO QUE INTEGRA ARTES VISUALES, MÚSICA Y TEATRO, REFLEJANDO LA DIVERSIDAD CULTURAL DE RENANIA.',10);
INSERT INTO museos (nombre, tipo_institucion, fecha_fundacion, mision, id_lugar) VALUES('MUSÉE NATIONAL DES ARTE ASIATIQUES - GUIMET','PUBLICA','01-01-1889','PROMOVER EL CONOCIMIENTO Y APRECIACION DE LAS CULTURAS ASIATICAS A TRAVÉS DE SUS EXPOSICIONES Y ACTIVIDADES EDUCATIVAS.',12);
INSERT INTO museos (nombre, tipo_institucion, fecha_fundacion, mision, id_lugar) VALUES('MUSÉE CARNAVALET – HISTOIRE DE PARIS','PUBLICA','25-02-1880','PRESERVAR Y COMPARTIR LA HISTORIA DE PARIS DESDE LA PREHISTORIA HASTA LA ACTUALIDAD.',12);
INSERT INTO museos (nombre, tipo_institucion, fecha_fundacion, mision, id_lugar) VALUES ('MUSEO NACIONAL DE ARTE ROMANO', 'PUBLICA','1838-01-01','RECLAMAR SU PAPEL COMO CENTRO DE INVESTIGACION RELACIONADO A LA ROMANIDAD',16);
INSERT INTO museos(nombre, tipo_institucion, fecha_fundacion, mision, id_lugar) VALUES ('MUSEO NACIONAL DART DE CATALUNYA', 'PUBLICA','11-11-1934', 'SER ESPACIO DE CONOCIMIENTO, DEBATE, VINCULO SOCIAL Y PARTICIPACION PARA EL SERVICIO PUBLICO',14);

--empleados profesionales 
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('C01X23456','FRANZ','MULLER','BERGOW','05-03-1990','+4915112345678');--curador
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('21.123.456','VICTORIA','NOORTHOORN','BELGRANO','07-09-1975','+541143211234');--DIRECTORA DEL MUSEO DE ARTE MODERNO DE BUENOS AIRES
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('30.846.932','RAÚL','FLORES','ROMERO','02-02-1983','+541178356390');--CURADOR DEL MUSEO DE ARTE MODERNO DE BUENOS AIRES
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('29.245.420','RAÚL','ALESÓN','ZANETTI','07-09-1984','+541194687386');--RESTAURADOR DEL MUSEO NACIONAL DE BELLAS ARTES
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('19.739.094','ANDRES','DUPRAT','MARTÍNEZ','10-03-1970','+541164274812');--DIRECTOR DEL MUSEO NACIONAL DE BELLAS ARTES
--Carnavalet
INSERT INTO EMPLEADO_PROFESIONAL (doc_identidad, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, nacimiento, numerotlf) VALUES ('V12345678', 'ÉMILE', 'JEAN', 'DURAND', 'LEMOINE', '15-07-1985', '+33612345678'); --director
INSERT INTO EMPLEADO_PROFESIONAL (doc_identidad, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, nacimiento, numerotlf) VALUES ('V87654321', 'SOPHIE', 'MARIE', 'DUBOIS', 'MOREL', '25-02-1992', '+33698765432');--curador
INSERT INTO EMPLEADO_PROFESIONAL (doc_identidad, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, nacimiento, numerotlf) VALUES ('V45678912', 'ANTOINE', 'LOUIS', 'BERNARD', 'CHAUVET', '10-11-1978', '+33656789123');--restaurador
--Guimet
INSERT INTO EMPLEADO_PROFESIONAL (doc_identidad, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, nacimiento, numerotlf) VALUES ('F12345678', 'PIERRE', 'ALEXANDRE', 'LEROUX', 'GAUTIER', '12-05-1980', '+33623456789'); --director
INSERT INTO EMPLEADO_PROFESIONAL (doc_identidad, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, nacimiento, numerotlf) VALUES ('F87654321', 'CAMILLE', 'SOPHIE', 'MOREAU', 'DUPONT', '30-09-1995', '+33687654321');--curador
INSERT INTO EMPLEADO_PROFESIONAL (doc_identidad, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, nacimiento, numerotlf) VALUES ('F45678912', 'LOUIS', 'HENRI', 'FABRE', 'MARCHAND', '22-03-1988', '+33611223344');--restaurador
--KUNST
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('S784329567','ALEX','SCHMIDT','FAKOWSKI','12-05-1985','+4917654829301');--DIRECTOR 12
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('M455712893','HANNAH','KIRGOW','MULLER','23-09-1992','+4915233974512');--RESTAURADOR 13
--STADEL
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('W621983204','JONAS','RATTAY','WEBER','05-11-1978','+4917188526340');--DIRECTOR 14
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('H556402178','LENA','RATTENTOW','HOFFMAN','18-07-1995','+4916072458093');--RESTAURADOR 15
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('B309671425','HANS','PIRKSTEIN','CAPON','30-01-1989',' +4917561203478');--CURADOR 16
--EMPLEADOS ADICIONALES MUSEOS ARGENTINOS
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('28.863.324','SERGIO','FLORES','CLOSS','04-07-1985','+541180164392');--CURADOR DEL MUSEO MUSEO NACIONAL DE BELLAS ARTES 17
--KUNST ADICIONAL
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('K782135960','SOPHIE','SCHMIDT','KELLER','14-04-1998','+4915149367250');-- 18 curador
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('W425869731','NIKLAS','WAGNER','FAKOWSKI','27-12-1982','+4917230589164');-- 19 RESTUARADOR
--STADEL ADICIONAL
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('T334567890','MAXIMILIAN','FISHER','POTTEN','15-06-1987',' +4915789632145');--CURADOR 20
INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf)VALUES('L789123456','THOMAS','RITTER','ZENSLOW','19-02-1984',' +4917456321890');--CURADOR 21
-- CATALUNYA
INSERT INTO EMPLEADO_PROFESIONAL(DOC_IDENTIDAD,PRIMER_NOMBRE,PRIMER_APELLIDO,SEGUNDO_APELLIDO,NACIMIENTO,NUMEROTLF)VALUES('E47382915','PEPE','SERRA','VILLALBA','1969-01-01','492765');
INSERT INTO EMPLEADO_PROFESIONAL(DOC_IDENTIDAD,PRIMER_NOMBRE,PRIMER_APELLIDO,SEGUNDO_APELLIDO,NACIMIENTO,NUMEROTLF)VALUES('E92640738','JOSEP','DESQUENS','FARRES','1971-01-01','7351089');
INSERT INTO EMPLEADO_PROFESIONAL(DOC_IDENTIDAD,PRIMER_NOMBRE,PRIMER_APELLIDO,SEGUNDO_APELLIDO,NACIMIENTO,NUMEROTLF)VALUES('E85235137','JOAQUIN','REYES','PERALES','1975-08-26','5119456');
-- ROMA
INSERT INTO EMPLEADO_PROFESIONAL(DOC_IDENTIDAD,PRIMER_NOMBRE,PRIMER_APELLIDO,SEGUNDO_APELLIDO,NACIMIENTO,NUMEROTLF)VALUES('M58372649','TRINIDAD','NOGALES','BASARRATE','1960-11-09','628347');
INSERT INTO EMPLEADO_PROFESIONAL(DOC_IDENTIDAD,PRIMER_NOMBRE,PRIMER_APELLIDO,SEGUNDO_APELLIDO,NACIMIENTO,NUMEROTLF)VALUES('J76931425','BLANCA','RECUERO','PUENTE','1995-10-25','6094318');
INSERT INTO EMPLEADO_PROFESIONAL(DOC_IDENTIDAD,PRIMER_NOMBRE,PRIMER_APELLIDO,SEGUNDO_APELLIDO,NACIMIENTO,NUMEROTLF)VALUES('M86254123','TERESA','ROCA','SILVA','1976-02-28','6095278');
--formacion_profesional
--MUSEOS ARGENTINOS
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(1,'LICENCIATURA EN ARTES','23-06-2008','ESPECIALIZADO EN RECONSTRUCCION DE PINTURAS');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(2,'LICECIATURA EN ARTES','24-09-2000','LICENCIADO EN ARTES POR LA UBA');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(2,'MAESTRIA EN ESTUDIOS CURATORIALES','23-06-2007','MAESTRÍA EN ESTUDIOS CURATORIALES EN NUEVA YORK');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(3,'LICENCIATURA EN HISTORIA DEL ARTE','12-10-2005','LICENCIADO EN HISTORIA DEL ARTE EN LA UBA');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(4,'LICENCIATURA EN CONSERVACION CULTURAL','23-06-2009','LICENCIADO EN CONSERCACION DE BIENES CULTURALES EN LA UNSAM');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(5,'LICENCIATURA EN ARQUITECTURA','23-06-1995','LICENCIATURA COMO ARQUITECTO EN LA FACULTAD DE ARQUITECTURA DE LA PLATA');
INSERT INTO FORMACION_PROFESIONAL (id_empleado, titulo, fecha, descripcion_esp) VALUES (6, 'HISTORIA DEL ARTE', '15-06-2006', 'ESPECIALIZACIÓN EN ARTE EUROPEO Y RESTAURACIÓN. GRADUADO EN LA UNIVERSIDAD DE LA SORBONA.');
INSERT INTO FORMACION_PROFESIONAL (id_empleado, titulo, fecha, descripcion_esp) VALUES (6, 'MUSEOLOGÍA Y GESTIÓN CULTURAL', '22-09-2010', 'ESTUDIOS AVANZADOS EN ADMINISTRACIÓN DE MUSEOS. TÍTULO OBTENIDO EN LA ÉCOLE DU LOUVRE.');
INSERT INTO FORMACION_PROFESIONAL (id_empleado, titulo, fecha, descripcion_esp) VALUES (7, 'ARQUITECTURA PATRIMONIAL', '10-04-2015', 'INVESTIGACIÓN EN PRESERVACIÓN DE EDIFICIOS HISTÓRICOS. ESTUDIOS COMPLETADOS EN LA UNIVERSIDAD DE LYON.');
INSERT INTO FORMACION_PROFESIONAL (id_empleado, titulo, fecha, descripcion_esp) VALUES (8, 'CONSERVACIÓN Y RESTAURACIÓN DE ARTE', '30-11-2003', 'CURSO AVANZADO EN RESTAURACIÓN DE ARTE Y DOCUMENTOS HISTÓRICOS. GRADUADO EN EL INSTITUT NATIONAL DU PATRIMOINE.');
INSERT INTO FORMACION_PROFESIONAL (id_empleado, titulo, fecha, descripcion_esp) VALUES (8, 'GESTIÓN DEL PATRIMONIO CULTURAL', '2007-02-18', 'FORMACIÓN EN ADMINISTRACIÓN Y PROTECCIÓN DE COLECCIONES CULTURALES. CERTIFICACIÓN OTORGADA POR LA UNIVERSITÉ BORDEAUX MONTAIGNE.');
--Guimet
INSERT INTO FORMACION_PROFESIONAL (id_empleado, titulo, fecha, descripcion_esp) VALUES (9, 'ESTUDIOS EN ARTE ASIÁTICO', '15-07-2003', 'ESPECIALIZACIÓN EN ARTE ASIÁTICO Y CONSERVACIÓN. GRADUADO EN LA ÉCOLE DU LOUVRE.');
INSERT INTO FORMACION_PROFESIONAL (id_empleado, titulo, fecha, descripcion_esp) VALUES (9, 'MUSEOLOGÍA Y GESTIÓN CULTURAL', '29-09-2008', 'ESTUDIOS AVANZADOS EN ADMINISTRACIÓN DE MUSEOS. TÍTULO OBTENIDO EN LA ÉCOLE DU LOUVRE.');
INSERT INTO FORMACION_PROFESIONAL (id_empleado, titulo, fecha, descripcion_esp) VALUES (10, 'HISTORIA DEL ARTE ORIENTAL', '10-05-2016', 'INVESTIGACIÓN EN ARTE CHINO Y JAPONÉS. CERTIFICACIÓN OBTENIDA EN LA UNIVERSITÉ BORDEAUX MONTAIGNE.');
INSERT INTO FORMACION_PROFESIONAL (id_empleado, titulo, fecha, descripcion_esp) VALUES (11, 'RESTAURACIÓN DE ARTE ASIÁTICO', '18-02-2010', 'CURSO AVANZADO EN CONSERVACIÓN DE PIEZAS ANTIGUAS. GRADUADO EN EL INSTITUT NATIONAL DU PATRIMOINE.');
--EMPLEADOS ADICIONALES MUSEOS ARGENTINOS
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(17,'LICENCIATURA EN CONSERVACION ARTISTICA','23-06-20010','LICENCIADO EN CONSERCACION DE BIENES ARTISTICA EN LA UNSAM');
--Empleados KUNST
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(12,'DOCTORADO EN HISTORIA DEL ARTE','22-03-2011','ESPECIALIZACIÓN EN ARTE BARROCO Y COLECCIONES REALES');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(13,'LICENCIATURA EN RESTAURACIÓN DE BIENES CULTURALES','30-09-2016','ENFOQUE EN TÉCNICAS DE CONSERVACIÓN DE PINTURA AL ÓLEO');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(18,'MAESTRÍA EN CURADURÍA DE ARTE CLÁSICO','12-07-2020','ESPECIALIZACIÓN EN ANTIGÜEDADES GRIEGAS Y ROMANAS');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(19,'DOCTORADO EN TECNOLOGÍAS DE CONSERVACIÓN','08-05-2014','INVESTIGACIÓN EN MÉTODOS INNOVADORES PARA RESTAURACIÓN DE ESCULTURAS');
--Empleados STADEL 
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(14,'MAESTRÍA EN GESTIÓN DE MUSEOS','15-07-2005','ESPECIALIZACIÓN EN ADMINISTRACIÓN Y DIRECCIÓN DE INSTITUCIONES CULTURALES');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(15,'LICENCIATURA EN CONSERVACIÓN DE ARTE','20-06-2018','ENFOQUE EN RESTAURACIÓN DE PINTURAS Y ESCULTURAS DEL SIGLO XIX');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(16,'DOCTORADO EN HISTORIA DEL ARTE','10-12-2015','ESPECIALIZACIÓN EN ARTE EUROPEO DEL RENACIMIENTO');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(20,'MAESTRÍA EN CURADURÍA DE ARTE CONTEMPORÁNEO','05-05-2012','ENFOQUE EN INSTALACIONES Y MEDIOS DIGITALES');
INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp)VALUES(21,'DOCTORADO EN ARTE MODERNO','18-11-2010','ESPECIALIZACIÓN EN MOVIMIENTOS DE VANGUARDIA DEL SIGLO XX');

--CATALUNYA
INSERT INTO FORMACION_PROFESIONAL(ID_EMPLEADO,TITULO,FECHA,DESCRIPCION_ESP)VALUES(22,'LICENCIATURA EN HISTORIA DEL ARTE','01-01-1995','ESTUDIOS EN HISTORIA GENERAL DEL ARTE');
INSERT INTO FORMACION_PROFESIONAL(ID_EMPLEADO,TITULO,FECHA,DESCRIPCION_ESP)VALUES(23,'MAESTRÍA EN RELACIONES INTERNACIONALES','01-01-2004','CONOCIMIENTOS GENERALES RESPECTO A LEYES Y ESTRUCTURAS INTERNACIONALES');
INSERT INTO FORMACION_PROFESIONAL(ID_EMPLEADO,TITULO,FECHA,DESCRIPCION_ESP)VALUES(26,'MAESTRÍA EN HISTORIA DEL ARTE Y CURADURIA','01-01-1998','ESTUDIOS EN HISTORIA DEL ARTE Y CONOCIMIENTOS DE CURADURIA');
--ROMANO
INSERT INTO FORMACION_PROFESIONAL(ID_EMPLEADO,TITULO,FECHA,DESCRIPCION_ESP)VALUES(24,'DOCTORADO EN ARQUEOLOGÍA','01-01-1992','ESTUDIOS PARA INVESTIGAR, INTERPRETAR Y PRESERVAR EL PASADO');
INSERT INTO FORMACION_PROFESIONAL(ID_EMPLEADO,TITULO,FECHA,DESCRIPCION_ESP)VALUES(25,'LICENCIATURA EN COMUNICACIÓN SOCIAL','01-01-2016','CONOCIMIENTOS PARA LA REDACCION, COMUNICACION Y MARKETING');
INSERT INTO FORMACION_PROFESIONAL(ID_EMPLEADO,TITULO,FECHA,DESCRIPCION_ESP)VALUES(27,'MAESTRÍA EN HISTORIA DEL ARTE Y CURADURIA','01-01-1998','ESTUDIOS EN HISTORIA DEL ARTE Y CONOCIMIENTOS DE CURADURIA');

--idiomas CORREN
INSERT INTO IDIOMAS(nombre)VALUES('ALEMAN');
INSERT INTO IDIOMAS(nombre)VALUES('ESPAÑOL');
INSERT INTO IDIOMAS(nombre)VALUES('FRANCES');
INSERT INTO IDIOMAS(nombre)VALUES('INGLES');
INSERT INTO IDIOMAS(nombre)VALUES('CHINO');
INSERT INTO IDIOMAS(nombre)VALUES('JAPONES');
INSERT INTO IDIOMAS(nombre)VALUES('PORTUGUES');
INSERT INTO IDIOMAS(nombre)VALUES('ITALIANO');
INSERT INTO IDIOMAS(nombre)VALUES('RUSO');
--E-I
INSERT INTO E_I(id_empleado,id_idioma)VALUES(1,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(2,2);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(2,3);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(3,2);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(4,2);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(5,2);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(5,3);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(2,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(6,3);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(6,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(7,3);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(8,3);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(8,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(9,3);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(9,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(9,5);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(10,3);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(10,6);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(10,5);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(11,3);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(11,6);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(17,2);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(12,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(12,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(13,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(13,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(14,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(14,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(15,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(15,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(16,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(16,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(18,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(18,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(19,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(19,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(20,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(20,4);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(21,1);
INSERT INTO E_I(id_empleado,id_idioma)VALUES(21,4);

--horarios de los museos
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

INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(1,'01-06-2025','10:00:00','19:30:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(1,'03-06-2025','11:00:00','19:30:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(1,'04-06-2025','11:00:00','19:30:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(1,'05-06-2025','11:00:00','19:30:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(1,'06-06-2025','11:00:00','19:30:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(1,'07-06-2025','10:00:00','19:30:00');

INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(2,'01-06-2025','11:00:00','20:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(2,'02-06-2025','11:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(2,'04-06-2025','11:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(2,'05-06-2025','11:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(2,'06-06-2025','11:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(2,'07-06-2025','11:00:00','20:00:00');

INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(5,'01-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(5,'02-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(5,'04-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(5,'05-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(5,'06-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(5,'07-06-2025','10:00:00','18:00:00');


INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(6,'01-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(6,'03-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(6,'04-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(6,'05-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(6,'06-06-2025','10:00:00','18:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(6,'07-06-2025','10:00:00','18:00:00');

INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(7,'01-06-2025','10:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(7,'02-06-2025','10:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(7,'03-06-2025','10:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(7,'04-06-2025','10:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(7,'05-06-2025','10:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(7,'06-06-2025','10:00:00','19:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(7,'07-06-2025','10:00:00','19:00:00');


INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(8,'01-06-2025','10:00:00','15:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(8,'03-06-2025','10:00:00','20:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(8,'04-06-2025','10:00:00','20:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(8,'05-06-2025','10:00:00','20:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(8,'06-06-2025','10:00:00','20:00:00');
INSERT INTO dia_horario(id_museo,dia,hora_apertura,hora_cierre)VALUES(8,'07-06-2025','10:00:00','20:00:00');

--estructura fisica
--kunstpalast
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,direccion) VALUES(3,'EDIFICIO KUNSTPALAST','EDIFICIO',NULL,'EHRENHOF 4-5, 40479 DÜSSELDORF');
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'PLANTA BAJA','PISO',NULL,3,1);--2
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'PISO 1','PISO',NULL,3,1);--3
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'PISO 2','PISO',NULL,3,1);--4
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'SALA RUBENS','AREA','OBRAS FLAMENCAS Y BARROCAS',3,2);--5
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'GALERIA MODERNA','AREA','EXPRESIONISMO Y VANGUARDIAS',3,3);--6
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(3,'ATRIO CENTRAL','AREA','ESCULTURAS Y EVENTOS TEMPORALES',3,2);--7
--stadel
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,direccion) VALUES(4,'EDIFICIO PRINCIPAL','EDIFICIO',NULL,'SCHAUMAINKAI 63, 60596 FRANKFURT');--8
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'SOTANO','PISO',NULL,4,8);--9
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'PLANTA BAJA','PISO',NULL,4,8);--10
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'PISO 1','PISO',NULL,4,8);--11
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'SALA DURERO','AREA','OBRAS DE ALBERTO DURERO Y MAESTROS ALEMANES',4,10);--12
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'GALERIA REMBRANDT','AREA','PINTURAS DEL SIGLO DE ORO HOLANDÉS',4,10);--13
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'ALA IMPRESIONISTA','AREA','MONET, VAN GOGH Y POSTIMPRESIONISMO',4,11);--14
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(4,'SALA BACON','AREA','ARTE CONTEMPORÁNEO (S. XX-XXI)',4,9);--15
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,direccion,id_padre_museo,id_padre_estructura) VALUES(4,'JARDIN ESCULTURAS','AREA','EXTERIOR CON ESCULTURAS MODERNAS',NULL,4,10);--16

--Estructura física Carnavalet
-- Edificios principales
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'HÔTEL CARNAVALET', 'EDIFICIO', NULL, '23 RUE DE SÉVIGNÉ, 75003 PARÍS', NULL, NULL);--17
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'HÔTEL LE PELLETIER', 'EDIFICIO', NULL, '12 RUE DES FRANCS BOURGEOIS, 75003 PARÍS', NULL, NULL);
-- Pisos en Hôtel Carnavalet
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'PLANTA BAJA', 'PISO', NULL, NULL, 6, 17);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'PRIMER PISO', 'PISO', NULL, NULL, 6, 17);--20
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'SEGUNDO PISO', 'PISO', NULL, NULL, 6, 17);
-- Pisos en Hôtel Le Pelletier
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'PLANTA BAJA', 'PISO', NULL, NULL, 6, 18);--22
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'PRIMER PISO', 'PISO', NULL, NULL, 6, 18);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'SEGUNDO PISO', 'PISO', NULL, NULL, 6, 18);--24
-- Areas en Hôtel Carnavalet
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'GALERÍA REVOLUCIÓN', 'AREA', 'COLECCIONES SOBRE LA REVOLUCIÓN FRANCESA.', NULL, 6, 19);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'SALÓN SIGLO XIX', 'AREA', 'ARTE Y OBJETOS DEL SIGLO XIX.', NULL, 6, 20);--26
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'BIBLIOTECA HISTÓRICA', 'AREA', 'ARCHIVOS Y DOCUMENTOS HISTÓRICOS.', NULL, 6, 21);
-- Areas en Hôtel Le Pelletier
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'ORANGERIE', 'AREA', 'ESPACIO DE RECEPCIÓN Y EXPOSICIONES TEMPORALES.', NULL, 6, 22);--28
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'COLECCIÓN ASIÁTICA', 'AREA', 'SALA DEDICADA AL ARTE ASIÁTICO Y SU INFLUENCIA.', NULL, 6, 23);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (6, 'ARCHIVO ESTUDIOS', 'AREA', 'GESTIÓN DOCUMENTAL Y ESTUDIO DE COLECCIONES.', NULL, 6, 24);--30

--Estructura física GUIMET
-- Edificios principales
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'EDIFICIO PRINCIPAL', 'EDIFICIO', NULL, '6 PLACE D’IÉNA, 75116 PARÍS', NULL, NULL);--31
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'HÔTEL D’HEIDELBACH', 'EDIFICIO', NULL, '19 AVENUE D’IÉNA, 75116 PARÍS', NULL, NULL);
-- Pisos en Edificio Principal
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'PLANTA BAJA', 'PISO', NULL, NULL, 5, 31);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'PRIMER PISO', 'PISO', NULL, NULL, 5, 31);--34
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'SEGUNDO PISO', 'PISO', NULL, NULL, 5, 31);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'TERCER PISO', 'PISO', NULL, NULL, 5, 31);--36
-- Pisos en Hôtel d’Heidelbach
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'PLANTA BAJA', 'PISO', NULL, NULL, 5, 32);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'PRIMER PISO', 'PISO', NULL, NULL, 5, 32);--38
-- Areas en Edificio Principal
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'ZONA BIENVENIDA', 'AREA', 'ÁREA DE RECEPCIÓN Y TIENDA DEL MUSEO.', NULL, 5, 33);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'ARTE CHINO', 'AREA', 'SALA DEDICADA AL ARTE CHINO.', NULL, 5, 34);--40
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'ARTE JAPONÉS', 'AREA', 'SALA DEDICADA AL ARTE JAPONÉS.', NULL, 5, 34);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'ARTE SUDESTE ASIÁTICO', 'AREA', 'ESCULTURA KHMER Y ARTE DE TAILANDIA.', NULL, 5, 35);--42
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'ARTE INDIA', 'AREA', 'MINIATURAS MOGOLES Y ARTE HINDÚ.', NULL, 5, 35);
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'ARTE BUDISTA', 'AREA', 'ESTATUAS DE BUDA Y ARTE RITUAL BUDISTA.', NULL, 5, 36);--44
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'ARTE TIBETANO', 'AREA', 'MANDALAS Y TANKAS TIBETANOS.', NULL, 5, 36);
-- Areas en Hôtel d’Heidelbach
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'PANTEÓN BUDISTA', 'AREA', 'ESTATUAS Y ESPACIO DE MEDITACIÓN.', NULL, 5, 37);--46
INSERT INTO estructura_fisica (id_museo, nombre, tipo, descripcion, direccion, id_padre_museo, id_padre_estructura) VALUES (5, 'EXPO ESPECIAL', 'AREA', 'ÁREA PARA EXPOSICIONES TEMPORALES.', NULL, 5, 38);

--estructura fisica MUSEO NACIONAL DE BELLAS ARTES
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,direccion) VALUES(1,'EDIFICIO PRINCIPAL','EDIFICIO',NULL,'AVENIDA DEL LIBERTADOR 1473, C1425, BUENOS AIRES');
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'PLANTA BAJA','PISO',NULL,1,48);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'PISO 1','PISO',NULL,1,48);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'PISO 2','PISO',NULL,1,48);
--PLANTA BAJA
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'ARTE FRANCÉS','AREA','ROMANTICISMO, REALISMO, IMPRESIONISMO',1,49);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'ARTE EUROPEO','AREA','MANIERISMO Y BARROCO, COLECCION GUERRICO Y COLECCION HIRSCH',1,49);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'ARTE ARGENTINO','AREA','ESCENAS COSTUMBRISTAS,RETRATOS Y PAISAJES',1,49);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'ARTE COLONIAL','AREA','ARTE RELIGIOSO,RETRATOS Y ESCENAS BÍBLICAS',1,49);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'BIBLIOTECA','AREA','DOCUMENTACION DE OBRAS Y COLECCIONES BIBLIOGRAFICAS',1,49);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'EXPOSICION TEMPORARIA','AREA','ARTE A GRAN FORMATO',1,49);
--PISO 1
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'REALISMO SOCIAL','AREA','ENFOQUE EN LA ESCUELA DE LA BOCA ENTRE 1920-1945',1,50);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'EXPOSICIÓN TEMPORARIA','AREA','ENFOCADA EN EVENTOS Y COLECCIONES TEMPORALES',1,50);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'ARTE CONCRETO','AREA','ENFOQUE EN EL ARTE ABSTRACTO ENTRE 1945-1970',1,50);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'ARTE LATINOAMERICANO','AREA','ENFOQUE EN ARTE ARGENTINO ENTRE 1910-1945',1,50);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'MODERNISMO ENTRE SIGLOS','AREA','MODERNISMO,SIMBOLISMOS Y PAISAJES',1,50);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'VANGUARDIAS RIOPLATENSES','AREA','COLECCIÓN MARIA LUISA BEMBERG ENTRE 1920-1945',1,50);
--PISO 2
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'EXPOSICIÓN TEMPORARIA','AREA','ENFOQUE EVENTOS Y COLECCIONES TEMPORALES',1,51);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(1,'TERRAZA','AREA','TERRAZA DE ACCESO PÚBLICO CON VISTA AL BARRIO DE RECOLECTA',1,51);


--estructura fisica MUSEO DE ARTE MODERNO DE BUENOS AIRES
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,direccion) VALUES(2,'EDIFICIO PRINCIPAL','EDIFICIO',NULL,'AVENIDA SAN JUAN 350, C1147AAO, BUENOS AIRES.');
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'PLANTA BAJA','PISO',NULL,2,66);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'PISO 1','PISO',NULL,2,66);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'PISO 2','PISO',NULL,2,66);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'PISO 3','PISO',NULL,2,66);

--PLANTA BAJA
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'EXPOSICIÓN TEMPORAL A GRAN ESCALA','AREA','ENFOCADA EN OBRAS DE GRAN TAMAÑO Y FORMATO',2,67);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'PROPUESTAS NOVEDOSAS','AREA','ENFOCADA EN PROPUESTAS DE OBRAS VANGUARDISTAS Y EXPERIMENTALES',2,67);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'PINTURA-FOTOGRAFIA','AREA','PINTURAS Y FOTOGRAFIAS DE GRAN FORMATO',2,67);
--PISO 1
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'ARTE MODERNO ARGENTINO','AREA','COLECCIÓN PERMANENTE DE ARTE ARGENTINO INDIVIDUAL Y COLABORATIVO DEL SIGLO XX',2,68);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'ARTE MODERNO INTERNACIONAL','AREA','COLECCIÓN PERMANENTE DE ARTE INTERNACIONAL INDIVIDUAL Y COLABORATIVO DEL SIGLO XX',2,68);
--PISO 2
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'EXPOSICIONES TEMPORALES DE BAJA ESCALA','AREA','EXPOSICIONES DE ENFOQUE CONCEPTUAL DE ARTISTAS EMERGENTES',2,69);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'ARTE SOCIAL','AREA','ENFOCADO EN OBRAS DE TEMATICAS SOCIALES Y POLITICAS',2,69);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'ESCULTURA CONCEPTUAL','AREA','ENFOQUE EN LA ESCULTURA CONTEMPORANEA DE ARTISTAS DE TRAYECTORIA MEDIA',2,69);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'VIDEOARTE','AREA','ENFOQUE EN FOTOGRAFIA DIGITAL Y ARTE INMERSIVO',2,69);
--PISO 3
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'PROYECTOS ESPECIALES','AREA','PROYECTOS DOCUMENTALES EN CURSO DE MENOR ESCALA',2,70);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'INVESTIGACIONES','AREA','INVESTIGACIONES DOCUMENTALES INDIVIDUALES Y GRUPALES EN CURSO',2,70);
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES(2,'EXPOSICIONES INTIMAS','AREA','EXPOSICIONES EXCLUSIVAS DE MENOR ESCALA',2,70);

-- ESTRUCTURA FISICA

-- MUSEO NACIONAL DART DE CATALUNYA (8), EDIFICIO PRINCIPAL(83)
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,DIRECCION) VALUES(8,'PALACIO NACIONAL','EDIFICIO',NULL,'PARQUE DE MONTJUIC,PALAU NACIONAL,08038');--83
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA) VALUES (8,'PLANTA BAJA','PISO',8,83);--84
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA) VALUES (8,'PISO 1','PISO',8,83);--85

-- AREA
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'BARROCO Y RENACIMIENTO','AREA','OBRAS DE ARTE DEL BARROCO Y RENACIMIENTO',8,84);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'MEDIEVAL-GOTICO','AREA','OBRAS DE ARTE MEDIEVAL Y GOTICO',8,84);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'MEDIEVAL-ROMANICO','AREA','OBRAS DE ARTE MEDIEVAL Y ROMANTICO',8,84);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'ARTE MODERNO','AREA', 'OBRAS DE ARTE MODERNO',8,85);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'NUMISTICA','AREA','OBRAS EN LA ZONA DE LA NUMISTICA',8,85);
-- MUSEO NACIONAL DE ARTE ROMANO (7), EDIFICIO PRINCIPAL(85)
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DIRECCION)VALUES(7,'EDIFICIO PRINCIPAL','EDIFICIO','CALLE JOSE RAMON MELIDA,S/N.06800 MÉRIDA(BADAJOZ)');--91
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES (7,'PLANTA BAJA','PISO',7,91);--92
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'PISO 1','PISO',7,91);--93
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'PISO 2','PISO',7,91);--94
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'CRIPTA','PISO',7,91);--95

-- AREAS
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'PRODUCCIONES ARTISTICAS','AREA','AREA DE PRODUCCIONES ARTISTICAS',7,93);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'EDIFICIOS DE ESPECTACULOS PUBLICOS','AREA','ZONA DE ESPECTACULOS PUBLICOS',7,92);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'LAS RELIGIONES','AREA','OBRAS DE ARTE RELIGIOSAS',7,92);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'RITOS FUNERARIOS','AREA','OBRAS RELACIONADAS A RITOS FUNERARIOS',7,92);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'LA CASA ROMANA','AREA','ARTE DE LA CASA ROMANA',7,92);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'EL FORO','AREA','ARTE DEL AREA DEL FORO',7,92);
INSERT INTO ESTRUCTURA_FISICA(ID_MUSEO,NOMBRE,TIPO,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'LA SOCIEDAD','AREA','ARTE DEL AREA DE LA SOCIEDAD',7,92);

--AREAS DEL KUNST
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (3,'ÁREA DE ARTE DECORATIVO','AREA','AREA DE OBRAS DECORATIVAS',3,2);--103
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (3,'ÁREA DE GRABADOS','AREA','AREA DE ESTAMPAS Y GRABADOS (S. XV-XX)',3,4);--104
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (3,'ÁREA DE FOTOGRAFIA','AREA','AREA DE FOTOGRAFÍA HISTÓRICA (DESDE 1840)',3,4);--105

--AREAS DEL STADEL
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (4,'ÁREA DE ARTE CONCEPTUAL','AREA','AREA DE OBRAS VANGUARDIAS: BEUYS, JOSEPH KOSUTH',4,9);--106
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (4,'ÁREA DE ARTE SURREALISTA','AREA','AREA DE OBRAS VANGUARDIAS: DALÍ, MAX ERNST',4,11);--107
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (4,'ÁREA DE ARTE EXPRESIONISMO ABSTRACTO','AREA','AREA DE OBRAS VANGUARDIAS: POLLOCK, DE KOONING',4,11);--108
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (4,'ÁREA DE PINTURA ITALIANA','AREA','AREA DE OBRAS DEL RENACIMIENTO ITALIANO',4,10);--colección 13 --109
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (4,'ÁREA DE BARROCO FLAMENCO','AREA','AREA DE OBRAS DEL BARROCO FLAMENCO',4,10);--colección 13 110
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (4,'ÁREA DE GABINETE DE MANIERISMO','AREA','AREA DE MANIERISMO EUROPEO',4,10);--111
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (4,'ÁREA DE ARTE ALEMÁN SIGLO XIX','AREA','AREA DE PINTURA Y ESCULTURA REALISTA Y ROMÁNTICA',4,11);--colección 21 112
INSERT INTO estructura_fisica(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura) VALUES (4,'ÁREA DE ARTE NEOCLASICISMO ALEMÁN','AREA','AREA DE OBRAS DE MENGES, SCHILLER Y GOETHE',4,11); --colección 22 113

--artistas
INSERT INTO ARTISTAS(P_NOMBRE,P_APELLIDO,NACIMIENTO,DECESO,ID_LUGAR)VALUES('ANDREA','VACCARO','1604-01-01','1670-01-01',16);
INSERT INTO artistas(p_nombre,s_nombre,p_apellido,nacimiento,deceso,id_lugar)VALUES('JOHANN','BAPTIST','HAGENAUER','01-01-1732','01-01-1810',19);
INSERT INTO artistas(p_nombre,p_apellido,nacimiento,deceso,id_lugar)VALUES('WILHELM','LEHMBRUCK','04-01-1881','25-03-1919',21);
INSERT INTO artistas(p_nombre,s_nombre,p_apellido,nacimiento,deceso,id_lugar)VALUES('CHRISTIAN','DANIEL','RAUCH','02-01-1777','03-12-1857',22);
INSERT INTO artistas(p_nombre,s_nombre,p_apellido,apodo,nacimiento,deceso,id_lugar)VALUES('FRANÇOIS','AUGUSTE','RODIN','RODIN','12-11-1840','17-11-1917',12);
INSERT INTO artistas(p_nombre,s_nombre,p_apellido,nacimiento,deceso,id_lugar)VALUES('JOHANN','HEINRICH','DANNECKER','15-10-1758','08-12-1841',24);

INSERT INTO ARTISTAS(p_nombre,p_apellido,nacimiento,id_lugar) VALUES ('VALENTINA','LIERNUR', '01-01-1979', 8 );
INSERT INTO ARTISTAS(p_nombre,p_apellido,nacimiento,deceso,id_lugar) VALUES ('ALBERTO','GRECO', '17-01-1979','14-10-1965', 8 );
INSERT INTO ARTISTAS(p_nombre,p_apellido,s_apellido,nacimiento,deceso,id_lugar) VALUES ('JUAN','DE VALDÉS','LEAL', '04-05-1622','15-10-1690', 26 );
INSERT INTO ARTISTAS(p_nombre,p_apellido,nacimiento,deceso,apodo,id_lugar) VALUES ('JACOPO','NEGRETI', '01-01-1544','17-10-1628','PALMA EL JOVEN', 29 );
INSERT INTO ARTISTAS(p_nombre,p_apellido,nacimiento,deceso,id_lugar) VALUES ('BICCI','DI LORENZO', '01-01-1373','06-05-1452', 31 );
INSERT INTO ARTISTAS(p_nombre,p_apellido,s_apellido,nacimiento,id_lugar) VALUES ('MAX','GÓMEZ','CANLE', '01-01-1972', 8 );

INSERT INTO artistas (p_nombre,p_apellido,nacimiento, deceso, id_lugar) VALUES ('ANTOINE','COYSEVOX','29-09-1640', '10-10-1720', 33); 
INSERT INTO artistas (p_nombre,p_apellido,nacimiento, deceso, id_lugar) VALUES ('JEAN-BAPTISTE','LALLEMAND','17-08-1716', '01-01-1803', 35); 
INSERT INTO ARTISTAS(P_NOMBRE,S_NOMBRE,P_APELLIDO,NACIMIENTO,DECESO,ID_LUGAR)VALUES('PETER','PAUL','RUBENS','1577-06-28','1640-05-30',39);
INSERT INTO ARTISTAS(P_NOMBRE,P_APELLIDO,APODO,NACIMIENTO,DECESO,ID_LUGAR)VALUES('DOMENIKOS','THEOKOPOULOS','EL GRECO','1541-10-01','1614-04-07',42);

-- obras CORREN
-- MUSEO NACIONAL DE BELLAS ARTES
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('EL NACIMIENTO DE LA VIRGEN', '01-01-1685','PINTURA','RELIGIOSA','ARTE DEL SIGLO XII AL SIGLO XVIII','ESCUELA ESPAÑOLA S.XVII CON ESTILO BARROCO','SOBRE TELA AL ÓLEO', 'LARGO X ANCHO: 50.5 X 64.5 CM');  
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('LA FLAGELACION', '01-01-1600','PINTURA','RELIGIOSA','ARTE DEL SIGLO XII AL SIGLO XVIII','ESCUELA ITALIANA DEL SIGLO XVI CON ESTILO MANIERISMO','SOBRE PAPEL SOBRE CARTON CON TINTA MARRÓN Y PLUMA', 'LARGO X ANCHO: 28.8 X 23.8 CM'); 
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('SANTA URSULA', '01-01-1427','PINTURA','GÓTICO/RELIGIOSO','ARTE DEL SIGLO XII AL SIGLO XVIII','ESCUELA ITALIANA DEL SIGLO XIV CON ESTILO MEDIEVAL','SOBRE TABLA CON TEMPLE Y ORO', 'LARGO X ANCHO: 31.5 X 21.5 CM');
-- MUSEO DE ARTE MODERNO DE BUENOS AIRES
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('EL SALON DE LA BELLA SOMBRA', '01-01-2019','PINTURA','SURREALISMO','ARTE CONTEMPORÁNEO','REALISMO MAGICO/NEOSURREALISMO CON ELEMENTOS DE FIGURACION CONTEMPORÁNEA,','SOBRE TELA AL ÓLEO', 'LARGO X ANCHO: 50 X 40 CM');
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('RETRATO DE MARTA Y TOMÁS', '01-01-1955','PINTURA','RETRATO DOBLE','ARTE CONTEMPORÁNEO','NEOFIGURACIÓN/ARTE CONCEPTUAL CON ELEMENTOS DEL ESTILO PICÓRICO','TÉMPERA SOBRE PAPEL', 'LARGO X ANCHO: 64 X 50 CM');
INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ('SEÑORA EN LAS VÍAS', '01-01-2021','PINTURA','INTROSPECCIÓN COTIDIANA','ARTE CONTEMPORÁNEO','MOVIMIENTO DE FIGURACION CONTEMPORANEA Y REALISMO ATMÓSFERICO','SOBRE TELA AL ÓLEO', 'LARGO X ANCHO: 113 X 99 CM');
-- Guimet
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('BUDA DE GANDHARA', '0100-01-01', 'ESCULTURA', 'RELIGIOSO', ' PERIODO GRECO-BÚDICO', 'INFLUENCIA GRECO-BÚDICA, EXPRESIÓN SERENA', 'PIEDRA TALLADA', 'LARGO X ANCHO X PROFUNDIDAD: 150 X 80 X 50 CM');
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('BUDA Y BODHISATTVAS', '1100-01-01', 'ESCULTURA', 'RELIGIOSO', 'DINASTÍA SONG', 'ICONOGRAFÍA BUDISTA, DETALLES DORADOS', 'BRONCE', 'LARGO X ANCHO X PROFUNDIDAD: 160 X 90 X 60 CM');
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('RETRATO DE EMPERADOR', '1700-01-01', 'PINTURA', 'HISTÓRICO', 'DINASTÍA QING', 'DINASTÍA QING, DETALLES REALISTAS', 'ÓLEO SOBRE SEDA', 'LARGO X ANCHO: 100 X 70');
-- carnavalet
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('ESTATUA DE LUIS XIV', '1700-01-01', 'ESCULTURA', 'HISTÓRICO', 'PERIODO BARROCO', 'ESTILO BARROCO, DETALLES ORNAMENTALES', 'BRONCE', 'LARGO X ANCHO X PROFUNDIDAD: 220 X 120 X 90 CM');
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES  ('LA BASTILLA EN LLAMAS', '1789-07-14', 'PINTURA', 'HISTÓRICO', 'REVOLUCIÓN FRANCESA', 'MOVIMIENTO EXPRESIVO, COLORES INTENSOS', 'ÓLEO SOBRE TELA', 'LARGO X ANCHO: 130 X 95 CM');
INSERT INTO obras (nombre, fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material, tamano) VALUES ('VISTA DE NOTRE-DAME', '1600-01-01', 'PINTURA', 'ARQUITECTURA', 'RENACIMIENTO FRANCÉS', 'PERSPECTIVA DETALLADA, JUEGO DE LUCES', 'ÓLEO SOBRE MADERA', 'LARGO X ANCHO: 135 X 95 CM');
-- KUNSTPALAST escultura
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('DIANA CAZADORA','01-01-1760','ESCULTURA','MITOLOGIA','LARGO X ANCHO X PROFUNDIDAD: 150 X 60 X 60 CM','ROCOCÓ','ESCULTURA ROCOCÓ CON MOVIMIENTO ELEGANTE','MÁRMOL DE CARRARA');--13
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('EL PENSADOR','01-01-1910','ESCULTURA','FIGURA','LARGO X ANCHO X PROFUNDIDAD: 70 X 50 X 50 CM','EXPRESION','VERSIÓN EXPRESIONISTA DEL FAMOSO TEMA','BRONCE PATINADO');--14
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('BUSTO DE GOETHE','01-01-1825','ESCULTURA','RETRATO','LARGO X ANCHO X PROFUNDIDAD: 60 X 40 X 40 CM','NEOCLASICO','RETRATO IDEALIZADO DEL POETA','MÁRMOL');--15
-- stadel escultura
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('EVA','01-01-1881','ESCULTURA','RELIGION','LARGO X ANCHO X PROFUNDIDAD: 180 X 60 X 60 CM','REALISMO','FIGURA BÍBLICA CON TRATAMIENTO MODERNO','MÁRMOL');--16
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('BUSTO DE SCHILLER','01-01-1805','ESCULTURA','RETRATO','LARGO X ANCHO X PROFUNDIDAD: 60 X 50 X 50 CM','NEOCLASICO','RETRATO IDEALIZADO DEL POETA','YESO ORIGINAL');--17
INSERT INTO obras(nombre,fecha_elaboracion,tipo,tematica,tamano,periodo,descrip_mov_art_est,descrip_material) VALUES('TORSO FEMENINO','01-01-1925','ESCULTURA','FIGURA','LARGO X ANCHO X PROFUNDIDAD: 50 X 40 X 30 CM','MODERNO','FRAGMENTO CORPORAL MODERNISTA','BRONCE');--18
--  MUSEO NACIONAL DE ARTE ROMANO
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES ('CERES','0001-01-01','ESCULTURA','MITOLOGIA','ROMANO','ESTILO CLÁSICO DEL IMPERIO ROMANO CON DETALLES REALISTAS','HECHO CON MARMOL','NO ESPECIFICADO');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES ('EL PANADERO','0001-01-01','ESCULTURA','RETRATO','ROMANO','REALISMO ESCULTURAL DEL IMPERIO ROMANO','HECHO CON MARMOL','NO ESPECIFICADO');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES('ESTELA DE LUTATIA LUPATA','0101-01-01','ESCULTURA','FUNERARIA','ROMANO','REALISMO ROMANO IMPERIAL CON COMPOSICIÓN DE EDÍCULA','HECHO CON MARMOL','NO ESPECIFICADO');
-- PINTURAS MUSEO DE CATALUNYA
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES('LA VIRGEN Y EL NIÑO CON SANTA ISABEL Y SAN JUAN','1618-01-01','PINTURA','RELIGION','BARROCO FLAMENCO','REALISMO DEL BARROCO FLAMENCO, DINAMISMO, COLORES BRILLANTES Y TEMAS RELOGIOSOS','OLEO SOBRE LIENZO','LARGO X ANCHO: 152,5 X 114 CM');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES('TOBIAS CURA LA CEGUERA DE SU PADRE', '1667-01-01','PINTURA','RELIGION','RENACIMIENTO Y BARROCO','DRAMATISMO DEL BARROCO NAPOLITANO, REALISMO Y EXPRESIVIDAD','OLEO SOBRE LIENZO','LARGO X ANCHO: 200.5 x 264 CM');
INSERT INTO OBRAS(NOMBRE,FECHA_ELABORACION,TIPO,TEMATICA,PERIODO,DESCRIP_MOV_ART_EST,DESCRIP_MATERIAL,TAMANO)VALUES('SAN PEDRO Y SAN PABLO','1595-01-01','PINTURA','RELIGION','RENACIMIENTO Y BARROCO','EXPRESIVIDAD DEL MANIERISMO, COLORES VIBRANTES Y FIGURAS ALARGADAS','OLEO SOBRE LIENZO','LARGO X ANCHO: 116 X 91,8 CM');

-- art_ob
-- obras alemanas
INSERT INTO art_ob(id_artista,id_obra)VALUES(2,13);
INSERT INTO art_ob(id_artista,id_obra)VALUES(3,14);
INSERT INTO art_ob(id_artista,id_obra)VALUES(4,15);
INSERT INTO art_ob(id_artista,id_obra)VALUES(5,16);
INSERT INTO art_ob(id_artista,id_obra)VALUES(6,17);
INSERT INTO art_ob(id_artista,id_obra)VALUES(3,18);
-- obras argentinas
INSERT INTO art_ob(id_artista,id_obra)VALUES(7,6);
INSERT INTO art_ob(id_artista,id_obra)VALUES(8,5);
INSERT INTO art_ob(id_artista,id_obra)VALUES(9,1);
INSERT INTO art_ob(id_artista,id_obra)VALUES(10,2);
INSERT INTO art_ob(id_artista,id_obra)VALUES(11,3);
INSERT INTO art_ob(id_artista,id_obra)VALUES(12,4);

-- obras francesas
INSERT INTO art_ob(id_artista,id_obra) VALUES (13, 10);
INSERT INTO art_ob(id_artista,id_obra) VALUES (14, 11);

-- OBRAS ESPAÑA
INSERT INTO ART_OB(ID_ARTISTA,ID_OBRA) VALUES (1,23);
INSERT INTO ART_OB(ID_ARTISTA,ID_OBRA) VALUES (15,22);
INSERT INTO ART_OB(ID_ARTISTA,ID_OBRA) VALUES (16,24);

--empleado_mant_vig
--empleados de museos españoles
INSERT into empleado_mant_vig(doc_identidad, nombre, apellido, tipo) VALUES ('2.345.678-A','JUAN','GARCIA','VIGILANCIA');
INSERT into empleado_mant_vig(doc_identidad, nombre, apellido, tipo) values ('34.567.890-B','MARIA','RODRIGUEZ','MANTENIMIENTO');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('23.456.789-E','CARLOS','FERNANDEZ','MANTENIMIENTO');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('43.210.987-L','JOSE','SANCHEZ','MANTENIMIENTO');
--empleados de museos argentinos
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('29.372.301','RODOLFO','MAYA','MANTENIMIENTO'); 
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('34.843.071','JORGE','DUARTE','MANTENIMIENTO');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('32.876.672','MAXIMILIANO','ALONSO','VIGILANCIA');
--empleados de museos franceses
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('210675F012345','JEAN-LUC','DUBOIS','VIGILANCIA'); 
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('220380M678901','ANTOINE','LEFEVRE','MANTENIMIENTO');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('230992H234567','CLAIRE','BERNARD','VIGILANCIA');
--empleados de museos alemanes
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('L123456789','MAXIMILIAN','SCHMIDT','MANTENIMIENTO'); 
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('M987654321','LENA','KROOS','MANTENIMIENTO');
INSERT INTO EMPLEADO_MANT_VIG(DOC_IDENTIDAD, NOMBRE, APELLIDO, TIPO) VALUES ('K246801357','JOSHUA','KIMMICH','VIGILANCIA');

--Estructura organizacional
--Guimet
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (5, 'DIRECCIÓN', 'DIRECCION', 'ENCARGADA DE LA GESTIÓN Y ESTRATEGIA DEL MUSEO.', NULL , NULL, 1);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (5, 'CONSERVACIÓN Y COLECCIONES', 'DEPARTAMENTO', 'SUPERVISA LA PRESERVACIÓN Y CONSERVACIÓN DE LAS COLECCIONES ASIÁTICAS.', 5, 1,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (5, 'INVESTIGACIÓN', 'DEPARTAMENTO', 'ESTUDIA Y CATALOGA LAS COLECCIONES DEL MUSEO.', 5, 1,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (5, 'EDUCACIÓN Y MEDIACIÓN CULTURAL', 'DEPARTAMENTO', 'DESARROLLA PROGRAMAS EDUCATIVOS Y VISITAS GUIADAS SOBRE EL ARTE ASIÁTICO.', 5, 1,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (5, 'ADMINISTRACIÓN', 'DEPARTAMENTO', 'MANEJA PRESUPUESTOS, RECURSOS HUMANOS Y LOGÍSTICA DEL MUSEO.', 5, 1,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (5, 'COMUNICACIÓN Y EVENTOS', 'DEPARTAMENTO', 'PROMUEVE EL MUSEO Y ORGANIZA EXPOSICIONES INTERNACIONALES.', 5, 1,2);

--Carnavalet
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (6, 'DIRECCIÓN GENERAL', 'DIRECCION', 'ENCARGADA DE LA GESTIÓN Y ESTRATEGIA DEL MUSEO.', NULL, NULL,1);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (6, 'DEPARTMAENTO DE CONSERVACIÓN', 'DEPARTAMENTO', 'SUPERVISA LA PRESERVACIÓN DE LAS COLECCIONES.', 6, 7,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (6, 'INVESTIGACIÓN', 'DEPARTAMENTO', 'ESTUDIA Y CATALOGA LAS COLECCIONES DEL MUSEO.', 6, 7, 2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (6, 'EDUCACIÓN Y MEDIACIÓN CULTURAL', 'DEPARTAMENTO', 'DESARROLLA PROGRAMAS EDUCATIVOS Y VISITAS GUIADAS.', 6, 7, 2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (6, 'GESTIÓN Y ADMINISTRACIÓN', 'DEPARTAMENTO', 'MANEJA PRESUPUESTOS, RECURSOS HUMANOS Y LOGÍSTICA.', 6, 7, 2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (6, 'COMUNICACIÓN', 'DEPARTAMENTO', 'PROMUEVE EL MUSEO Y ORGANIZA EXPOSICIONES.', 6, 7,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (6, 'RESTAURACIÓN', 'SECCION', 'ENCARGADA DE LA RESTAURACIÓN DE PIEZAS.', 6, 8, 3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (6, 'ARCHIVOS HISTÓRICOS', 'SECCION', 'GESTIÓN DE DOCUMENTOS Y REGISTROS HISTÓRICOS.', 6, 9, 3);

--museo nacional de bellas artes
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'DIRECCIÓN GENERAL', 'DIRECCION', 'ENCARGADA DE LA GESTION ESTRATEGICA, REPRESENTACIÓN INSTITUCIONAL Y CUMPLIMIENTO DE LA MISIÓN DEL MUSEO.', NULL, NULL,1);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'DEPARTAMENTO DE COLECCIONES E INVESTIGACIÓN', 'DEPARTAMENTO', 'ENCARGADA DE LA GESTIÓN, ESTUDIO Y DOCUMENTACIÓN DE LAS DIVERSAS COLECCIONES DEL MUSEO.', 1, 15,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'SECCIÓN DE CURADURIA', 'SECCION', 'ENCARGADA DEL MANTENIMIENTO, ESTUDIO Y CATALOGACION DE LAS OBRAS DE UNA COLECCIÓN.', 1, 16,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'SECCIÓN DE REGISTRO Y DOCUMENTACION', 'SECCION', 'ENCARGADA DEL MANEJO DE LA INFORMACION REFERENTE A LAS COLECCIONES(INVENTARIO, DOCUMENTACIÓN, DEVOLUCIONES O PRÉSTAMOS).', 1, 16,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'DEPARTAMENTO DE MANTENIMIENTO', 'DEPARTAMENTO', 'ENCARGADO DEL MONITOREO DE LAS CODICIONES DE LAS OBRAS Y DE SU CONSERVACIÓN PREVENTIVA.', 1, 15,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'LABORATORIO DE RESTAURACIÓN Y CONSERVACIÓN', 'SECCION', 'ENCARGADO DEL DISEÑO DE LOS TRATAMIENTOS CONSERVATIVOS Y LA RESTAURACIÓN DE PIEZAS DE COLECCIÓN Y MONITOREO DE LAS CONDICIONES DE DEPÓSITO Y EXPOSICION DE LAS OBRAS.', 1, 19,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'DEPARTAMENTO DE EXPOSICIONES Y PROGRAMACIÓN', 'DEPARTAMENTO', 'ENCARGADA DE LA GESTIÓN Y PLANIFICACIÓN DE LAS EXPOSICIONES TEMPORALES Y  DE LA PROGRAMACION CULTURAL.', 1, 15,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'COORDINACIÓN DE EXPOSICIONES', 'SECCION', 'ENCARGADA DE LA PLANIFICACIÓN, GESTIÓN Y SUPERVISIÓN DE LAS EXPOSICIONES Y DE LA LOGÍSTICA DE LAS OBRAS(SEGUROS, ADUANAS, TRANSPORTE).', 1, 21,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'PROGRAMACIÓN CULTURAL Y ACTIVIDADES', 'SECCION', 'ENCARGADA DE LA ORGANIZACIÓN DE SEMINARIOS, CONFERENCIAS Y EVENTOS ESPECIALES DE LAS EXPOSICIONES.', 1, 21,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'DEPARTAMENTO DE EDUACIÓN Y ACCESIBILIDAD', 'DEPARTAMENTO', 'ENCARGADO DE LA GESTION DE ACTIVIDADES RECREATIVAS Y DE LA INCLUSIVIDAD DE LAS POLITICAS DEL MUSEO.', 1, 15,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'COORDINACIÓN DE PROGRAMAS EDUCATIVOS', 'SECCION', 'ENCARGADA DE LA IMPLEMENTACIÓN DE ACTIVIDADES ORIENTADAS A DIFERENTES PÚBLICOS.', 1, 24,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'COORDINACIÓN DE ACCESIBILIDAD', 'SECCION', 'ENCARGADA DEL DESARROLLO DE INICIATIVAS PARA LA INCLUSIÓN DE PERSONAS CON DIVERSAS CAPACIDADES.', 1, 24,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'DEPARTAMENTO DE ADMINISTRACIÓN Y FINANZAS', 'DEPARTAMENTO', 'ENCARGADO DE LA CONTABILIDAD, PRESUPUESTO Y CONTRATACIONES DEL MUSEO.', 1, 15,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'DEPARTAMENTO DE RECURSOS HUMANOS', 'DEPARTAMENTO', 'ENCARGADO DE LA GESTIÓN DEL PERSONAL DEL MUSEO.', 1, 15,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (1, 'DEPARTAMENTO DE MARKETING Y COMUNICACION', 'DEPARTAMENTO', 'ENCARGADA DE LA PRESENCIA ONLINE Y DE LA IMAGEN DEL MUSEO Y DIFUSION DE LAS ACTIVIDADES DEL MISMO.', 1, 15,2);

--Kunstpalast
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion, nivel)VALUES(3,'DIRECCIÓN','DIRECCION','DIRECCIÓN GENERAL DEL MUSEO',1);--30
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'CURADURÍA','DEPARTAMENTO','DEPARTAMENTO DE CURADORES Y CONTENIDO ARTÍSTICO',3,30,2);--31
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'ARTE MODERNO','SECCION','SECCIÓN DE ARTE MODERNO Y CONTEMPORÁNEO',3,31,3);--32
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'ARTE ANTIGUO','SECCION','SECCIÓN DE ARTE ANTIGUO Y PINTURA CLÁSICA',3,31,3);--33
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'CONSERVACIÓN','DEPARTAMENTO','DEPARTAMENTO DE RESTAURACIÓN Y CONSERVACIÓN',3,30,2);--34
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'TALLERES RESTAURACIÓN','SECCION','AGRUPA TALLERES TÉCNICOS',3,34,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'LABORATORIOS','SUBDEPARTAMENTO','UNIDAD DE LABORATORIOS',3,35,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'RESTAURACIÓN PINTURA','SUBSECCION','TALLER DE RESTAURACIÓN DE PINTURA',3,36,3);--37
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'RESTAURACIÓN ESCULTURA','SUBSECCION','TALLER DE RESTAURACIÓN DE ESCULTURA',3,36,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'EDUCACIÓN','DEPARTAMENTO','DEPARTAMENTO DE PROGRAMAS EDUCATIVOS',3,30,2);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'ADMINISTRACIÓN','DEPARTAMENTO','DEPARTAMENTO ADMINISTRATIVO Y FINANCIERO',3,30,2);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'COMUNICACIÓN','DEPARTAMENTO','DEPARTAMENTO DE PRENSA Y RELACIONES PÚBLICAS',3,30,2);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(3,'EXPOSICIONES TEMPORALES','SECCION','ORGANIZACIÓN DE EXPOSICIONES TEMPORALES',3,31,3);

--STADEL
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion, nivel)VALUES(4,'DIRECCIÓN','DIRECCION','DIRECCIÓN GENERAL DEL MUSEO',1);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'CURADURÍA','DEPARTAMENTO','DEPARTAMENTO DE INVESTIGACIÓN Y CURADURÍA',4,43,2);--44
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'PINTURA ANTIGUA','SECCION','COLECCIÓN DE PINTURA ANTIGUA (HASTA 1800)',4,44,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'ARTE MODERNO','SECCION','COLECCIÓN DE ARTE MODERNO (1800-1945)',4,44,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'ARTE CONTEMPORÁNEO','SECCION','COLECCIÓN DE ARTE CONTEMPORÁNEO (DESDE 1945)',4,44,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'GRÁFICA','SECCION','GABINETE DE ESTAMPAS Y DIBUJOS',4,44,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'CONSERVACIÓN','DEPARTAMENTO','LABORATORIOS DE CONSERVACIÓN Y RESTAURACIÓN',4,43,2);--restauracion
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'EDUCACIÓN','DEPARTAMENTO','DEPARTAMENTO DE EDUCACIÓN Y PROGRAMAS PÚBLICOS',4,43,2);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'BIBLIOTECA','DEPARTAMENTO','BIBLIOTECA ESPECIALIZADA EN HISTORIA DEL ARTE',4,43,2);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'DESARROLLO','DEPARTAMENTO','RECAUDACIÓN DE FONDOS Y DESARROLLO INSTITUCIONAL',4,43,2);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'TECNOLOGÍA','SECCION','SOPORTE TECNOLÓGICO Y DIGITAL',4,44,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'DIGITALIZACIÓN','SUBDEPARTAMENTO','PROYECTOS DIGITALES Y COLECCIÓN ONLINE',4,53,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'INFRAESTRUCTURA','SECCION','GESTIÓN DE ESPACIOS FÍSICOS',4,51,3);
INSERT INTO estructura_org(id_museo,nombre,tipo,descripcion,id_padre_museo,id_padre_estructura, nivel)VALUES(4,'ARQUITECTURA','SUBDEPARTAMENTO','MANTENIMIENTO Y PROYECTOS ARQUITECTÓNICOS',4,55,3);

--museo de arte moderno de buenos aires
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'DIRECCIÓN GENERAL', 'DIRECCION', 'ENCARGADA DE SUPERVISAR LAS AREAS ABARCADAS POR LOS DEPARTAMENTOS Y DE DEFINIR LA VISION ESTRATEGICA E INTEGRAL DEL MUSEO.', NULL, NULL,1);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'DEPARTAMENTO DE CURADURIA Y COLECCIONES', 'DEPARTAMENTO', 'ENCARGADO DE LA GESTION, CATALOGACION Y DOCUMENTACION DE LAS COLECCIONES.', 2, 57,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'SECCIÓN DE CURADURIA', 'SECCION', 'ENCARGADA DE LA INVESTIGACION Y CONCEPTUALIZACIÓN DE EXPOSICIONES TEMPORALES Y PERMANENTES, ADEMAS DE HACER PROPUESTAS PARA NUEVAS ADQUISICIONES PARA EL MUSEO.', 2, 58,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'SECCIÓN DE REGISTRO Y DOCUMENTACION', 'SECCION', 'ENCARGADA DE LA CATALOGACION DE LAS COLECCIONES DE ARTE MODERNO, MANEJO DE ARCHIVOS DE ARTISTAS, CONTROL DE INVENTARIO Y MOVILIDAD DE LAS OBRAS.', 2, 58,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'DEPARTAMENTO DE CONSERVACIÓN Y MONTAJE', 'DEPARTAMENTO', 'ENCARGADO DE LA FORMULACION DE LOS PLANES DE RESTAURACION Y CONSERVACION DE LAS OBRAS, ASI COMO LOS APARTADOS TECNICOS DE LA EXPOSICION(ILUMINACION,ESPACIO,ETC.).', 2, 57,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'LABORATORIO DE CONSERVACIÓN Y RESTAURACIÓN', 'SECCION', 'ENCARGADO DEL ESTUDIO, DIAGNÓSTICO, Y TRATAMIENTO DE CONSERVACIÓN Y RESTAURACIÓN DE LAS OBRAS, ASI COMO EL MONITOREO DE LAS CONDICIONES DE LAS SALAS.',2, 61,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'DEPARTAMENTO DE EDUACIÓN Y CULTURA', 'DEPARTAMENTO', 'ENCARGADO DE LA GESTIÓN DE ACTIVIDADES EDUCATIVAS Y DE EVENTOS CULTURALES EN EL MUSEO.', 2, 57,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'COORDINACIÓN DE PROGRAMAS EDUCATIVOS', 'SECCION', 'ENCARGADA DEL DISEÑO E IMPLEMENTACIÓN DE TALLERES, VISITAS Y ACTIVIDADES EDUCATIVAS Y DE CREAR MATERIAL DIDACTICO SOBRE EL ARTE MODERNO', 2, 63,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'COORDINACIÓN DE ACTIVIDADES PÚBICAS', 'SECCION', 'ENCARGADA DEL DESARROLLO DE CONFERENCIAS,CHARLAS CON ARTISTAS Y EVENTOS ESPECIALES.', 2, 63,3);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'DEPARTAMENTO DE ADMINISTRACIÓN Y FINANZAS', 'DEPARTAMENTO', 'ENCARGADO DE LA CONTABILIDAD, PRESUPUESTO Y CONTRATACIONES DEL MUSEO.', 2, 57,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'DEPARTAMENTO DE RECURSOS HUMANOS', 'DEPARTAMENTO', 'ENCARGADO DE LA CONTRATACIÓN, BIENESTAR Y CAPACITACIÓN DEL PERSONAL.', 2, 57,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'DEPARTAMENTO DE MARKETING Y COMUNICACION', 'DEPARTAMENTO', 'ENCARGADO DE LA EXPOSICIÓN DEL MUSEO, DIFUSIÓN DE EVENTOS Y DE GESTIONAR LA PRESENCIA ONLINE.', 2, 57,2);
INSERT INTO estructura_org (id_museo, nombre, tipo, descripcion, id_padre_museo, id_padre_estructura, nivel) VALUES (2, 'DEPARTAMENTO DE MANTENIMIENTO', 'DEPARTAMENTO', 'ENCARGADO DEL CUIDADO, LIMPIEZA Y SEGURIDAD DE LAS INSTALACIONES DEL MUSEO', 2, 57,2);

--CATALUNYA
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION)VALUES(7,'DIRECCION','DIRECCION','1','COORDINA Y DIRIGE A LOS DEPARTAMENTOS');
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'ADMINISTRACION','DEPARTAMENTO','2','GESTIONA CUESTIONES DE PERSONAL DEL MUSEO',7,70);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'MANTENIMIENTO,VIGILANCIA Y CAJA','SECCION','3','SE ENCARGA DE LOS SERVICIOS DEL MUSEO TANTO EXTERNOS COMO INTERNOS',7,71);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'DIFUSION Y COMUNICACION','DEPARTAMENTO','2','TRANSMISION DE CULTURA A LA SOCIEDAD Y DIVULGACION DE LA ACTIVDAD DEL MUSEO',7,70);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'DOCUMENTACION','DEPARTAMENTO','2','INGRESO,INVENTARIADO,DESCRIPCION Y CATALOGACION DE LAS PIEZAS DEL MUSEO',7,70);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'CONSERVACION','DEPARTAMENTO','2','CONSERVACION PREVENTIVA Y RESTAURACION DE LOS BIENES CULTURALES DEL PATRIMONIO HISTORICO',7,70);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(7,'INVESTIGACION','DEPARTAMENTO','2','RESPONSABLE DE LA PROYECCION CIENTIFICA DE LA INSTITUCION',7,70);

--ROMANO
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION)VALUES(8,'DIRECCION','DIRECCION','1','TOMA DECISIONES ESTRATEGICAS Y SUPERVISA LOS DEPARTAMENTOS');
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'ADMINISTRACION-GERENCIA','DEPARTAMENTO','2','COORDINA RECURSOS HUMANOS, PRESUPESTOS Y ASEGURA QUE TODO FUNCIONE',8,77);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'GESTION','SECCION','3','COORDINA LA ESTRATEGIA Y RECOLECCION DE RESULTADOS',8,78);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'RESTAURACION Y CONSERVACION PREVENTIVA','SECCION','3','PROTEGE Y RESTAURA OBRAS',8,78);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'REGISTRO Y EXPOSICIONES','SECCION','3','DOCUMENTA, GESTIONA Y COORDINA OBRAS',8,78);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'CENTRO DE INVESTIGACION Y CONOCIMIENTO','SECCION','3','FOMENTA LA INVESTIGACION ACADEMICA',8,78);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'MUSEOGRAFIA','SECCION','3','DISEÑA LA PRESENTACION VISUAL Y NARRATIVA DE LAS EXPOSICIONES',8,78);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'ACCION COMUNITARIA','SECCION','3','CONECTA CON EL PUBLICO DESARROLLANDO ACTIVIDADES DE DISTINTAS INDOLES',8,78);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'DESARROLLO','SECCION','3','BUSCA EL FINANCIAMIENTO, ALIANZAS Y PATROCINIOS',8,78);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'SERVICIOS JURIDICOS Y SECRETARIA GENERAL','SECCION','3','ATIENDE ASPECTOS LEGALES',8,78);
INSERT INTO ESTRUCTURA_ORG(ID_MUSEO,NOMBRE,TIPO,NIVEL,DESCRIPCION,ID_PADRE_MUSEO,ID_PADRE_ESTRUCTURA)VALUES(8,'INFRAESTRUCTURAS Y SERVICIOS GENERALES','SECCION','3','MANTIENE LAS INSTALACIONES INCLUIDO LA SEGURIDAD',8,78);


--Salas_exp

--Salas_exp GUIMET 
-- Salas en Arte Chino
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 40, 'DINASTÍA TANG', 'PIEZAS DE LA DINASTÍA TANG.');--1
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 40, 'CERÁMICA CHINA', 'COLECCIÓN DE CERÁMICA ANTIGUA CHINA.');--2
-- SALAS EN ARTE JAPONÉS
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 41, 'UKIYO-E', 'PINTURAS Y GRABADOS JAPONESES.');--3
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 41, 'ARTE SAMURAI', 'ARTE Y OBJETOS RELACIONADOS CON LOS SAMURÁIS.');--4
-- SALAS EN ARTE SUDESTE ASIÁTICO
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 42, 'ESCULTURA KHMER', 'ESCULTURA DE CAMBOYA Y ÉPOCA KHMER.');--5
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 42, 'ARTE TAILANDIA', 'ARTE BUDISTA DE TAILANDIA.');--6
-- SALAS EN ARTE INDIA
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 43, 'MINIATURAS MOGOLES', 'PINTURA EN MINIATURA DE LA ÉPOCA MOGOL.');--7
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 43, 'ARTE HINDÚ', 'ESCULTURA Y ARTE RELIGIOSO HINDÚ.');--8
-- SALAS EN ARTE BUDISTA
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 44, 'BUDAS GANDHARA', 'ESTATUAS DE BUDA INFLUENCIADAS POR EL ARTE GRECO-BUDISTA.');--9
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 44, 'ICONOGRAFÍA BUDISTA', 'REPRESENTACIONES Y SÍMBOLOS DEL BUDISMO.');--10
-- SALAS EN ARTE TIBETANO
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 45, 'MANDALAS', 'COLECCIÓN DE MANDALAS TIBETANOS.');--11
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 45, 'ARTE RITUAL', 'OBJETOS RITUALES USADOS EN PRÁCTICAS TIBETANAS.');--12
-- SALAS EN PANTEÓN BUDISTA
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 46, 'SALA BUDAS', 'SALÓN DE ESTATUAS BUDISTAS.');--13
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 46, 'MEDITACIÓN', 'ESPACIO DEDICADO A LA MEDITACIÓN BUDISTA.');--14
-- SALAS EN EXPO ESPECIAL
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (5, 47, 'EXPOSICIÓN TEMPORAL', 'COLECCIÓN ESPECIAL SEGÚN LA TEMPORADA.');--15


--Salas_exp Carnavalet
-- Salas en Galería Revolución
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (6, 25, 'REVOLUCIÓN', 'EXHIBICIÓN DE OBJETOS Y DOCUMENTOS DE LA REVOLUCIÓN FRANCESA.');--16
-- Salas en Salón Siglo XIX
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (6, 26, 'ARTE MOBILIARIO', 'ARTE, MOBILIARIO Y OBJETOS REPRESENTATIVOS DEL SIGLO XIX.');--17
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (6, 26, 'HISTORIA S. XIX', 'EXPOSICIÓN SOBRE LOS EVENTOS HISTÓRICOS DEL SIGLO XIX.');--18
-- Salas en Orangerie
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (6, 28, 'EXPO TEMP', 'SALA DE EXPOSICIONES TEMPORALES.');--19
-- Salas en Colección Asiática
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (6, 29, 'ARTE ORIENTAL', 'PIEZAS DE ARTE ASIÁTICO EN PARÍS.');--20
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (6, 29, 'INFLUENCIA ASIA', 'IMPACTO DEL ARTE ASIÁTICO EN LA HISTORIA PARISINA.');--21

--SALAS_EXP del Museo Nacional de Bellas Artes
--arte frances
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 52, 'ARTE FRANCES DEL SIGLO XIX', 'PINTURAS Y ESCULTURAS DE ARTISTAS FRANCESES DEL SIGLO XIX.');--22
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 52, 'ARTE FRANCES COLECCION SANTAMARINA', 'COLECCIÓN DONADA POR MERCEDES SANTAMARINA EN 1970.');--23
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 52, 'AGUSTE RODIN', 'COLECCIÓN DE ESCULTURAS DEL ESCULTOR AGUSTE RODIN.');--24
--arte europeo
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 53, 'ARTE EUROPEO DEL SIGLO XVII AL XIX', 'PINTURAS Y ESCULTURAS DE EUROPEAS DE LA COLECCIÓN GUERRICO.');--25
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 53, 'ARTE EUROPEO DEL SIGLO XII AL XVI', 'OBRAS QUE PARTEN DEL ARTE MEDIEVAL AL NEOCLASISISMO TEMPRANO.');--26
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 53, 'ARTE EUROPEO DEL SIGLO XVIII', 'OBRAS DESTACADAS DEL ROROCÓ Y DEL NEOCLASISISMO TEMPRANO.');--27
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 53, 'ARTE EUROPEO BARROCO', 'OBRAS DESTACADAS DEL BARROCO Y MANIERISMO.');--28
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 53, 'ARTE EUROPEO DEL SIGLO XV AL XVIII', 'OBRAS ENFOCADAS EN LA COLECCIÓN HIRSCH.');--29
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 53, 'ARTE PAISES BAJOS SIGLO XVII', 'OBRAS ENFOCADAS EN ARTISTAS HOLANDESES DEL SIGLO XVII.');--30
--arte argentino
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 54, 'ARTE ARGENTINO SIGLO XIX', 'PINTURAS Y ESCULTURAS DESTACADAS DE ARTISTAS ARGENTINOS.');--31
--arte colonial
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 55, 'ARTE DE LOS ANTIGUOS PUEBLOS ANDINOS', 'OBRAS DE PUEBLOS COMO LOS NAZCA,INCA,HUARI,ETC.');--32
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 55, 'ARTE COLONIAL', 'OBRAS DE ARTE SACRO Y DECORATIVO DURANTE EL PERIODO VIRREINAL.');--33
--REALISMO SOCIAL
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 58, 'ESCUELA DE LA BOCA Y REALISMO SOCIAL', 'OBRAS DE CONCEPTO SOCIAL ENTRE 1920-1945');--34
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 58, 'ARTE MODERNO DE ENTREGUERREAS', 'OBRAS ENTRE LA PRIMERA Y SEGUNDA GUERRA MUNDIAL.');--35
--MODERNISMO ENTRE SIGLOS
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 62, 'MODERNISMO ENTRE SIGLOS', 'OBRAS MODERNISTAS ENTRE 1900-1920.');--36
--EXPOSICION TEMPORARIA
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 57, 'PABELLON DE EXPOSICIONES TEMPORARIAS', 'SALA DE EXPOSICIONES TEMPORALES DE GRAN ESCALA EN PLANTA BAJA.');--37
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 59, 'SALA DE EXPOSICIONES TEMPORALES', 'SALA DE EXPOSICIONES TEMPORALES DE MENOR ESCALA EN EL PRIMER PISO.');--38
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 64, 'SALA DE EXPOSICIONES', 'SALA DE EXPOSICIONES ESPECIALES EN EL SEGUNDO PISO.');--39
--ARTE CONCRETO
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 60, 'ARTE CONCRETO Y ABSTRACCION', 'OBRAS ABSTRACTAS ENTRE 1945-1970.');--40
--ARTE LATINOAMERICANO
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 61, 'ARTE LATINOAMERICANO Y ARGENTINO', 'OBRAS DE ARTISTAS LATINOS ENTRE 1910-1945.');--41
--VANGUARDIAS RIOPLATENSES
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 63, 'VANGUARDIAS RIOPLATENSES 1910-1925', 'OBRAS DE ARTISTAS PIONEROS DE RIO DE LA PLATA.');--42
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 63, 'VANGUARDIAS RIOPLATENSES 1920-1950', 'COLECCION ESPECIFICA DE LA ARTISTA MARIA LUISA BEMBERG.');--43
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (1, 63, 'VANGUARDIAS EUROPEAS Y RIOPLATENSES 1920-1945', 'OBRAS DE ARTISTAS ARGENTINOS CON INSPIRACION EN LA VANGUARDIA EUROPEA.');--44

--SALAS_EXP MUSEO DE ARTE MODERNO DE BUENOS AIRES
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 72, 'SALA DE NOVEDADES', 'PINTURAS Y ESCULTURAS ROTATIVAS DE ARTISTAS EMERGENTES.');--45
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 73, 'SALA DE FOTOGRAFIA', 'COLECCIÓN DE OBRAS CENTRADAS EN FOTOGRAFIA Y PAISAJES.');--46
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 71, 'SALA DE EXPOSICIONES A GRAN ESCALA', 'SALA DE EXPOSICIONES TEMPORALES DE GRAN MAGNITUD.');--47
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 74, 'ARTE ARGENTINO CONTEMPORANEO', 'PINTURAS Y ESCULTURAS DE EXPOSICION PERMANENTES DE ARTISTAS ARGENTINOS.');--48
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 75, 'ARTE INTERNACIONAL CONTEMPORANEO', 'OBRAS PERMANENTES DE ARTISTAS EXTRANJEROS.');--49
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 76, 'SALA DE EXPOSICIONES A BAJA ESCALA', 'SALA DE EXPOSICIONES TEMPORALES DE MENOR MAGNITUD.');--50
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 77, 'SALA DE ARTE SOCIAL', 'OBRAS DE CONCEPTOS SOCIALES NACIONALES E INTERNACIONALES.');--51
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 78, 'SALA DE ESCULTURA CONCEPTUAL', 'COLECCIÓN DE ESCULTURAS CON CONCEPTOS NOVEDOSOS DE ARTISTAS DE RENOMBRE.');--52
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 79, 'SALA DE ARTE INMERSIVO', 'SALA DE EXPOSICIONES DE OBRAS CENTRADAS EN VIDEOARTE Y ARTE DIGITAL.');--53
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 80, 'SALA DE PROYECTOS ESPECIALES', 'OBRAS EN DESARROLLO CONJUNTO O INDIVIDUALES DE ARTISTAS CONTRASTADOS.');--54
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 81, 'SALA DE INVESTIGACIONES', 'INVESTIGACIONES Y DOCUMENTACIÓN EN CURSO SOBRE OBRAS DEL MUSEO Y SUS ARTISTAS');--55
INSERT INTO sala_exp (id_museo, id_estructura_fisica, nombre, descripcion) VALUES (2, 82, 'SALA DE EXPOSICIONES INTIMAS', 'SALA DE EXPOSICIONES TEMPORALES DE PÚBLICO REDUCIDO Y ACCESO EXCLUSIVO.');--56

--kunstpalast
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,103,'SALA DE ARTE DECORATIVO','VIDRIO, CERÁMICA Y ARTES APLICADAS (1700-1900)');--57
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,5,'SALA DE PINTURA FLAMENCA','MAESTROS FLAMENCOS SIGLOS XVI-XVII');--58
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,5,'SALA DE PINTURA BARROCA','MAESTROS DEL BARROCO SIGLOS XVI-XVIII');--59
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,6,'SALA DE EXPRESIONISMO','ARTISTAS DEL JUNGE RHINE Y BLUE REITER Y EXPRESIONISMO');--60
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,6,'SALA BAUHAUS','VANGUARDIAS: KANDINSKY, KLEE');--61
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,6,'SALA DADAÍSMO','VANGUARDIAS: HANNAH HÖCH, MAX ERNST');--62
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,6,'SALA NUEVA OBJETIVIDAD','VANGUARDIAS: OTTO DIX, GROSZ');--63
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,104,'GABINETE DE GRABADOS','ESTAMPAS Y GRABADOS (S. XV-XX)');--64
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,105,'SALA DE FOTOGRAFÍA','FOTOGRAFÍA HISTÓRICA (DESDE 1840)');--65
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(3,7,'SALA DE ESCULTURAS Y EVENTOS TEMPORALES','ESCULTURAS Y EVENTOS EN EL ATRIO CENTRAL');--66
--stadel
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,15,'SALA DE ARTE COMTEMPORANEO','ARTE CONTEMPORÁNEO (S. XX-XXI)');--67
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,106,'SALA DE ARTE CONCEPTUAL','VANGUARDIAS: BEUYS, JOSEPH KOSUTH');--68
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,12,'SALA DE ARTE ALEMAN RENACENTISTA','	PINTURA ALEMANA RENACENTISTA');--69
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,13,'SALA DE ARTE HOLANDES','PINTURA HOLANDESA S. XVII');--70
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,14,'SALA IMPRESIONISTA Y POSTIMPRESIONISTA','IMPRESIONISMO Y POSTIMPRESIONISMO');--71
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,107,'SALA DE SURREALISMO','VANGUARDIAS: DALÍ, MAX ERNST');--72
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,108,'SALA EXPRESIONISMO ABSTRACTO','VANGUARDIAS: POLLOCK, DE KOONING');--73
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,109,'SALA DE PINTURA ITALIANA','RENACIMIENTO ITALIANO');--74
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,110,'SALA DE BARROCO FLAMENCO','BARROCO FLAMENCO');--75
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,111,'GABINETE DE MANIERISMO','MANIERISMO EUROPEO');--76
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,16,'JARDIN CON ESCULTURAS','ESCULTURAS MODERNAS');--77
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,112,'SALA DE ARTE ALEMÁN SIGLO XIX','PINTURA Y ESCULTURA REALISTA Y ROMÁNTICA');--78
INSERT INTO sala_exp(id_museo,id_estructura_fisica,nombre,descripcion) VALUES(4,113,'SALA DE NEOCLASICISMO ALEMÁN','OBRAS DE MENGES, SCHILLER Y GOETHE');--79
-- MUSEO ROMANO
INSERT INTO SALA_EXP(ID_MUSEO,ID_ESTRUCTURA_FISICA,NOMBRE,DESCRIPCION)VALUES(7,96,'SALA 6','PRODUCCIONES ARTESANALES');
INSERT INTO SALA_EXP(ID_MUSEO,ID_ESTRUCTURA_FISICA,NOMBRE,DESCRIPCION)VALUES(7,96,'SALA 7','PRODUCCIONES ARTESANALES');
INSERT INTO SALA_EXP(ID_MUSEO,ID_ESTRUCTURA_FISICA,NOMBRE,DESCRIPCION)VALUES(7,97,'SALA 2','EDIFICIOS DE ESPECTACULOS PUBLICOS');
-- MUSEO CATALUNYA
INSERT INTO SALA_EXP(ID_MUSEO,ID_ESTRUCTURA_FISICA,NOMBRE,DESCRIPCION)VALUES(8,88,'SALA 31','RENACIMIENTO Y BARROCO');
INSERT INTO SALA_EXP(ID_MUSEO,ID_ESTRUCTURA_FISICA,NOMBRE,DESCRIPCION)VALUES(8,88,'SALA 38','RENACIMIENTO Y BARROCO');
INSERT INTO SALA_EXP(ID_MUSEO,ID_ESTRUCTURA_FISICA,NOMBRE,DESCRIPCION)VALUES(8,88,'SALA 33','RENACIMIENTO Y BARROCO');

--Eventos
INSERT INTO EVENTOS (id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes) VALUES (5, '30-01-2025', '08-05-2025', 'ARTE JEMER', 'EXPOSICION', 'EXPOSICIÓN DE BRONCES REALES DE ANGKOR, CON 240 OBRAS.', 12.00, 300);
INSERT INTO EVENTOS (id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes, institucion_educacional) VALUES (6, '20-04-2025', '02-06-2025', 'MACARONS MASTERCLASS', 'EVENTO', 'CLASE DE REPOSTERÍA CON UN CHEF EXPERTO EN MACARONS.', 60.00, 150, 'INSTITUTO DE COCINA DE PARÍS');
INSERT INTO EVENTOS (id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes, institucion_educacional) VALUES (6, '23-05-2024', '01-08-2024', 'TOUR GASTRONÓMICO', 'EVENTO', 'RECORRIDO VIP POR LA GASTRONOMÍA PARISINA EN LE MARAIS.', 85.00, 100, 'ACADEMIA FRANCESA DE GOURMET');
--del museo nacional de bellas artes
INSERT INTO EVENTOS (id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes, institucion_educacional) VALUES (1, '07-06-2025', '28-06-2025', 'MUSEO SECRETO', 'EXPOSICION', 'VISITA GUIADA SOBRE LAS OBRAS MENOS MOSTRADAS DEL MUSEO.', 10.00, NULL, 'UNIVERSIDAD DE BUENOS AIRES');
--del museo de arte moderno de buenos aires
INSERT INTO EVENTOS (id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes) VALUES (2, '13-06-2025', '17-06-2025', 'ARTE Y COMUNIDAD', 'EVENTO', 'REALIZACIÓN DE TALLERES SOBRE PRÁCTICAS DE ARTE CONTEMPORÁNEO.', NULL, NULL);
-- stadel museum
INSERT INTO eventos(id_museo,fecha_inicio,fecha_fin,nombre,tipo,descripcion,costo_dolares,cantidad_visitantes,institucion_educacional)VALUES(3,'22-06-2025','23-06-2025','TALLER INFANTIL','EVENTO','TALLER DE ARTE PARA NIÑOS (6-12 AÑOS)',8.50,NULL,'ESCUELA PRIMARIA KUNSTFREUNDE');
--kunstpalast
INSERT INTO eventos(id_museo,fecha_inicio,fecha_fin,nombre,tipo,descripcion,costo_dolares,cantidad_visitantes)VALUES(4,'06-06-2025','06-07-2025','GERMAN RENAISSANCE','EXPOSICION','OBRAS MAESTRAS DEL RENACIMIENTO ALEMÁN',16.00,NULL);
--MUSEO NACIONAL DE ARTE ROMANO
INSERT INTO eventos(id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes, institucion_educacional) VALUES(7,'15-07-2025','30-07-2025','ARTE ROMÁNICO','EXPOSICION','EXPOSICIÓN TEMPORAL QUE EXPLORA LA INFLUENCIA DEL MEDITERRÁNEO EN EL ARTE ROMÁNICO CATALÁN', 50.00, NULL ,'UNIVERSIDAD DE BARCELONA');
--Museo Nacional d'Art de Catalunya
INSERT INTO eventos(id_museo, fecha_inicio, fecha_fin, nombre, tipo, descripcion, costo_dolares, cantidad_visitantes, institucion_educacional) VALUES(8,'12-04-2025','15-05-2025','GLADIADORES','EXPOSICION','MUESTRA INTERACTIVA SOBRE LA VIDA Y LOS COMBATES DE LOS GLADIADORES ROMANOS', 35.75, 1800 ,'UNIVERSIDAD DE EXTREMADURA');


--HISTORICO HISTORIA MUSEO
--museo nacional de bellas artes
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(1,'01-01-1896','EL MUSEO NACIONAL DE BELLAS ARTES FUE INAUGURADO EN DICIEMBRE EN EL EDIFICIO DE LAS TIENDAS BON MARCHÉ, HOY CONOCIDO COMO GALERÍAS PACÍFICO. DESDE SU CONCEPCIÓN, EL MUSEO SE ESTABLECIÓ CON EL PROPÓSITO DE ALBERGAR ARTE INTERNACIONAL DE VARIAS ÉPOCAS Y DE FOMENTAR EL DESARROLLO DEL ARTE ARGENTINO.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(1,'01-01-1910','PARA LA ÉPOCA DEL CENTENARIO DE LA REVOLUCIÓN DE MAYO, EL MUSEO YA HABÍA ENRIQUECIDO SU COLECCIÓN CON OBRAS DE IMPORTANTES MAESTROS COMO FRANCISCO DE GOYA, JOAQUÍN SOROLLA Y BASTIDA, EDGAR DEGAS Y PIERRE-AUGUSTE RENOIR.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(1,'01-01-1911','SE INAUGURÓ LA SEGUNDA SEDE DEL MUSEO. SU UBICACIÓN FUE EL PABELLÓN ARGENTINO, UNA ESTRUCTURA QUE HABÍA SIDO UTILIZADA POR EL PAÍS EN LA EXPOSICIÓN UNIVERSAL DE PARÍS DE 1889. EN ESTA SEDE, SE EXHIBIERON ADQUISICIONES QUE AMPLIARON LA COLECCIÓN, INCLUYENDO OBRAS COMO LA NINFA SORPRENDIDA, DE ÉDOUARD MANET, Y ORILLAS DEL SENA, DE CLAUDE MONET.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(1,'01-01-1933','LA INSTITUCIÓN FUE TRASLADADA A SU SEDE ACTUAL, LA CASA DE BOMBAS DE RECOLETA, QUE HABÍA SIDO REMODELADA POR EL ARQUITECTO ALEJANDRO BUSTILLO. DURANTE ESTE PERIODO, SE INCORPORARON PIEZAS DESTACADAS A LA COLECCIÓN, TALES COMO MUJER DEL MAR, DE PAUL GAUGUIN Y LE MOULIN DE LA GALETTE, DE VINCENT VAN GOGH.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(1,'01-01-2000','DURANTE ESTE PERÍODO, EL MUSEO ACOGIÓ Y SUMÓ A SU COLECCIÓN OBRAS DE GRANDES REFERENTES DEL ARTE MODERNO INTERNACIONAL, INCLUYENDO A ARTISTAS DE LA TALLA DE PABLO PICASSO, AMEDEO MODIGLIANI, MARC CHAGALL, VASSILY KANDINSKY, PAUL KLEE, LUCIO FONTANA, JACKSON POLLOCK, MARK ROTHKO Y HENRY MOORE.');
--museo de arte moderno de buenos aires
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(2,'01-01-1956','SE CREÓ EL MUSEO DE ARTE MODERNO DE BUENOS AIRES, CON RAFAEL SQUIRRU COMO DIRECTOR. SQUIRRU CONCIBIÓ EL MAMBA COMO UN ESPACIO ESENCIAL PARA EL ARTE, LA FOTOGRAFÍA Y EL DISEÑO. SQUIRRU ORGANIZÓ LA "PRIMERA EXPOSICIÓN FLOTANTE DE CINCUENTA PINTORES ARGENTINOS", LLEVANDO OBRAS DE ARTISTAS COMO CARLOS ALONSO Y RAQUEL FORNER A 22 CIUDADES DISTINTAS.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(2,'01-01-1960','EL MAMBA SE INSTALÓ EN EL TEATRO MUNICIPAL GENERAL SAN MARTÍN. ALLÍ, INAUGURÓ LA "PRIMERA EXPOSICIÓN INTERNACIONAL DE ARTE MODERNO EN ARGENTINA", QUE REUNIÓ A DESTACADOS ARTISTAS NACIONALES E INTERNACIONALES DE LA TALLA DE JACKSON POLLOCK, LYGIA CLARK, LE CORBUSIER, ANTONI TÀPIES, CÁNDIDO PORTINARI Y WILLEM DE KOONING.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(2,'01-01-1986','EL MUSEO MODERNO COMENZÓ A FUNCIONAR EN SU EDIFICIO ACTUAL, UBICADO EN AVENIDA SAN JUAN 350, EN EL BARRIO DE SAN TELMO. ESTE EDIFICIO HABÍA SIDO ORIGINALMENTE UNA ANTIGUA TABACALERA (NOBLEZA PICCARDO), Y SU ESTRUCTURA INDUSTRIAL FUE ADAPTADA PARA ALBERGAR LAS COLECCIONES Y EXPOSICIONES DEL MUSEO.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(2,'01-01-2005','DEBIDO AL CONTINUO INCREMENTO DE SU PATRIMONIO Y A LA NECESIDAD DE ESPACIOS MÁS FLEXIBLES PARA LA REALIZACIÓN DE EXPOSICIONES DE ARTE CONTEMPORÁNEO, SE PLANTEÓ LA NECESIDAD DE UNA AMPLIACIÓN DEL MUSEO. EL PRESTIGIOSO ARQUITECTO EMILIO AMBASZ DONÓ EL PROYECTO PARA ESTE NUEVO EDIFICIO.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(2,'01-01-2010','DURANTE LA PRIMERA ETAPA DE LA REFORMA EDILICIA DEL MUSEO, SE COMPLETÓ LA FACHADA DEL NUEVO EDIFICIO, UBICADO EN LA ESQUINA DE AVENIDA SAN JUAN Y DEFENSA.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(2,'01-01-2013','EN AGOSTO, VICTORIA NOORTHOORN ASUMIÓ LA DIRECCIÓN DEL MUSEO MODERNO. DURANTE SU GESTIÓN, EL MUSEO RECIBIÓ UN FUERTE APOYO DE LA COMUNIDAD ARTÍSTICA, LO QUE SE TRADUJO EN IMPORTANTES DONACIONES QUE ENRIQUECIERON SIGNIFICATIVAMENTE SU COLECCIÓN.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(2,'01-01-2014','EL MUSEO MODERNO RECIBIÓ UNA DONACIÓN FUNDAMENTAL DE LA FUNDACIÓN AUGUSTO Y LEÓN FERRARI ARTE Y COLECCIÓN, QUE INCLUYÓ 72 OBRAS SOBRE PAPEL DE LEÓN FERRARI, UN ARTISTA EMBLEMÁTICO.');
INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo,anio,hechos) VALUES(2,'01-01-2017','EL MUSEO RECIBIÓ UNA GENEROSA DONACIÓN DE LA COLECCIÓN PATRICIA PHELPS DE CISNEROS (CPPC), QUE CONSISTIÓ EN OCHO OBRAS DE ARTISTAS CONTEMPORÁNEOS COMO ERNESTO BALLESTEROS, ALEJANDRO CORUJEIRA, MATÍAS DUVILLE, EDUARDO NAVARRO, ELISABET SÁNCHEZ Y JUDI WERTHEIN.');
--Carnavalet
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (6, '01-01-1548', 'CONSTRUCCIÓN DEL HÔTEL CARNAVALET POR JACQUES DES LIGNERIS, PRESIDENTE DEL PARLAMENTO DE PARÍS.');
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (6, '01-01-1660', 'EL ARQUITECTO FRANÇOIS MANSART REMODELA EL PALACETE, AGREGANDO NUEVAS ALAS Y ELEVANDO EL PORCHE.');
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (6, '01-01-1677', 'MADAME DE SÉVIGNÉ SE INSTALA EN EL HÔTEL CARNAVALET, DONDE VIVIRÁ HASTA SU FALLECIMIENTO EN 1696.');
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (6, '01-01-1866', 'EL AYUNTAMIENTO DE PARÍS ADQUIERE EL PALACETE PARA CONVERTIRLO EN EL MUSEO DE HISTORIA DE LA CIUDAD.');
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (6, '01-01-1989', 'SE ANEXA EL HÔTEL LE PELETIER DE SAINT-FARGEAU AL MUSEO, AMPLIANDO SUS INSTALACIONES.');
--Guimet
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (5, '01-01-1879', 'FUNDACIÓN DEL MUSEO GUIMET EN LYON POR ÉMILE ÉTIENNE GUIMET, DEDICADO AL ESTUDIO DE RELIGIONES ASIÁTICAS.');
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (5, '01-01-1885', 'EL MUSEO ES TRANSFERIDO A PARÍS Y SE INSTALA EN LA PLACE D’IÉNA.');
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (5, '01-01-1945', 'EL MUSEO GUIMET RECIBE PARTE DE LAS COLECCIONES DEL MUSEO DEL LOUVRE, CONSOLIDÁNDOSE COMO UN REFERENTE EN ARTE ASIÁTICO.');
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (5, '01-01-1996', 'SE INICIA UN VASTO PROGRAMA DE RENOVACIÓN ARQUITECTÓNICA PARA MODERNIZAR EL MUSEO.');
INSERT INTO historico_historia_museo (id_museo, anio, hechos) VALUES (5, '01-01-2001', 'REINAUGURACIÓN DEL MUSEO GUIMET TRAS SU RENOVACIÓN, CON UNA NUEVA DISPOSICIÓN DE SUS COLECCIONES.');
--kunspalast
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(3,'01-01-1904','EL KUNSTPALAST MUSEUM FUE FUNDADO EN DÜSSELDORF COMO PARTE DEL COMPLEJO KUNSTPALAST, COMBINANDO ARTE, MÚSICA Y TEATRO. SU COLECCIÓN INICIAL INCLUÍA OBRAS DE ARTISTAS LOCALES DEL RIN.');
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(3,'01-01-1926','EL MUSEO AMPLIÓ SU EDIFICIO PRINCIPAL PARA ALOJAR UNA COLECCIÓN CRECIENTE DE ARTE MODERNO, INCLUYENDO OBRAS EXPRESIONISTAS ALEMANAS.');
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(3,'02-01-1945','DURANTE LA SEGUNDA GUERRA MUNDIAL, EL EDIFICIO SUFRIÓ DAÑOS GRAVES PERO LAS OBRAS MÁS VALIOSAS HABÍAN SIDO EVACUADAS Y PROTEGIDAS.');
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(3,'01-01-2001','SE REINAUGURÓ TRAS UNA COMPLETA RENOVACIÓN, CON NUEVAS SALAS PARA ARTE CONTEMPORÁNEO Y UNA IMPORTANTE COLECCIÓN DE VIDRIO ARTÍSTICO.');
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(3,'01-01-2020','EL MUSEO CELEBRÓ SU 116 ANIVERSARIO CON UNA EXPOSICIÓN RETROSPECTIVA DE SUS OBRAS MÁS ICÓNICAS Y PROGRAMAS DIGITALES PARA PÚBLICO GLOBAL.');
--stadel
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(4,'01-01-1815','EL STÄDEL MUSEUM FUE FUNDADO POR EL COMERCIANTE JOHANN FRIEDRICH STÄDEL, DONANDO SU COLECCIÓN PRIVADA Y ESTABLECIENDO UNA ESCUELA DE ARTE ASOCIADA.');
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(4,'01-01-1878','SE INAUGURÓ EL EDIFICIO ACTUAL EN LA RIBERA DEL RÍO MAIN, CON UNA ARQUITECTURA NEORRENACENTISTA DISEÑADA PARA EXPOSICIONES MODERNAS.');
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(4,'01-01-1937','EL REGIMEN NAZI CONFISCÓ 77 OBRAS DEL MUSEO POR CONSIDERARLAS "ARTE DEGENERADO", UNA PÉRDIDA SIGNIFICATIVA PARA SU COLECCIÓN.');
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(4,'01-01-2012','SE COMPLETÓ UNA IMPORTANTE AMPLIACIÓN SUBTERRÁNEA PARA ARTE CONTEMPORÁNEO, GANANDO PREMIOS INTERNACIONALES DE DISEÑO ARQUITECTÓNICO.');
INSERT INTO historico_historia_museo(id_museo,anio,hechos)VALUES(4,'01-01-2020','EL STÄDEL LLEGÓ A 1 MILLÓN DE VISITANTES ANUALES, CONFIRMÁNDOSE COMO UNO DE LOS MUSEOS MÁS IMPORTANTES DE EUROPA.');
--MUSEO NACIONAL DE ARTE ROMANO
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (7, '01-01-1838', 'SE CREA EL MUSEO DE ANTIGÜEDADES DE MÉRIDA, PRECURSOR DEL FUTURO MUSEO NACIONAL DE ARTE ROMANO.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (7, '01-01-1910', 'EL MUSEO PASA A DEPENDER DIRECTAMENTE DEL ESTADO, FORTALECIENDO SU CARÁCTER INSTITUCIONAL.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (7, '01-01-1945', 'EL PALACIO NACIONAL, SEDE DEL MNAC, ES DECLARADO MONUMENTO HISTÓRICO-ARTÍSTICO.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (7, '01-01-1975', 'EL ARQUITECTO RAFAEL MONEO ES ELEGIDO PARA DISEÑAR LA NUEVA SEDE DEL MUSEO NACIONAL DE ARTE ROMANO.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (7, '19-09-1986', 'INAUGURACIÓN OFICIAL DEL MUSEO NACIONAL DE ARTE ROMANO EN SU EDIFICIO ACTUAL, CON PRESENCIA DE SU MAJESTAD EL REY JUAN CARLOS I.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (7, '01-01-1990', 'EL MUSEO ES DECLARADO BIEN DE INTERÉS CULTURAL (BIC) POR SU VALOR PATRIMONIAL Y ARQUITECTÓNICO.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (7, '01-01-2000', 'INCORPORACIÓN DE NUEVAS TECNOLOGÍAS PARA LA CONSERVACIÓN Y DIFUSIÓN DE SUS COLECCIONES.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (7, '01-01-2016', 'CELEBRACIÓN DEL 30 ANIVERSARIO DE LA INAUGURACIÓN DE SU SEDE ACTUAL CON EXPOSICIONES TEMPORALES Y ACTIVIDADES.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (7, '01-01-2022', 'EL MUSEO REFUERZA SU PROYECCIÓN INTERNACIONAL COMO REFERENTE EN EL ESTUDIO DEL ARTE ROMANO EN HISPANIA.');

--Museo Nacional d'Art de Catalunya
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (8, '01-01-1934', 'EL MUSEO NACIONAL DART DE CATALUNYA (MNAC) SE CREA MEDIANTE LA FUSIÓN DEL MUSEO DE ARTE MODERNO Y EL MUSEO DE ARTE DE CATALUÑA.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (8, '01-01-1942', 'EL MNAC INCORPORA LAS COLECCIONES DE LA GENERALITAT DE CATALUNYA, AMPLIANDO SU PATRIMONIO ARTÍSTICO.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (8, '01-01-1945', 'EL PALACIO NACIONAL, SEDE DEL MNAC, ES DECLARADO MONUMENTO HISTÓRICO-ARTÍSTICO.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (8, '01-01-1990', 'INICIO DE UN PROCESO DE REORGANIZACIÓN Y MODERNIZACIÓN DEL MUSEO, CON LA INCORPORACIÓN DE NUEVAS COLECCIONES.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (8, '01-01-1995', 'EL MNAC AMPLÍA SUS FONDOS CON LA INTEGRACIÓN DE LAS COLECCIONES DE LA FUNDACIÓN THYSSEN-BORNEMISZA.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (8, '01-01-2004', 'FINALIZACIÓN DE LAS OBRAS DE REMODELACIÓN DEL PALACIO NACIONAL, MEJORANDO LAS INSTALACIONES Y ESPACIOS EXPOSITIVOS.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (8, '01-01-2014', 'CELEBRACIÓN DEL 80 ANIVERSARIO DEL MNAC CON EXPOSICIONES ESPECIALES Y ACTIVIDADES CULTURALES.');
INSERT INTO historico_historia_museo (id_museo,anio,hechos) VALUES (8, '01-01-2020', 'EL MNAC ADAPTA SUS ESPACIOS POR LA PANDEMIA COVID-19, IMPLEMENTANDO PROTOCOLOS DE SEGURIDAD.');

--Colecciones
--Guimet
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (5, 2, 'CERÁMICA Y PINTURA CHINA', 'COLECCIÓN DE CERÁMICA Y PINTURAS DE LA DINASTÍA TANG Y MING', 'CERÁMICA', 1); --Sala  1
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (5, 2, 'ARTE BUDISTA', 'ARTE RELIGIOSO BUDISTA DE INDIA Y NEPAL', 'BUDISMO', 3); --Sala 10
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (5, 2, 'ARTE GRECO-BÚDICO', 'ESCULTURAS DE GANDHARA CON INFLUENCIA HELENÍSTICA', 'GRECO-BÚDICO', 4); --Sala 9
--Carnavalet 
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (6, 8, 'VESTIGIOS ARQUEOLÓGICOS', 'RESTOS ARQUEOLÓGICOS DE LA ANTIGUA LUTECIA', 'ARQUEOLOGÍA', 1); --Sala 17
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (6, 8, 'DOCUMENTOS DE LA REVOLUCIÓN', 'CARTELES, CARTAS Y OBJETOS DE LA REVOLUCIÓN FRANCESA', 'REVOLUCIÓN', 2); -- Sala 16
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (6, 8, 'MOBILIARIO HISTÓRICO', 'MUEBLES Y DECORACIONES DE DISTINTAS ÉPOCAS', 'MOBILIARIO', 4); --Sala 17
--kunstpalast
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(3,42,'COLECCIÓN TEMPORAL ACTUAL','EXPOSICIÓN TEMPORAL ACTUAL SOBRE TENDENCIAS CONTEMPORÁNEAS','TEMPORAL',1);--7
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(3,32,'COLECCIÓN DE ARTE MODERNO','OBRAS DE ARTE MODERNO Y CONTEMPORÁNEO DEL SIGLO XX','MODERNO',2);--8
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(3,32,'COLECCIÓN EXPRESIONISMO','OBRAS DEL MOVIMIENTO EXPRESIONISTA ALEMÁN','EXPRESIONISMO',3);--9
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(3,33,'COLECCIÓN PINTURA ANTIGUA','OBRAS DE PINTURA EUROPEA DE LOS SIGLOS XIV AL XVIII','ANTIGUO',4);--10
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(3,33,'COLECCIÓN ESCULTURA CLÁSICA','ESCULTURAS Y RELIEVES DESDE LA ANTIGÜEDAD HASTA EL RENACIMIENTO','CLASICO',5);--11
--stadel
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(4,45,'COLECCIÓN PINTURA ALEMANA','OBRAS MAESTRAS DE LA PINTURA ALEMANA (1300-1800)','ALEMAN',1);--12
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(4,45,'COLECCIÓN PINTURA ITALIANA','PINTURA ITALIANA DEL RENACIMIENTO Y BARROCO','ITALIANO',2);--13
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(4,46,'COLECCIÓN IMPRESIONISMO','OBRAS IMPRESIONISTAS Y POSTIMPRESIONISTAS','IMPRESIONISMO',3);--14
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(4,47,'COLECCIÓN ARTE CONTEMPORÁNEO','OBRAS DE ARTE DESDE 1945 HASTA LA ACTUALIDAD','CONTEMPORANEO',4);--15
--Museo nacional de bellas artes
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (1, 16, 'OBRAS MAESTRAS', 'OBRAS DESTACADAS DE ARTE EUROPEO', 'EUROPEO', 1);--16
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (1, 16, 'COLECCION DE ARTE ARGENTINO', 'OBRAS DE LOS MAYORES REPRESENTANTES DEL ARTE ARGENTINO','ARGENTINO', 2); --17
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (1, 16, 'ULTIMAS OBRAS INGRESADAS', 'LAS ULTIMAS OBRAS INGRESADAS AL MUSEO', 'NOVEDAD', 3);--18
--museo de arte moderno de buenos aires
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (2, 58, 'ARTE CONTEMPORANEO', 'ARTE CONTEMPORANEO ARGENTINO E INTERNACIONAL.','CONTEMPORANEO', 1); --19
INSERT INTO colecciones (id_museo, id_estructura_org, nombre, descripcion, palabra_clave, orden_recorrido) VALUES (2, 58, 'FOTOGRAFIA', 'OBRAS DE FOTOGRAFOS DE RENOMBRE', 'FOTO', 2);--20
--STADEL
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(4,46,'ARTE DEL SIGLO XIX','PINTURA Y ESCULTURA ALEMANA (1800-1900)','SIGLOXIX',5);--21
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(4,46,'ARTE NEOCLASICA Y ROMANTICA','OBRAS NEOCLÁSICAS Y ROMÁNTICAS DEL SIGLO 1800-1900','NEOCLASICO',6);--22
INSERT INTO colecciones(id_museo,id_estructura_org,nombre,descripcion,palabra_clave,orden_recorrido) VALUES(4,46,'ARTE MODERNA','OBRAS MODERNAS','MODERNO',7);--23
--MUSEO NACIONAL D'ART DE CATALUNYA
INSERT INTO COLECCIONES(ID_MUSEO,ID_ESTRUCTURA_ORG,NOMBRE,DESCRIPCION,PALABRA_CLAVE,ORDEN_RECORRIDO) VALUES (8,80,'EXPLORANDO EL ORO','ESTUDIO DE LOS MATERIALES PARA RESTAURACION DE OBRAS','RESTAURACION',1);
INSERT INTO COLECCIONES(ID_MUSEO,ID_ESTRUCTURA_ORG,NOMBRE,DESCRIPCION,PALABRA_CLAVE,ORDEN_RECORRIDO) VALUES (8,80,'MAJESTAD BATLLÓ','ESTUDIO DEL POLICROMADO DE LA MAJESTAD BATLLÓ','SIGLOXII',2);
INSERT INTO COLECCIONES(ID_MUSEO,ID_ESTRUCTURA_ORG,NOMBRE,DESCRIPCION,PALABRA_CLAVE,ORDEN_RECORRIDO) VALUES (8,80,'CONVERSION DE SAN PABLO DE JUAN BAUTISTA MAINO','RESTAURACION DE PINTURA TRAS UN INCENDIO','RESTAURACION',3);
INSERT INTO COLECCIONES(ID_MUSEO,ID_ESTRUCTURA_ORG,NOMBRE,DESCRIPCION,PALABRA_CLAVE,ORDEN_RECORRIDO) VALUES (8,81,'THYSSEN-BORNEMISZA','OBRAS COMPRADAS AL MUSEO DEL MISMO NOMBRE DE LA COLECCION EN MADRID','BARROCO',4);
--MUSEO DE ARTE ROMANO
INSERT INTO COLECCIONES(ID_MUSEO,ID_ESTRUCTURA_ORG,NOMBRE,DESCRIPCION,PALABRA_CLAVE,ORDEN_RECORRIDO) VALUES (7,75,'ARQUITECTURA Y ESCULTURA','PIEZAS QUE SIRVIERON PARA ORNAMENTAR LOS EDIFICIOS','ORNAMENTOS',1);
INSERT INTO COLECCIONES(ID_MUSEO,ID_ESTRUCTURA_ORG,NOMBRE,DESCRIPCION,PALABRA_CLAVE,ORDEN_RECORRIDO) VALUES (7,75,'PINTURAS Y MOSAICOS','MURALES ORNAMENTALES DE LA ANTIGUEDAD','MURAL',2);
INSERT INTO COLECCIONES(ID_MUSEO,ID_ESTRUCTURA_ORG,NOMBRE,DESCRIPCION,PALABRA_CLAVE,ORDEN_RECORRIDO) VALUES (7,75,'INSCRIPCIONES','ANTIGUAS INSCRIPCIONES ROMANAS','INFORMACION',3);

--col_sal
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (5, 2, 1, 5, 40, 1, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (5, 2, 2, 5, 44, 10, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (5, 2, 3, 5, 44, 9, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (6, 8, 4, 6, 26, 17, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (6, 8, 5, 6, 25, 16, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (6, 8, 6, 6, 26, 17, 1);
--museos argentinos
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (1, 16, 16, 1, 52, 22, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (1, 16, 16, 1, 53, 25, 2);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (1, 16, 16, 1, 53, 26, 3);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (1, 16, 16, 1, 53, 29, 4);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (1, 16, 17, 1, 54, 31, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (1, 16, 17, 1, 55, 32, 2);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (1, 16, 18, 1, 53, 27, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (2, 58, 19, 2, 72, 45, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (2, 58, 19, 2, 74, 48, 2);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (2, 58, 19, 2, 75, 49, 3);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (2, 58, 20, 2, 73, 46, 1);
INSERT INTO col_sal (id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fisica, id_sala, orden) VALUES (2, 58, 20, 2, 77, 51, 2);

--kunstpalast
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(3,42,7,3,7,66,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(3,32,8,3,6,60,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(3,32,8,3,6,61,2);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(3,32,8,3,6,62,3);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(3,32,8,3,6,63,4);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(3,32,9,3,6,60,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(3,33,10,3,5,58,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(3,33,10,3,5,59,2);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(3,33,11,3,7,66,1);
--stadel
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,45,12,4,12,69,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,45,13,4,109,74,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,45,13,4,110,75,2);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,46,14,4,14,71,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,47,15,4,15,67,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,46,21,4,112,78,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,46,22,4,113,79,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,46,23,4,106,68,1);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,46,23,4,107,72,2);
INSERT INTO col_sal(id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fisica,id_sala,orden) VALUES(4,46,23,4,108,73,3);

--ROMANO
INSERT INTO COL_SAL(ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_MUSEO2,ID_ESTRUCTURA_FISICA,ID_SALA,ORDEN) VALUES(7,75,27,7,97,82,1);
INSERT INTO COL_SAL(ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_MUSEO2,ID_ESTRUCTURA_FISICA,ID_SALA,ORDEN) VALUES(7,75,28,7,96,80,2);
INSERT INTO COL_SAL(ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_MUSEO2,ID_ESTRUCTURA_FISICA,ID_SALA,ORDEN) VALUES(7,75,29,7,96,80,3);

--CATALUNYA
INSERT INTO COL_SAL(ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_MUSEO2,ID_ESTRUCTURA_FISICA,ID_SALA,ORDEN) VALUES(8,80,24,8,88,83,1);
INSERT INTO COL_SAL(ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_MUSEO2,ID_ESTRUCTURA_FISICA,ID_SALA,ORDEN) VALUES(8,80,25,8,88,83,2);
INSERT INTO COL_SAL(ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_MUSEO2,ID_ESTRUCTURA_FISICA,ID_SALA,ORDEN) VALUES(8,80,26,8,88,84,3);
INSERT INTO COL_SAL(ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_MUSEO2,ID_ESTRUCTURA_FISICA,ID_SALA,ORDEN) VALUES(8,80,27,8,88,84,4);
--asignacion mensual
--museo nacional de bellas artes
INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES (5,1,56,'01-06-2025','MATUTINO');
INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES (6,1,57,'01-07-2025','VESPERTINO');
INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES (4,2,71,'01-06-2025','NOCTURNO');
--museos franceses
INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES (10, 5, 39,'01-06-2025','NOCTURNO');
INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES (7,6, 27,'01-06-2025','VESPERTINO');
INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES (8, 6, 22,'01-06-2025','NOCTURNO');
--MUSEOS ALEMANES 
INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES(11,3,5,'01-06-2025','VESPERTINO');
INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES(12,4,12,'01-06-2025','MATUTINO');
INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES(13,4,9,'01-06-2025','NOCTURNO');
--
--Historico_empleado
--museo carnavalet
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (6, 7, 6, '01-01-2018', 'DIRECTOR', NULL);
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (6, 8, 7, '15-02-2020', 'CURADOR', NULL); 
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (6, 8, 8, '10-03-2019', 'RESTAURADOR', NULL);
--museo guimet
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (5, 1, 9, '20-05-2017', 'DIRECTOR', NULL);
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (5, 2, 10, '25-06-2015', 'CURADOR', NULL);
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (5, 2, 11, '30-07-2021', 'RESTAURADOR', NULL);
--museo de arte moderno de buenos aires
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (2, 57, 2, '01-08-2013', 'DIRECTOR', NULL);
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (2, 59, 3, '17-03-2021', 'CURADOR', NULL); 
--museo nacional de bellas artes
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (1, 15, 5, '01-12-2015', 'DIRECTOR', NULL);
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (1, 20, 4, '13-09-2014', 'RESTAURADOR', NULL);

--HISTORICOS ADICIONALES MUSEOS ARGENTINOS
INSERT INTO historico_empleado (id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo, fecha_fin) VALUES (1, 17, 17, '10-10-2015', 'CURADOR', NULL);
--KUNST
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(3,30,12,'15-03-2020','DIRECTOR');
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(3,32,1,'17-04-2022','CURADOR');
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(3,33,18,'19-06-2023','CURADOR');
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(3,37,13,'17-07-2022','RESTAURADOR');
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(3,38,19,'17-08-2021','RESTAURADOR');
--STADEL 
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(4,43,14,'24-09-2019','DIRECTOR');
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(4,45,16,'17-04-2021','CURADOR');
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(4,46,20,'30-10-2018','CURADOR');
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(4,47,21,'17-07-2021','CURADOR');
INSERT INTO historico_empleado(id_museo,id_estructura_org,id_empleado,fecha_inicio,cargo) VALUES(4,49,15,'21-08-2023','RESTAURADOR');
--ROMANO
INSERT INTO HISTORICO_EMPLEADO(ID_MUSEO,ID_ESTRUCTURA_ORG,ID_EMPLEADO,FECHA_INICIO,CARGO)VALUES(7,70,24,'01-01-1985','DIRECTOR');
INSERT INTO HISTORICO_EMPLEADO(ID_MUSEO,ID_ESTRUCTURA_ORG,ID_EMPLEADO,FECHA_INICIO,CARGO)VALUES(7,73,25,'25-06-2023','ADMINISTRADOR');

INSERT INTO HISTORICO_EMPLEADO(ID_MUSEO,ID_ESTRUCTURA_ORG,ID_EMPLEADO,FECHA_INICIO,CARGO)VALUES(7,75,27,'01-01-2000','CURADOR');
--CATALUNYA
INSERT INTO HISTORICO_EMPLEADO(ID_MUSEO,ID_ESTRUCTURA_ORG,ID_EMPLEADO,FECHA_INICIO,CARGO)VALUES(8,77,22,'01-01-2013','DIRECTOR');
INSERT INTO HISTORICO_EMPLEADO(ID_MUSEO,ID_ESTRUCTURA_ORG,ID_EMPLEADO,FECHA_INICIO,CARGO)VALUES(8,77,23,'01-07-2021','ADMINISTRADOR');
INSERT INTO HISTORICO_EMPLEADO(ID_MUSEO,ID_ESTRUCTURA_ORG,ID_EMPLEADO,FECHA_INICIO,CARGO)VALUES(8,80,26,'01-05-2001','CURADOR');
--tipo-ticket
--MUSEO DE ARTE MODERNO DE BUENOS AIRES (el de bellas artes es gratuito)
INSERT INTO tipo_tickets (id_museo,fecha_inicio, fecha_fin, precio_dolares, tipo) VALUES (2,'01-04-2025',NULL,7.00,'ADULTO');
INSERT INTO tipo_tickets (id_museo,fecha_inicio, fecha_fin, precio_dolares, tipo) VALUES (2,'02-04-2025',NULL,3.00,'INFANTE');
INSERT INTO tipo_tickets (id_museo,fecha_inicio, fecha_fin, precio_dolares, tipo) VALUES (2,'03-04-2025',NULL,3.00,'ESTUDIANTE');
INSERT INTO tipo_tickets (id_museo,fecha_inicio, fecha_fin, precio_dolares, tipo) VALUES (2,'04-04-2025',NULL,3.00,'TERCERA EDAD');
--entradas guimet (solo cobra a los adultos, y el carnavalet es gratis)
INSERT INTO tipo_tickets (id_museo, fecha_inicio, fecha_fin, precio_dolares, tipo) VALUES (5, '01-01-2025', NULL, 13.00, 'ADULTO');
--kunst LOS NIÑOS ENTRAN GRATIS
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES(3,'01-01-2023','31-12-2023',15.0,'ADULTO');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,precio_dolares,tipo) VALUES(3,'01-01-2024',17.50,'ADULTO');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,precio_dolares,tipo) VALUES(3,'01-02-2023',8.00,'ESTUDIANTE');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,precio_dolares,tipo) VALUES(3,'01-06-2023',10.00,'TERCERA EDAD');
--stadel LOS VIEJOS NO SE LES COBRA Y VAN GRATIS
INSERT INTO tipo_tickets(id_museo,fecha_inicio,precio_dolares,tipo) VALUES(4,'15-03-2023',20.00,'ADULTO');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES(4,'16-03-2023','31-12-2023',5.0,'INFANTE');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,precio_dolares,tipo) VALUES(4,'01-01-2024',7.00,'INFANTE');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,precio_dolares,tipo) VALUES(4,'17-03-2023',12.00,'ESTUDIANTE');
--MUSEO NACIONAL DE ARTE ROMANO
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (7,'01-01-2023','31-12-2023',12.50,'ADULTO');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (7,'01-01-2024',null,13.00,'ADULTO');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (7,'02-01-2023','31-12-2023',6.25,'INFANTE');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (7,'02-01-2024',null,6.50,'INFANTE');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (7,'03-01-2023','31-12-2023',8.00,'ESTUDIANTE');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (7,'03-01-2024',null,8.50,'ESTUDIANTE');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (7,'04-01-2023','31-12-2023',5.00,'TERCERA EDAD');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (7,'04-01-2024',null,5.25,'TERCERA EDAD');
--MUSEO NACIONAL DART DE CATALUNYA
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (8,'15-06-2022','14-06-2023',15.00,'ADULTO');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (8,'15-06-2023',null,16.00,'ADULTO');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (8,'16-06-2022','14-06-2023',7.50,'INFANTE');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (8,'16-06-2023',null,8.00,'INFANTE');
INSERT INTO tipo_tickets(id_museo,fecha_inicio,fecha_fin,precio_dolares,tipo) VALUES (8,'17-06-2023',null,10.00,'ESTUDIANTE');

--tickets
--MUSEO DE ARTE MODERNO DE BUENOS AIRES 
INSERT INTO tickets (id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES (2,'04-06-2025 12:00:00', 7.00,'ADULTO');
INSERT INTO tickets (id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES (2,'07-06-2025 11:56:01', 3.00,'INFANTE');
INSERT INTO tickets (id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES (2,'05-06-2025 15:03:20', 3.00,'ESTUDIANTE');
INSERT INTO tickets (id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES (2,'02-06-2025 14:00:00', 3.00,'TERCERA EDAD');
--museo guimet
INSERT INTO tickets (id_museo, fecha_hora_emision, monto_dolares, tipo) VALUES (5, '05-06-2025 10:30:00', 13.00, 'ADULTO');
INSERT INTO tickets (id_museo, fecha_hora_emision, monto_dolares, tipo) VALUES (5, '05-06-2025 14:15:00', 13.00, 'ADULTO');
INSERT INTO tickets (id_museo, fecha_hora_emision, monto_dolares, tipo) VALUES (5, '06-06-2025 10:45:00', 13.00, 'ADULTO');
--KUNST
INSERT INTO tickets(id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES(3,'01-06-2025 11:45:00',17.50,'ADULTO');
INSERT INTO tickets(id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES(3,'05-06-2025 12:30:00',8.00,'ESTUDIANTE');
INSERT INTO tickets(id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES(3,'03-06-2025 15:30:00',10.00,'TERCERA EDAD');
--STADEL 
INSERT INTO tickets(id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES(4,'04-06-2025 13:30:00',20.00,'ADULTO');
INSERT INTO tickets(id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES(4,'04-06-2025 13:30:00',7.00,'INFANTE');
INSERT INTO tickets(id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES(4,'05-06-2025 14:30:00',12.00,'ESTUDIANTE');
--MUSEO NACIONAL DE ARTE ROMANO
INSERT INTO tickets (id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES (7,'25-06-2025 13:00:00', 13.00,'ADULTO');
INSERT INTO tickets (id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES (7,'30-06-2025 15:30:00', 6.50,'INFANTE');
INSERT INTO tickets (id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES (7,'05-07-2025 12:00:00', 8.50,'ESTUDIANTE');
INSERT INTO tickets (id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES (7,'10-07-2025 11:00:00', 5.25,'TERCERA EDAD');
--MUSEO NACIONAL DART DE CATALUNYA
INSERT INTO tickets(id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES(8,'06-08-2025 13:30:00',16.00,'ADULTO');
INSERT INTO tickets(id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES(8,'05-08-2025 13:30:00',8.00,'INFANTE');
INSERT INTO tickets(id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES(8,'07-08-2025 14:30:00',10.00,'ESTUDIANTE');

--HISTORICO_CIERRE
--MUSEO DE BELLAS ARTES
INSERT INTO HISTORICO_CIERRE (id_museo,id_estructura_fisica,id_sala,fecha_inicio,fecha_fin) VALUES (1,52,22,'05-06-2025',NULL);
INSERT INTO HISTORICO_CIERRE (id_museo,id_estructura_fisica,id_sala,fecha_inicio,fecha_fin) VALUES (1,52,23,'03-06-2025','10-07-2025');
--MUSEO DE ARTE MODERNO
INSERT INTO HISTORICO_CIERRE (id_museo,id_estructura_fisica,id_sala,fecha_inicio,fecha_fin) VALUES (2,73,46,'01-05-2025','04-05-2025');
INSERT INTO HISTORICO_CIERRE (id_museo,id_estructura_fisica,id_sala,fecha_inicio,fecha_fin) VALUES (2,71,47,'04-06-2025',NULL);
--museo guimet
INSERT INTO historico_cierre (id_museo, id_estructura_fisica, id_sala, fecha_inicio, fecha_fin) VALUES (5, 46, 14, '10-02-2025',NULL);
INSERT INTO historico_cierre (id_museo, id_estructura_fisica, id_sala, fecha_inicio, fecha_fin) VALUES (5, 47, 15, '15-06-2025', '30-06-2025');
--museo carnavalet
INSERT INTO historico_cierre (id_museo, id_estructura_fisica, id_sala, fecha_inicio, fecha_fin) VALUES (6, 28, 19, '01-09-2025', NULL);
INSERT INTO historico_cierre (id_museo, id_estructura_fisica, id_sala, fecha_inicio, fecha_fin) VALUES (6, 29, 21, '20-11-2025', '30-11-2025');
--MUSEO KUNSTPALAST
INSERT INTO historico_cierre(id_museo, id_estructura_fisica, id_sala, fecha_inicio, fecha_fin) VALUES(3,6,60,'27-10-2025','10-11-2025');
INSERT INTO historico_cierre(id_museo, id_estructura_fisica, id_sala, fecha_inicio, fecha_fin) VALUES(3,6,61,'27-10-2025','10-11-2025');
INSERT INTO historico_cierre(id_museo, id_estructura_fisica, id_sala, fecha_inicio, fecha_fin) VALUES(3,6,62,'27-10-2025','10-11-2025');
INSERT INTO historico_cierre(id_museo, id_estructura_fisica, id_sala, fecha_inicio, fecha_fin) VALUES(3,6,63,'27-10-2025','10-11-2025');
--STADEL MUSEUM 
INSERT INTO historico_cierre(id_museo, id_estructura_fisica, id_sala, fecha_inicio, fecha_fin) VALUES(4,15,67,'30-09-2025','15-10-2025');
INSERT INTO historico_cierre(id_museo, id_estructura_fisica, id_sala, fecha_inicio) VALUES(4,12,69,'27-10-2025');
--ROMANO 
INSERT INTO HISTORICO_CIERRE(ID_MUSEO,ID_ESTRUCTURA_FISICA,ID_SALA,FECHA_INICIO,FECHA_FIN) VALUES(7,96,80,'19-04-2024','31-01-2025');
INSERT INTO HISTORICO_CIERRE(ID_MUSEO,ID_ESTRUCTURA_FISICA,ID_SALA,FECHA_INICIO,FECHA_FIN) VALUES(7,96,81,'19-04-2024','31-01-2025');
INSERT INTO HISTORICO_CIERRE(ID_MUSEO,ID_ESTRUCTURA_FISICA,ID_SALA,FECHA_INICIO,FECHA_FIN) VALUES(7,97,82,'19-04-2024','31-01-2025');
--CATALUNYA: no tiene 
--HISTORICO_OBRA_MOV
--OBRAS DEL MUSEO DE BELLAS ARTES
INSERT INTO HISTORICO_OBRAS_MOV (id_obra,fecha_adquisicion, tipo_llegada,destacadas, id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin ,valor_monetario,orden_recorrido)
VALUES (1,'01-01-1906','COMPRADA','SI',17,1,16,16,1,53,26,null,10000,1);
INSERT INTO HISTORICO_OBRAS_MOV (id_obra,fecha_adquisicion, tipo_llegada,destacadas, id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin ,valor_monetario,orden_recorrido)
VALUES (2,'01-01-1910','DONADA','NO',4,1,16,16,1,53,26,'05-06-2025',null,NULL);
INSERT INTO HISTORICO_OBRAS_MOV (id_obra,fecha_adquisicion, tipo_llegada,destacadas, id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin ,valor_monetario,orden_recorrido)
VALUES (3,'01-01-1957','DONADA','SI',17,1,16,16,1,53,26,NULL,7000,2);
--OBRAS DEL MUSEO DE ARTE MODERNO
INSERT INTO HISTORICO_OBRAS_MOV (id_obra,fecha_adquisicion, tipo_llegada,destacadas, id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin ,valor_monetario,orden_recorrido)
VALUES (4,'01-01-1972','COMPRADA','SI',3,2,58,19,2,74,48,null,10000,1);
INSERT INTO HISTORICO_OBRAS_MOV (id_obra,fecha_adquisicion, tipo_llegada,destacadas, id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin ,valor_monetario,orden_recorrido)
VALUES (5,'01-01-1955','DONADA','NO',3,2,58,19,2,77,51,'05-06-2025',null,NULL);
INSERT INTO HISTORICO_OBRAS_MOV (id_obra,fecha_adquisicion, tipo_llegada,destacadas, id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin ,valor_monetario,orden_recorrido)
VALUES (6,'01-01-2021','COMPRADA','SI',3,2,58,19,2,74,48,NULL,9000,2);
--obras museo guimet
INSERT INTO historico_obras_mov (id_obra, fecha_adquisicion, tipo_llegada, destacadas, orden_recorrido, valor_monetario, id_emp_pro, id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fis, id_sala_expo, fecha_fin) VALUES (7, '01-01-1950', 'COMPRADA', 'NO', NULL, NULL, 10, 5, 2, 3, 5, 44, 9, NULL);
INSERT INTO historico_obras_mov (id_obra, fecha_adquisicion, tipo_llegada, destacadas, orden_recorrido, valor_monetario, id_emp_pro, id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fis, id_sala_expo, fecha_fin) VALUES (8, '01-01-1970', 'COMPRADA', 'NO', NULL, NULL, 10, 5, 2, 2, 5, 44, 10, NULL);
INSERT INTO historico_obras_mov (id_obra, fecha_adquisicion, tipo_llegada, destacadas, orden_recorrido, valor_monetario, id_emp_pro, id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fis, id_sala_expo, fecha_fin) VALUES (9, '01-01-1905', 'DONADA', 'SI', 1, NULL, 10, 5, 2, 1, 5, 40, 1, NULL);
-- obras museocarnavalet
INSERT INTO historico_obras_mov (id_obra, fecha_adquisicion, tipo_llegada, destacadas, orden_recorrido, valor_monetario, id_emp_pro, id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fis, id_sala_expo, fecha_fin) VALUES (10, '01-01-1970', 'COMPRADA', 'NO', NULL, NULL, 7, 6, 8, 6, 6, 26, 17, NULL);
INSERT INTO historico_obras_mov (id_obra, fecha_adquisicion, tipo_llegada, destacadas, orden_recorrido, valor_monetario, id_emp_pro, id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fis, id_sala_expo, fecha_fin) VALUES (11, '14-01-1907', 'DONADA', 'SI', 1, NULL, 7, 6, 8, 5, 6, 25, 16, NULL);
INSERT INTO historico_obras_mov (id_obra, fecha_adquisicion, tipo_llegada, destacadas, orden_recorrido, valor_monetario, id_emp_pro, id_museo1, id_estructura_org, id_coleccion, id_museo2, id_estructura_fis, id_sala_expo, fecha_fin) VALUES (12, '01-01-1920', 'DONADA', 'NO', NULL, NULL, 7, 6, 8, 4, 6, 26, 17, NULL);
--KUNSTPALAST
INSERT INTO historico_obras_mov(id_obra,fecha_adquisicion,tipo_llegada,destacadas,id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin,orden_recorrido,valor_monetario) VALUES(13,'15-03-1922','COMPRADA','SI',18,3,33,11,3,7,66,NULL,1,2500000);--13
INSERT INTO historico_obras_mov(id_obra,fecha_adquisicion,tipo_llegada,destacadas,id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin,orden_recorrido,valor_monetario) VALUES(14,'10-05-1955','DONADA','SI',1,3,32,8,3,6,60,NULL,2,1800000);--14
INSERT INTO historico_obras_mov(id_obra,fecha_adquisicion,tipo_llegada,destacadas,id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin,orden_recorrido,valor_monetario) VALUES(15,'22-09-1901','DONADO POR OTRO MUSEO','NO',18,3,33,11,3,7,66,NULL,NULL,750000);--15
--STADEL
INSERT INTO historico_obras_mov(id_obra,fecha_adquisicion,tipo_llegada,destacadas,id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin,orden_recorrido,valor_monetario) VALUES(16,'05-11-1895','COMPRADA','SI',20,4,46,21,4,112,78,NULL,1,3200000);--16
INSERT INTO historico_obras_mov(id_obra,fecha_adquisicion,tipo_llegada,destacadas,id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin,orden_recorrido,valor_monetario) VALUES(17,'18-02-1810','DONADA','NO',20,4,46,22,4,113,79,NULL,NULL,1200000);--17
INSERT INTO historico_obras_mov(id_obra,fecha_adquisicion,tipo_llegada,destacadas,id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin,orden_recorrido,valor_monetario) VALUES(18,'30-07-1932','COMPRADA','NO',20,4,47,15,4,15,67,NULL,NULL,950000);--18
--ROMANO 
INSERT INTO HISTORICO_OBRAS_MOV(ID_OBRA,FECHA_ADQUISICION,TIPO_LLEGADA,DESTACADAS,ID_EMP_PRO,ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_museo2,ID_ESTRUCTURA_FIS,ID_SALA_EXPO,ORDEN_RECORRIDO,VALOR_MONETARIO)VALUES(19,'01-01-1838','DONADA','SI',27,7,75,27,7,97,82,1,1744186);
INSERT INTO HISTORICO_OBRAS_MOV(ID_OBRA,FECHA_ADQUISICION,TIPO_LLEGADA,DESTACADAS,ID_EMP_PRO,ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_museo2,ID_ESTRUCTURA_FIS,ID_SALA_EXPO,ORDEN_RECORRIDO,VALOR_MONETARIO)VALUES(20,'01-01-1838','DONADA','NO',27,7,75,27,7,96,81,NULL,24096);
INSERT INTO HISTORICO_OBRAS_MOV(ID_OBRA,FECHA_ADQUISICION,TIPO_LLEGADA,DESTACADAS,ID_EMP_PRO,ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_museo2,ID_ESTRUCTURA_FIS,ID_SALA_EXPO,ORDEN_RECORRIDO,VALOR_MONETARIO)VALUES(21,'01-01-1838','DONADA','NO',27,7,75,27,7,96,81,NULL,1204819);
--CATALUNYA
INSERT INTO HISTORICO_OBRAS_MOV(ID_OBRA,FECHA_ADQUISICION,TIPO_LLEGADA,DESTACADAS,ID_EMP_PRO,ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_museo2,ID_ESTRUCTURA_FIS,ID_SALA_EXPO,ORDEN_RECORRIDO,VALOR_MONETARIO)VALUES(22,'01-01-2004','COMPRADA','NO',26,8,81,30,8,88,83,NULL,18072289);
INSERT INTO HISTORICO_OBRAS_MOV(ID_OBRA,FECHA_ADQUISICION,TIPO_LLEGADA,DESTACADAS,ID_EMP_PRO,ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_museo2,ID_ESTRUCTURA_FIS,ID_SALA_EXPO,ORDEN_RECORRIDO,VALOR_MONETARIO)VALUES(23,'01-01-1904','COMPRADA','NO',26,8,81,30,8,88,84,NULL,602409);
INSERT INTO HISTORICO_OBRAS_MOV(ID_OBRA,FECHA_ADQUISICION,TIPO_LLEGADA,DESTACADAS,ID_EMP_PRO,ID_MUSEO1,ID_ESTRUCTURA_ORG,ID_COLECCION,ID_museo2,ID_ESTRUCTURA_FIS,ID_SALA_EXPO,ORDEN_RECORRIDO,VALOR_MONETARIO)VALUES(24,'01-01-2004','COMPRADA','NO',26,8,81,30,8,88,85,NULL,36144578);

--PROGRAMA_MANTENIMIENTO
INSERT INTO PROGRAMA_MANTENIMIENTO (id_obra, idcatmuseo,actividad,frecuencia,tipo_responsable) values (1,1,'LIMPIEZA REGULAR','MENSUAL','CURADOR');
INSERT INTO PROGRAMA_MANTENIMIENTO (id_obra, idcatmuseo,actividad,frecuencia,tipo_responsable) values (3,3,'LIMPIEZA PROFUNDA','TRIMESTRAL','RESTAURADOR');
INSERT INTO PROGRAMA_MANTENIMIENTO (id_obra, idcatmuseo,actividad,frecuencia,tipo_responsable) values (6,6,'REVISION DE TEMPERATURA Y HUMEDAD','MENSUAL','CURADOR');
--mantenimiento obras francesas
INSERT INTO programa_mantenimiento (id_obra, idcatmuseo, actividad, frecuencia, tipo_responsable) VALUES (7, 7, 'LIMPIEZA SUPERFICIAL CON BROCHA SUAVE', 'SEMANAL', 'CURADOR');
INSERT INTO programa_mantenimiento (id_obra, idcatmuseo, actividad, frecuencia, tipo_responsable) VALUES (8, 8, 'REVISIÓN DE HUMEDAD Y TEMPERATURA', 'MENSUAL', 'RESTAURADOR');
INSERT INTO programa_mantenimiento (id_obra, idcatmuseo, actividad, frecuencia, tipo_responsable) VALUES (9, 9, 'TRATAMIENTO PREVENTIVO CONTRA PLAGAS', 'TRIMESTRAL', 'CURADOR');
INSERT INTO programa_mantenimiento (id_obra, idcatmuseo, actividad, frecuencia, tipo_responsable) VALUES (10, 10, 'CONSOLIDACIÓN ESTRUCTURAL DE LA BASE', 'ANUAL', 'RESTAURADOR');
INSERT INTO programa_mantenimiento (id_obra, idcatmuseo, actividad, frecuencia, tipo_responsable) VALUES (11, 11, 'INSPECCIÓN DE DESGASTE DE PINTURA', 'SEMESTRAL', 'CURADOR');
INSERT INTO programa_mantenimiento (id_obra, idcatmuseo, actividad, frecuencia, tipo_responsable) VALUES (12, 12, 'RESTAURACIÓN DE GRIETAS EN EL LIENZO', 'ANUAL', 'RESTAURADOR');
--manteniemiento de museos alemanes
INSERT INTO programa_mantenimiento(id_obra,idcatmuseo,actividad,frecuencia,tipo_responsable) VALUES(13,13,'LIMPIEZA CORRECTIVA CON BROCHA SUAVE','MENSUAL','CURADOR');--10
INSERT INTO programa_mantenimiento(id_obra,idcatmuseo,actividad,frecuencia,tipo_responsable) VALUES(14,14,'INSPECCION DEL ESTADO DEL MATERIAL','TRIMESTRAL','CURADOR');--11
INSERT INTO programa_mantenimiento(id_obra,idcatmuseo,actividad,frecuencia,tipo_responsable) VALUES(17,17,'REVISION DE LA TEMPERATURA','MENSUAL','RESTAURADOR');--12

--ROMANO
INSERT INTO PROGRAMA_MANTENIMIENTO(ID_OBRA,IDCATMUSEO,ACTIVIDAD,FRECUENCIA,TIPO_RESPONSABLE) VALUES(19,19,'LIMPIEZA CON BROCHA','SEMANAL','CURADOR');
INSERT INTO PROGRAMA_MANTENIMIENTO(ID_OBRA,IDCATMUSEO,ACTIVIDAD,FRECUENCIA,TIPO_RESPONSABLE) VALUES(20,20,'LIMPIEZA CON JABON NEUTRO','MENSUAL','CURADOR');
INSERT INTO PROGRAMA_MANTENIMIENTO(ID_OBRA,IDCATMUSEO,ACTIVIDAD,FRECUENCIA,TIPO_RESPONSABLE) VALUES(21,21,'PROTECCION CONTRA LUZ SOLAR DIRECTA','MENSUAL','CURADOR');
--CATALUNYA
INSERT INTO PROGRAMA_MANTENIMIENTO(ID_OBRA,IDCATMUSEO,ACTIVIDAD,FRECUENCIA,TIPO_RESPONSABLE) VALUES(22,22,'LIMPIEZA CON ASPIRADORA DE BAJA SUCCION','SEMANAL','CURADOR');
INSERT INTO PROGRAMA_MANTENIMIENTO(ID_OBRA,IDCATMUSEO,ACTIVIDAD,FRECUENCIA,TIPO_RESPONSABLE) VALUES(23,23,'REVISION DE TEMPERATURA','SEMANAL','CURADOR');
INSERT INTO PROGRAMA_MANTENIMIENTO(ID_OBRA,IDCATMUSEO,ACTIVIDAD,FRECUENCIA,TIPO_RESPONSABLE) VALUES(24,24,'MONTAJE SEGURO','MENSUAL','CURADOR');


--ACTIVIDAD_MANTENIMIENTO
INSERT INTO ACT_MANTENIMIENTO(id_obra,idcatmuseo,id_programa,id_empleado,fecha_inicio ,descripcion,fecha_fin) VALUES (1,1,1,17,'10-06-2025','SE ELIMINA EL POLVO SUPERFICIAL A TRAVES DE PLUMEROS SUAVES Y BROCHAS FINAS',NULL);
INSERT INTO ACT_MANTENIMIENTO(id_obra,idcatmuseo,id_programa,id_empleado,fecha_inicio ,descripcion,fecha_fin) VALUES (1,1,1,17,'10-06-2025','SE REVISA EL ENMARCADO USADO PARA EVITAR ROCES Y CAMBIOS DE HUMEDAD',NULL);
INSERT INTO ACT_MANTENIMIENTO(id_obra,idcatmuseo,id_programa,id_empleado,fecha_inicio ,descripcion,fecha_fin) VALUES (3,3,2,4,'05-06-2024','SE CORRIGEN DAÑOS EN LA OBRA, CORRIGIENDO LA POLICROMIA Y LIMPIEZA DE BARNICES OXIDADOS','05-07-2025');
INSERT INTO ACT_MANTENIMIENTO(id_obra,idcatmuseo,id_programa,id_empleado,fecha_inicio ,descripcion,fecha_fin) VALUES (6,6,3,3,'05-06-2025','SE REVISAN LAS CONDICIONES DE ALMACENAMIENTO Y EXPOSICION PARA VERIFICAR LA HUMEDAD','06-06-2025');
INSERT INTO ACT_MANTENIMIENTO(id_obra,idcatmuseo,id_programa,id_empleado,fecha_inicio ,descripcion,fecha_fin) VALUES (6,6,3,3,'05-06-2025','SE REVISAN LAS CONDICIONES DE ALMACENAMIENTO Y EXPOSICION PARA VERIFICAR LA TEMPERATURA','06-06-2025');
--obras francesas
INSERT INTO ACT_MANTENIMIENTO (id_programa, id_obra, id_empleado, idcatmuseo, fecha_inicio, descripcion, fecha_fin) VALUES (4, 7, 10, 7, '01-03-2025', 'LIMPIEZA DE ESCULTURA CON BROCHA Y AIRE COMPRIMIDO', '01-03-2025');
INSERT INTO ACT_MANTENIMIENTO (id_programa, id_obra, id_empleado, idcatmuseo, fecha_inicio, descripcion, fecha_fin) VALUES (5, 8, 11, 8, '01-06-2025', 'CALIBRACIÓN DE SISTEMAS DE TEMPERATURA Y HUMEDAD', NULL);
INSERT INTO ACT_MANTENIMIENTO (id_programa, id_obra, id_empleado, idcatmuseo, fecha_inicio, descripcion, fecha_fin) VALUES (6, 9, 10, 9, '15-01-2025', 'APLICACIÓN DE PRODUCTOS CONTRA XILÓFAGOS', '20-01-2025');
INSERT INTO ACT_MANTENIMIENTO (id_programa, id_obra, id_empleado, idcatmuseo, fecha_inicio, descripcion, fecha_fin) VALUES (7, 10, 8, 10, '10-09-2025', 'EVALUACIÓN Y REFUERZO DE LA BASE DE LA ESCULTURA', NULL);
INSERT INTO ACT_MANTENIMIENTO (id_programa, id_obra, id_empleado, idcatmuseo, fecha_inicio, descripcion, fecha_fin) VALUES (8, 11, 7, 11, '05-02-2025', 'CORRECCIÓN DE DESGASTE EN LA PINTURA', '10-02-2025');
INSERT INTO ACT_MANTENIMIENTO (id_programa, id_obra, id_empleado, idcatmuseo, fecha_inicio, descripcion, fecha_fin) VALUES (9, 12, 8, 12, '20-08-2025', 'RELLENO Y REESTRUCTURACIÓN DE GRIETAS EN EL LIENZO', '01-09-2025');
--OBRAS DE MUSEOS ALEMANES 
INSERT INTO ACT_MANTENIMIENTO(id_programa,id_obra,id_empleado,idcatmuseo,fecha_inicio,descripcion,fecha_fin) VALUES(10,13,18,13,'06-06-2025','LIMPIEZA DE LA ESCULTURA CON BROCHA SUAVE',NULL);
INSERT INTO ACT_MANTENIMIENTO(id_programa,id_obra,id_empleado,idcatmuseo,fecha_inicio,descripcion,fecha_fin) VALUES(11,14,1,14,'15-06-2025','INSPECCION DEL MATERIAL DE LA ESCULTURA POR POSIBLE DEFECTO','17-06-2025');
INSERT INTO ACT_MANTENIMIENTO(id_programa,id_obra,id_empleado,idcatmuseo,fecha_inicio,descripcion,fecha_fin) VALUES(11,14,1,14,'18-06-2025','INSPECCION DE LOS MATERIALES DE LA ESCULTURA PARA FUTUROS MANTENIMIENTOS',NULL);
INSERT INTO ACT_MANTENIMIENTO(id_programa,id_obra,id_empleado,idcatmuseo,fecha_inicio,descripcion,fecha_fin) VALUES(12,17,15,17,'19-06-2025','INSPECCION DE LOS MATERIALES DE LA ESCULTURA PARA FUTUROS MANTENIMIENTOS',NULL);

--ROMANO
INSERT INTO ACT_MANTENIMIENTO(ID_PROGRAMA,ID_OBRA,ID_EMPLEADO,IDCATMUSEO,FECHA_INICIO,DESCRIPCION) VALUES(13,19,27,19,'01-01-2025','LIMPIEZA DE LA ESCULTURA SOLO CON BROCHA, SIN QUIMICOS');
INSERT INTO ACT_MANTENIMIENTO(ID_PROGRAMA,ID_OBRA,ID_EMPLEADO,IDCATMUSEO,FECHA_INICIO,DESCRIPCION) VALUES(14,20,27,20,'01-02-2025','LIMPIEZA CON AGUA DESTILADA Y JABON NEUTRO PARA NO DEGRADAR LA OBRA');
INSERT INTO ACT_MANTENIMIENTO(ID_PROGRAMA,ID_OBRA,ID_EMPLEADO,IDCATMUSEO,FECHA_INICIO,DESCRIPCION) VALUES(15,21,27,21,'01-03-2025','VERIFICACION DE QUE A LA OBRA NO LE DE LUZ DEL SOL');
--CATALUNYA
INSERT INTO ACT_MANTENIMIENTO(ID_PROGRAMA,ID_OBRA,ID_EMPLEADO,IDCATMUSEO,FECHA_INICIO,DESCRIPCION) VALUES(16,22,26,22,'15-01-2025','ELIMINACION DE POLVO CON ASPIRADORA');
INSERT INTO ACT_MANTENIMIENTO(ID_PROGRAMA,ID_OBRA,ID_EMPLEADO,IDCATMUSEO,FECHA_INICIO,DESCRIPCION) VALUES(17,23,26,23,'16-02-2025','COMPROBACIÓN DE LA TEMPERATURA PARA EVITAR DAÑOS');
INSERT INTO ACT_MANTENIMIENTO(ID_PROGRAMA,ID_OBRA,ID_EMPLEADO,IDCATMUSEO,FECHA_INICIO,DESCRIPCION) VALUES(18,24,26,24,'28-01-2025','COLOCACION Y AJUSTE DEL SOPORTE DE LA OBRA');