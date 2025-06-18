--funcion de calculo de ingresos por TICKETS en cualquier momento
select * from calcular_ingresos_tickets(5, '04-06-2025'); -- (id del museo , fecha de partida para el calculo de los tickets)

--funcion de calculo de ingresos por EVENTOS en cualquier momento
select * from calcular_ingresos_eventos(6, '23-05-2024'); --(id del museo , fecha de partida para el calculo de los eventos)

--funcion de calculo de ingresos por TOTALES en cualquier momento
select * from calcular_ingresos_totales(5, '20-05-2024');--(id del museo, fecha de partida para el calculo de los eventos)

--Función para el cálculo del tiempo de trabajo de un empleado en el museo
select * from calculo_de_tiempo_de_trabajo(2); --(id del empleado)

--Función para el cálculo de la edad de un empleado
select * from calcular_edad_de_empleado(2); --(id del empleado)

--Función para buscar las obras por museo
select * from BUSCAR_OBRAS_POR_MUSEO(2); --(id del museo)

--Función para buscar las obras por artista
select * from BUSCAR_OBRAS_POR_ARTISTA(3); --(id del artista)

--Función para buscar las obras por Empleado
select * from BUSCAR_OBRAS_POR_EMPLEADO(20); --(id del empleado)

--Función para buscar las obras por Colección
select * from BUSCAR_OBRAS_POR_COLECCION(19,2,58); --(id de la coleccion, id del museo, id de la estructura organizacional)

--Función para buscar las obras por Estructura física
select * from buscar_por_zona (5,44); --(id del museo, id de la estructura fisica)

--Función para calcular el volumen de visitas
select * from calcular_volumen_visitas(5); --(id del museo)

--Función para calcular el promedio de tiempo de trabajo de los empleados en el museo
select * from calcular_promedio_empleados(3); --(id del museo)

--Función para calcular el ranking de todos los museos
select * from calcular_ranking_mundial();

--Función para calcular el ranking de los museos de un país
select * from calcular_ranking_nacional(1); --(id del pais)

--Función para agregar eventos o exposiciones
SELECT * from planificar_eventos_exposiciones(
4::NUMERIC(4,0), --id del museo
'2025-06-18'::DATE, --fecha de inicio del evento
'2025-06-30'::DATE, --fecha fin del museo
'AUSTRIA VII'::VARCHAR(20), --nombre del evento
'EVENTO'::VARCHAR(10), --tipo del evento EXPOSICION - EVENTO
'COLECCION DE ARTE AUSTRIACO DEL SIGLO'::VARCHAR(100), --descripcion del evento
null::NUMERIC(4,2), --costo dolares del evento
null::VARCHAR(30) --institucion educacional del evento
);