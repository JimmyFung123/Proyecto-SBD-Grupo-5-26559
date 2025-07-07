--DIRECTOR
CREATE ROLE DIRECTOR;
GRANT CONNECT ON DATABASE "ProyectoBD" TO DIRECTOR;
GRANT SELECT ON EMPLEADO_PROFESIONAL TO DIRECTOR;
GRANT SELECT ON EMPLEADO_MANT_VIG TO DIRECTOR;
GRANT SELECT ON lugar_geografico TO DIRECTOR;
GRANT SELECT,UPDATE ON museos TO DIRECTOR; 
GRANT SELECT ON EVENTOS TO DIRECTOR; 
GRANT SELECT ON tickets TO DIRECTOR; 
GRANT SELECT ON tipo_tickets TO DIRECTOR; 
GRANT SELECT,UPDATE ON dia_horario TO DIRECTOR; 
GRANT INSERT,SELECT,UPDATE,DELETE ON historico_historia_museo TO DIRECTOR; 
GRANT SELECT,UPDATE ON estructura_fisica TO DIRECTOR; 
GRANT SELECT ON sala_exp TO DIRECTOR; 
GRANT SELECT,USAGE ON SEQUENCE id_estructura_org_secuencia TO DIRECTOR;
GRANT INSERT,SELECT,UPDATE ON estructura_org TO DIRECTOR; 
GRANT SELECT ON colecciones TO DIRECTOR; 
GRANT SELECT ON historico_cierre TO DIRECTOR; 
GRANT SELECT ON historico_empleado TO DIRECTOR; 
GRANT SELECT ON ASIGNACION_MENSUAL TO DIRECTOR; 
GRANT SELECT ON COL_SAL TO DIRECTOR;
GRANT SELECT ON obras TO DIRECTOR;
GRANT SELECT ON historico_obras_mov TO DIRECTOR; 
GRANT SELECT ON artistas TO DIRECTOR;
GRANT SELECT ON art_ob TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_ingresos_tickets_anuales(NUMERIC(1,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_ingresos_tickets_semestrales(NUMERIC(1,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_ingresos_tickets_totales(NUMERIC(1,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_ingresos_eventos_totales(NUMERIC(1,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_ingresos_totales_anuales(NUMERIC(1,0), NUMERIC(4,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_ingresos_totales_semestrales(NUMERIC(1,0), NUMERIC(4,0), NUMERIC(1,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calculo_de_tiempo_de_trabajo(NUMERIC(4,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_edad_de_empleado(NUMERIC(4,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_volumen_visitas(NUMERIC(1,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_promedio_empleados(NUMERIC(1)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_ranking_mundial() TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_ranking_nacional(numeric(4,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION calcular_cantidad_ganada(NUMERIC(4,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_MUSEO(NUMERIC(1,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_ARTISTA(numeric(4,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_EMPLEADO(NUMERIC(4,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_COLECCION(NUMERIC(3,0), NUMERIC(1,0), NUMERIC(3,0)) TO DIRECTOR;
GRANT EXECUTE ON FUNCTION buscar_por_zona (NUMERIC(4,0),NUMERIC(4,0)) TO DIRECTOR;

CREATE USER DIRECTOR1 WITH PASSWORD 'director1';
GRANT DIRECTOR TO DIRECTOR1;

--RESTAURADOR
CREATE ROLE RESTAURADOR;
GRANT CONNECT ON DATABASE "ProyectoBD" TO RESTAURADOR;
GRANT SELECT ON museos TO RESTAURADOR;
GRANT SELECT ON obras TO RESTAURADOR;
GRANT SELECT ON historico_obras_mov TO RESTAURADOR;
GRANT SELECT ON artistas TO RESTAURADOR;
GRANT SELECT ON art_ob TO RESTAURADOR;
GRANT SELECT ON lugar_geografico TO RESTAURADOR;
GRANT SELECT ON EMPLEADO_PROFESIONAL TO RESTAURADOR;
GRANT SELECT ON FORMACION_PROFESIONAL TO RESTAURADOR;
GRANT SELECT ON historico_empleado TO RESTAURADOR;
GRANT SELECT ON estructura_org TO RESTAURADOR;
GRANT SELECT ON estructura_fisica TO RESTAURADOR;
GRANT SELECT ON sala_exp TO RESTAURADOR;
GRANT SELECT ON colecciones TO RESTAURADOR;
GRANT SELECT ON COL_SAL TO RESTAURADOR;
GRANT SELECT ON programa_mantenimiento TO RESTAURADOR;
GRANT SELECT,UPDATE ON ACT_MANTENIMIENTO TO RESTAURADOR;
GRANT SELECT ON eventos TO RESTAURADOR;
GRANT SELECT ON vista_obras_formulario_artista TO RESTAURADOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_MUSEO(NUMERIC(1,0)) TO RESTAURADOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_ARTISTA(numeric(4,0)) TO RESTAURADOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_EMPLEADO(NUMERIC(4,0)) TO RESTAURADOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_COLECCION(NUMERIC(3,0), NUMERIC(1,0), NUMERIC(3,0)) TO RESTAURADOR;
GRANT EXECUTE ON FUNCTION buscar_por_zona (NUMERIC(4,0),NUMERIC(4,0)) TO RESTAURADOR;

CREATE USER RESTAURADOR1 WITH PASSWORD 'restaurador1';
GRANT RESTAURADOR TO RESTAURADOR1;

--CURADOR
CREATE ROLE CURADOR;
GRANT CONNECT ON DATABASE "ProyectoBD" TO CURADOR;
GRANT SELECT ON museos TO CURADOR;
GRANT USAGE ON SEQUENCE idcatmuseo_secuencia TO CURADOR;
GRANT SELECT,UPDATE,INSERT ON HISTORICO_OBRAS_MOV TO CURADOR;
GRANT USAGE ON SEQUENCE id_obras_secuencia TO CURADOR;
GRANT SELECT,UPDATE,DELETE,INSERT ON OBRAS TO CURADOR;
GRANT USAGE ON SEQUENCE id_artistas_secuencia TO CURADOR;
GRANT SELECT,UPDATE,INSERT ON ARTISTAS TO CURADOR;
GRANT SELECT,UPDATE,DELETE,INSERT ON ART_OB TO CURADOR;
GRANT USAGE ON SEQUENCE id_lugar_geografico_secuencia TO CURADOR;
GRANT SELECT,UPDATE,INSERT ON lugar_geografico TO CURADOR;
GRANT SELECT ON EMPLEADO_PROFESIONAL TO CURADOR;
GRANT USAGE ON SEQUENCE id_colecciones_secuencia TO CURADOR;
GRANT SELECT,INSERT,UPDATE,DELETE ON COLECCIONES TO CURADOR;
GRANT SELECT,INSERT,UPDATE,DELETE ON COL_SAL TO CURADOR;
GRANT SELECT ON SALA_EXP TO CURADOR;
GRANT USAGE ON SEQUENCE id_programa_mantenimiento_secuencia TO CURADOR;
GRANT SELECT,INSERT,UPDATE ON programa_mantenimiento TO CURADOR;
GRANT USAGE ON SEQUENCE id_act_mantenimiento_secuencia TO CURADOR;
GRANT SELECT,INSERT,UPDATE,DELETE ON ACT_MANTENIMIENTO TO CURADOR;
GRANT SELECT ON estructura_fisica TO CURADOR;
GRANT SELECT ON vista_obras_formulario_artista TO CURADOR;
GRANT SELECT ON HISTORICO_EMPLEADO TO CURADOR;
GRANT SELECT ON FORMACION_PROFESIONAL TO CURADOR;
GRANT SELECT ON estructura_org TO CURADOR;
GRANT SELECT ON eventos TO CURADOR;
GRANT EXECUTE ON PROCEDURE public.movimientosobra (IN tipooperacion character varying, IN idobra numeric, IN fechaadquisicionnueva date, IN tipollegar character varying, IN destacada character varying, IN idemppro numeric, IN idmuseo1 numeric, IN idestructuraorg numeric, IN idcoleccion numeric, IN idmuseo2 numeric, IN idestructurafisica numeric, IN idsalaexp numeric, IN fechafinnueva date, IN ordenrecorrido numeric, IN valormonetario numeric) TO CURADOR;
GRANT EXECUTE ON FUNCTION buscar_por_zona (idMuseo NUMERIC(4,0),idZona NUMERIC(4,0)) TO CURADOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_COLECCION(idColeccion NUMERIC(3,0), idMuseo NUMERIC(1,0), id_estruct_org NUMERIC(3,0)) TO CURADOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_EMPLEADO(idEmpleado NUMERIC(4,0)) TO CURADOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_ARTISTA(idArtista numeric(4,0)) TO CURADOR;
GRANT EXECUTE ON FUNCTION BUSCAR_OBRAS_POR_MUSEO(idMuseo NUMERIC(1,0)) TO CURADOR;

CREATE USER CURADOR1 WITH PASSWORD 'curador1';
GRANT CURADOR TO CURADOR1;



--Empleado mant_vig
CREATE ROLE empleados_mant_vig;
GRANT CONNECT ON DATABASE "ProyectoBD" TO empleados_mant_vig;
GRANT SELECT ON EMPLEADO_MANT_VIG, ASIGNACION_MENSUAL, estructura_fisica, museos, historico_cierre, sala_exp TO empleados_mant_vig;
CREATE USER emp_mant_vig1 WITH PASSWORD 'emp_mant_vig1';
GRANT empleados_mant_vig TO emp_mant_vig1;


--admin rh
create role admin_rh;
grant connect on database "ProyectoBD" to admin_rh;
grant select, insert, delete, update on empleado_profesional to admin_rh;
grant select, insert, delete, update on formacion_profesional to admin_rh;
grant select, insert, delete, update on historico_empleado to admin_rh;
grant select on estructura_org to admin_rh;
grant select on estructura_fisica to admin_rh;
grant select on museos to admin_rh;
grant select, insert, delete, update on e_i to admin_rh;
grant select, insert, delete, update on empleado_mant_vig to admin_rh;
grant select, insert, delete, update on asignacion_mensual to admin_rh;
grant select on act_mantenimiento to admin_rh;
grant select on programa_mantenimiento to admin_rh;
grant select on historico_obras_mov to admin_rh;
grant select, insert, delete, update on idiomas to admin_rh;
grant select, usage on sequence id_empleado_profesional_secuencia to admin_rh;
grant select, usage on sequence id_formacion_profesional_secuencia to admin_rh;
grant select, usage on sequence id_empleado_mant_vig_secuencia to admin_rh;
grant execute on function calcular_promedio_empleados(numeric(1,0)) to admin_rh;
grant execute on function calcular_edad_de_empleado(NUMERIC(4,0)) to admin_rh;
grant execute on function calculo_de_tiempo_de_trabajo(NUMERIC(4,0)) to admin_rh;
GRANT EXECUTE ON PROCEDURE actualizar_historico_empleado(NUMERIC (1,0), NUMERIC(4,0), NUMERIC(4,0), VARCHAR, DATE) TO admin_rh;
GRANT EXECUTE ON PROCEDURE ASIGNAR_TURNO (NUMERIC(4,0),NUMERIC (4,0), NUMERIC (5,0), VARCHAR (10), DATE) TO admin_rh;
CREATE USER administrador1 WITH PASSWORD 'administrador1';
GRANT admin_rh TO administrador1;