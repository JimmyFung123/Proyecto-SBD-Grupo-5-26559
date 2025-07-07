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

--Funcion para terminar eventos
SELECT evento_terminado(5,200);

--Funcion para calcular el ingreso de un evento en concreto
SELECT calcular_cantidad_ganada(1);

--Funcion para actualizar historicos de empleados
CALL actualizar_historico_empleado(2,57,2,'DIRECTOR','17-06-2025');
CALL actualizar_historico_empleado(2,59,3,'CURADOR',CURRENT_DATE);
CALL actualizar_historico_empleado(5,1,9,'CURADOR',CURRENT_DATE);
CALL actualizar_historico_empleado(7,70,24,'RESTAURADOR','18-06-2025');

--Insert de tickets (cambiar la hora a una que no pertenezca al museo, el precio o el tipo a alguno no registrado en tipo_tickets caeran en el trigger)
INSERT INTO tickets (id_museo,fecha_hora_emision,monto_dolares,tipo) VALUES (2,'04-06-2025 12:00:00', 7.00,'ADULTO');

--insert para mostrar el historial de movilidad 
INSERT INTO HISTORICO_OBRAS_MOV (id_obra,fecha_adquisicion, tipo_llegada,destacadas, id_emp_pro,id_museo1,id_estructura_org,id_coleccion,id_museo2,id_estructura_fis,id_sala_expo,fecha_fin ,valor_monetario,orden_recorrido)
VALUES (2,'06-10-2025','DONADA','NO',4,1,16,16,1,53,26,null,null,NULL);

--funcion para asignar turnos a los empleados de mantenimiento y vigilancia
CALL ASIGNAR_TURNO (1,5,56,'MATUTINO','02-06-2025'); --este deberia dar error porque ya existe una asignacion para ese mes
CALL ASIGNAR_TURNO (1,5,56,'MATUTINO','02-08-2025'); --este deberia funcionar
CALL ASIGNAR_TURNO (1,5,48,'MATUTINO','02-09-2025'); --este deberia dar error porque la estructura no es un area

CALL generar_ticket (2, 'ADULTO', 35); --debería generar 35 tickets de tipo adulto en el museo nacional de bellas artes


--FUNCIONES TERCERA ENTREGA: MUSEOS CON ID 1 Y 6 NO INGRESAN POR TICKETS Y APARTE DE 5 6 Y 8 NO HAY MUSEOS CON EVENTOC CONCLUIDOS


--funcion para calcular los ingresos TOTALES anuales 
SELECT * FROM calcular_ingresos_totales_anuales(5,2025); --no hay otros tickets registrados que no sean de este año, sin embargo probe registrando un tipoticket de hace años para probar y funciona, pero solo para este museo

--funcion para calcular los ingresos TOTALES semestrales
select * from calcular_ingresos_totales_semestrales(5,2025,1);--se puede probar ingresando un nuevo evento de hace mas de 6 meses, este deberia notarse en el anual pero no en el 

--funcion para calcular los ingresos por eventos totales
select * from calcular_ingresos_eventos_totales(8); --se puede probar con el museo 5,6 y 8, los demas tienen eventos no concluidos

--funcion para calcular los ingresos por TICKETS totales
select * from calcular_ingresos_tickets_totales(4);