import {Router} from 'express';
import {pool} from '../database_connection/connection_Postgresql.js';

const router = Router();

router.get('/buscarMuseo', async (req,res) =>{
    console.log("me imprimo");
    const museo= req.query.museo;
    const {rows} = await pool.query("select id from museos where nombre = $1",[museo]) 
    return res.json(rows[0].id);
})

router.get('/buscarArtistas', async (req,res) =>{
    console.log("me imprimo");
    const artistas= await pool.query("select id, p_nombre, s_nombre, p_apellido, s_apellido, apodo from artistas");
    return res.json(artistas.rows);
})

router.get('/buscarColecciones', async (req,res) =>{
    console.log("me imprimo");
    const colecciones= await pool.query("select id, id_estructura_org, nombre FROM colecciones where id_museo = $1",[museo]);
    return res.json(colecciones.rows);
})
//Se llama primero a buscarCOL_SAL
//Con lo que devuelve llamas a bucarSalas
// Y obtienes las salas y toda su primary key
router.get('/buscarCol_SAL', async (req,res) =>{
    console.log("me imprimo");
    const {museo, estructura_org, coleccion} = req.body;
    const salas= await pool.query("select id_museo2, id_estructura_fisica, id_sala FROM COL_SAL WHERE id_museo1 = $1 AND id_estructura_org = $2 AND id_coleccion = $3",[museo, estructura_org, coleccion]);
    return res.json(salas.rows);
})

router.get('/buscarSalas', async (req,res) =>{
    console.log("me imprimo");
    const {museo, estructura_fisica, id} = req.body;
    const salas= await pool.query("select id_museo, id_estructura_fisica, id, nombre FROM sala_exp WHERE id_museo = $1 AND id_estructura_fisica = $2 AND id = $3",[museo, estructura_fisica, id]);
    return res.json(salas.rows);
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
    try{
        if(cargo == "CURADOR" || cargo == "DIRECTOR" || cargo == "RESTAURADOR" || cargo == "ADMINISTRADOR"){
            let enviarSQL = await pool.query("INSERT INTO EMPLEADO_PROFESIONAL(doc_identidad,primer_nombre,primer_apellido,segundo_apellido,nacimiento,numerotlf,segundo_nombre) VALUES ($1,$2,$3,$4,$5,$6,$7)",[docIdentidad,primerNombre,primerApellido,segundoApellido,fechaNacimiento,numberTef,segundoNombre]);

            enviarSQL = await pool.query("SELECT e.id FROM EMPLEADO_PROFESIONAL e WHERE (e.primer_nombre = $1 and e.primer_apellido = $2 and e.segundo_apellido = $3) ORDER BY e.id desc",[primerNombre,primerApellido,segundoApellido]);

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

            enviarSQL = await pool.query("SELECT e.id FROM empleado_mant_vig e WHERE e.nombre = $1 and e.apellido = $2 ORDER BY e.id desc",[primerNombre,primerApellido]);

            let idEmpleado = null;

            if(enviarSQL.rowCount === 0){
                return res.status(404).json({message:"empleado no encontrado"});
            }else{
                idEmpleado = enviarSQL.rows[0].id;
            }

            enviarSQL = await pool.query("INSERT INTO ASIGNACION_MENSUAL(id_empleado,id_museo,id_estructura_fisica,mes_anio,turno) VALUES($1,$2,$3,$4,$5)",[idEmpleado,idMuseo,idDepartamento,fechaTrabajo,jornada]);
            return res.status(200).json({message:"Empleado agregado con exito"});
        }

    }catch(error){
        console.error("Error: ",error)
        if (error.code === '23505') { 
            const verificarExistencia = async (campo, valor) => {
                try {
                    const resultado = await pool.query(
                        `SELECT 1 FROM empleado_profesional WHERE ${campo} = $1`,
                        [valor]
                    );
                    return resultado.rowCount > 0;
                } catch (err) {
                    console.error("Error al verificar existencia:", err);
                    return false;
                }
            };
        
            const match = error.detail?.match(/Key \((.*?)\)=\((.*?)\) already exists/) || 
                         error.detail?.match(/Llave \((.*?)\)=\((.*?)\) ya existe/);
            
            let campo = 'doc_identidad'; // Campo por defecto
            let valor = docIdentidad;
        
            if (match) {
                campo = match[1];
                valor = match[2] || valor;
                
                // Verificación en base de datos
                const existe = await verificarExistencia(campo, valor);
                if (!existe) {
                    console.error("Conflicto de unicidad fantasma:", {
                        campo,
                        valor,
                        errorDetail: error.detail
                    });
                    return res.status(500).json({
                        success: false,
                        error: "Error inesperado de validación. Por favor reintente."
                    });
                }
            }
        
            const nombresCampos = {
                doc_identidad: "documento de identidad",
                email: "correo electrónico"
            };
        
            return res.status(400).json({
                success: false,
                error: `El ${nombresCampos[campo] || campo} ${valor} ya está registrado`,
                campoConflictivo: campo,
                valorConflictivo: valor,
                codigoError: "DOCUMENTO_DUPLICADO"
            });
        } else if (error.code === '23503') { // Código para "foreign_key_violation"
            const match = error.detail?.match(/Key \((.*?)\)=\((.*?)\) is not present in table "(.*?)"/);
            const [campo, valor, tabla] = match?.slice(1) ?? []; 
            
            const mensaje = tabla && campo 
                ? `El valor '${valor}' en el campo ${campo} no existe en la tabla ${tabla}`
                : 'Referencia inválida (registro relacionado no encontrado)';
        
            return res.status(400).json({
                success: false,
                error: mensaje,
                detalle: {
                    campoViolado: campo,
                    valorRechazado: valor,
                    tablaReferenciada: tabla
                }
            });

        } else if (error.code === '23502') {
            const campo = error.column || 'campo desconocido';
            return res.status(400).json({
                success: false,
                error: `El campo '${campo}' es obligatorio`
            });
        }
        else {
            // Otros errores
            res.status(500).json({ 
                success: false, 
                error: "Error en el servidor" 
            });
        }
    }
});

router.post('/enviarArtista', async (req, res) => {
    console.log("me imprimo");
    console.log(req.body);
    const {p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,continente,pais,estado,ciudad} = req.body;
    let idLugarPadre = 0;
    try{
        if(continente ===""){
            enviarSQL = await pool.query("INSERT INTO artistas(p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento) VALUES ($1,$2,$3,$4,$5,$6,$7)",[p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento]);
            return res.status(200).json({message:"Artista agregado con exito"});
        }else{
            let recibirSQL = await pool.query("SELECT l.id FROM lugar_geografico l WHERE (l.nombre = $1 and l.tipo = $2 ORDER BY l.id desc",[pais,"P",continente]);
            //reviso si el pais ya existe
            //si no existe lo inserto y tomo su id
            if(recibirSQL.rowCount === 0){
                enviarSQL = await pool.query("INSERT INTO lugar_geografico(nombre,tipo,continente) VALUES ($1,$2,$3)",[pais,"P",continente]);
                recibirSQL = await pool.query("SELECT l.id FROM lugar_geografico l WHERE (l.nombre = $1 and l.tipo = $2 ORDER BY l.id desc",[pais,"P",continente]);
                idLugarPadre = enviarSQL.rows[0].id;
            }else{
                idLugarPadre = recibirSQL.rows[0].id; 
            }
            //si no ingresó estado, inserto directamente
            //si ingresó uno, reviso si ya existe el estado,
            //si no existe lo inserto
            if(estado === ""){
                enviarSQL = await pool.query("INSERT INTO artistas(p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,idLugarPadre) VALUES ($1,$2,$3,$4,$5,$6,$7,$8)",[p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,idLugarPadre]);
                return res.status(200).json({message:"Artista agregado con exito"});
            }else{
                recibirSQL = await pool.query("SELECT l.id FROM lugar_geografico l WHERE (l.nombre = $1 and l.tipo = $2 and id_padre = $3 ORDER BY l.id desc",[pais,"EST",idLugarPadre]);	
                if(recibirSQL.rowCount === 0){
                    enviarSQL = await pool.query("INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ($1,$2,$3)",[pais,"EST",idLugarPadre]);
                    recibirSQL = await pool.query("SELECT l.id FROM lugar_geografico l WHERE (l.nombre = $1 and l.tipo = $2 and id_padre = $3 ORDER BY l.id desc",[pais,"EST",idLugarPadre]);
                    idLugarPadre = enviarSQL.rows[0].id;
                }else{
                    idLugarPadre = recibirSQL.rows[0].id; 
                }
            }
            //si no ingresó ciudad, inserto directamente
            //si ingresó uno, reviso si ya existe el estado,
            //si no existe lo inserto
            if(ciudad === ""){
                enviarSQL = await pool.query("INSERT INTO artistas(p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,idLugarPadre) VALUES ($1,$2,$3,$4,$5,$6,$7,$8)",[p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,idLugarPadre]);
                return res.status(200).json({message:"Artista agregado con exito"});
            }else{
                recibirSQL = await pool.query("SELECT l.id FROM lugar_geografico l WHERE (l.nombre = $1 and l.tipo = $2 and id_padre = $3 ORDER BY l.id desc",[pais,"CIU",idLugarPadre]);	
                if(recibirSQL.rowCount === 0){
                    enviarSQL = await pool.query("INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ($1,$2,$3)",[pais,"CIU",idLugarPadre]);
                    recibirSQL = await pool.query("SELECT l.id FROM lugar_geografico l WHERE (l.nombre = $1 and l.tipo = $2 and id_padre = $3 ORDER BY l.id desc",[pais,"CIU",idLugarPadre]);
                    idLugarPadre = enviarSQL.rows[0].id;
                }else{
                    idLugarPadre = recibirSQL.rows[0].id; 
                }
                enviarSQL = await pool.query("INSERT INTO artistas(p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,idLugarPadre) VALUES ($1,$2,$3,$4,$5,$6,$7,$8)",[p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,idLugarPadre]);
                return res.status(200).json({message:"Artista agregado con exito"});
            }
        }
    }catch(error){
        if (error.code === '23503') { // Código para "foreign_key_violation"
            const match = error.detail?.match(/Key \((.*?)\)=\((.*?)\) is not present in table "(.*?)"/);
            const [campo, valor, tabla] = match?.slice(1) ?? []; 
            
            const mensaje = tabla && campo 
                ? `El valor '${valor}' en el campo ${campo} no existe en la tabla ${tabla}`
                : 'Referencia inválida (registro relacionado no encontrado)';
        
            return res.status(400).json({
                success: false,
                error: mensaje,
                detalle: {
                    campoViolado: campo,
                    valorRechazado: valor,
                    tablaReferenciada: tabla
                }
            });
        } else if (error.code === '23502') {
            const campo = error.column || 'campo desconocido';
            return res.status(400).json({
                success: false,
                error: `El campo '${campo}' es obligatorio`
            });
        }
        else {
            // Otros errores
            res.status(500).json({ 
                success: false, 
                error: "Error en el servidor" 
            });
        }
    }
});

export default router;

