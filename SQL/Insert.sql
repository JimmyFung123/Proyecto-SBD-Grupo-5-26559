INSERT INTO lugar_geografico (nombre, tipo,continente) VALUES ('ARGENTINA','P','AM');
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('CIUDAD AUTONOMA','EST','1');
INSERT INTO lugar_geografico (nombre, tipo, id_padre) VALUES ('BUENOS AIRES','CIU','2');

INSERT INTO MUSEOS (nombre, tipo_institucion,fecha_fundacion, mision, id_lugar) VALUES ('MUSEO NACIONAL DE BELLAS ARTES','PUBLICA','16-07-1895','La misión principal del MNBA se centra en la conservación, exhibición, investigación y difusión del arte y conocimiento cultural.',3);
INSERT INTO MUSEOS (nombre, tipo_institucion,fecha_fundacion, mision, id_lugar) VALUES ('MUSEO DE ARTE MODERNO DE BUENOS AIRES','PUBLICA','11-04-1956','El MAMBA busca ser un centro de referencia para el arte de nuestro tiempo, impulsando la experimentación, el diálogo y el acceso a las prácticas artísticas más relevantes.',3);