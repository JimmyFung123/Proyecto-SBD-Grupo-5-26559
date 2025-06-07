import {Router} from 'express';
import {pool} from '../database_connection/connection_Postgresql.js';

const router = Router();

router.get('/buscarMuseo', async (req,res) =>{
    console.log("me imprimo");
    const museo= req.query.museo;
    const {rows} = await pool.query("select id from museos where nombre = $1",[museo]) 
    return res.json(rows[0].id);
})

router.post('/actualizarHistoriaMuseo', async (req, res) => {
    try {
        console.log("apareci");
        const { id, fecha, descripcion } = req.body;
        const enviarHistorico = await pool.query(
            "INSERT INTO HISTORICO_HISTORIA_MUSEO (id_museo, anio, hechos) VALUES ($1, $2, $3) RETURNING *",
            [id, fecha, descripcion]
        );
        return res.json(enviarHistorico.rows[0]);
    } catch (error) {
        console.error("Error en la inserción:", error);

        // Verificar si el error es por clave foránea duplicada
        if (error.code === '23505') { // Código de error de duplicación en PostgreSQL
            return res.status(409).json({ error: "Error: ID de museo ya existe. Clave duplicada." });
        } 
        return res.status(500).json({ error: "Error interno del servidor" });
    }
});

router.get('/conseguirDepartamentos',async (req,res)=>{
    try{
        const rol = req.query.rol;
        const idmuseo = req.query.museo;
        console.log(idmuseo);
        console.log(rol);
        if(rol == "DIRECTOR"){
            const departamentos = await pool.query("SELECT e.id,e.nombre,e.tipo FROM estructura_org e WHERE e.id_museo=$1 and e.tipo = $2;",[idmuseo,'DIRECCION']);
            console.log(departamentos.rows);
            return res.json(departamentos.rows);
        }else if(rol == "CURADOR"){
            const departamentos = await pool.query("SELECT e.id,e.nombre,e.tipo FROM estructura_org e LEFT JOIN estructura_org hijo ON hijo.id_padre_museo = e.id_museo AND hijo.id_padre_estructura = e.id  WHERE hijo.id IS NULL AND e.id_museo = $1 ",[idmuseo]);
            console.log(departamentos.rows);
            return res.json(departamentos.rows);
        }else if(rol == "RESTAURADOR"){
            const departamentos = await pool.query("SELECT e.id,e.nombre,e.tipo FROM estructura_org e LEFT JOIN estructura_org hijo ON hijo.id_padre_museo = e.id_museo AND hijo.id_padre_estructura = e.id  WHERE hijo.id IS NULL AND e.id_museo = $1 ",[idmuseo]);
            console.log(departamentos.rows);
            return res.json(departamentos.rows);
        }else if(rol == "ADMINISTRADOR"){
            const departamentos = await pool.query("SELECT e.id,e.nombre,e.tipo FROM estructura_org e LEFT JOIN estructura_org hijo ON hijo.id_padre_museo = e.id_museo AND hijo.id_padre_estructura = e.id  WHERE hijo.id IS NULL AND e.id_museo = $1 ",[idmuseo]);
            console.log(departamentos.rows);
            return res.json(departamentos.rows);
        }else if(rol == "VIGILANCIA"){
            const departamentos = await pool.query("SELECT m.id,e.id,e.nombre,e.tipo FROM museos m,estructura_fisica e  WHERE  m.id = e.id_padre_museo and m.id = $1",[idmuseo]);
            console.log(departamentos.rows);
            return res.json(departamentos.rows);
        }else if(rol == "MANTENIMIENTO"){
            const departamentos = await pool.query("SELECT m.id,e.id,e.nombre,e.tipo FROM museos m,estructura_fisica e  WHERE  m.id = e.id_padre_museo and m.id = $1",[idmuseo]);
            console.log(departamentos.rows);
            return res.json(departamentos.rows);
        }
        
    }catch(error){
        console.log("hubo un error en captar los datos")
    }
});

router.post('/enviarEmpleado',async (req,res)=>{
    console.log('me imprimo');
    console.log(req.body);
    const {primerNombre,segundoNombre,primerApellido,segundoApellido,fechaNacimiento,numberTef,jornada,idiomas,docIdentidad,cargo,idDepartamento,fechaTrabajo,titulo,descripcion,fechaGraduacion,idMuseo} = req.body;
    if(cargo == "CURADOR" || cargo == "DIRECTOR" || cargo == "RESTAURADOR" || cargo == "ADMINISTRADOR"){
        let enviarSQL = await pool.query("INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf,segundo_nombre) VALUES ($1,$2,$3,$4,$5,$6,$7)",[docIdentidad,primerNombre,primerApellido,segundoApellido,fechaNacimiento,numberTef,segundoNombre]);

        enviarSQL = await pool.query("SELECT e.id FROM EMPLEADO_PROFESIONAL e WHERE e.primer_nombre = $1",[primerNombre]);

        let idEmpleado = null;

        if(enviarSQL.rowCount === 0){
            return res.status(404).json({message:"empleado no encontrado"});
        }else{
            idEmpleado = enviarSQL.rows[0].id 
        }

        enviarSQL = await pool.query("INSERT INTO FORMACION_PROFESIONAL(id_empleado,titulo,fecha,descripcion_esp) VALUES ($1,$2,$3,$4)",[idEmpleado,titulo,fechaGraduacion,descripcion]);

        let idIdioma = null;

        for(let i=0;i<idiomas.length;i++){
            enviarSQL = await pool.query("SELECT i.id FROM IDIOMAS i WHERE i.nombre = $1",[idiomas[i]]);
            console.log(idIdioma);
            if(enviarSQL.rowCount === 0){
                return res.status(404).json({message:"idioma no encontrado"});
            }else{
                idIdioma = enviarSQL.rows[0].id 
            }

            enviarSQL = await pool.query("INSERT INTO E_I(id_empleado,id_idioma) VALUES($1,$2)",[idEmpleado,idIdioma]);
        }

        enviarSQL = await pool.query("INSERT INTO historico_empleado(id_museo, id_estructura_org, id_empleado, fecha_inicio, cargo) VALUES($1,$2,$3,$4,$5)",[idMuseo,idDepartamento,idEmpleado,fechaTrabajo,cargo]); 
        return res.status(200).json({message:"Empleado agregado con exito"});
    }else{
        let enviarSQL = await pool.query("INSERT INTO empleado_mant_vig(doc_identidad, nombre, apellido, tipo) VALUES($1,$2,$3,$4)",[docIdentidad,primerNombre,primerApellido,cargo]);

        enviarSQL = await pool.query("SELECT e.id FROM empleado_mant_vig e WHERE e.nombre = $1",[primerNombre]);

        let idEmpleado = null;

        if(enviarSQL.rowCount === 0){
            return res.status(404).json({message:"empleado no encontrado"});
        }else{
            idEmpleado = enviarSQL.rows[0].id;
        }

        enviarSQL = await pool.query("INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES($1,$2,$3,$4,$5)",[idEmpleado,idMuseo,idDepartamento,fechaTrabajo,jornada]);
        return res.status(200).json({message:"Empleado agregado con exito"});
    }
});

export default router;

