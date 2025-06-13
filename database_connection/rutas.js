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

router.get('/buscarArtistasMuseo', async (req,res) =>{
    console.log("me imprimo");
    const museo= req.query.museo;
    const artistas= await pool.query("SELECT a.id, a.p_nombre, a.s_nombre, a.p_apellido, a.s_apellido, apodo from artistas a, art_ob ao, historico_obras_mov h WHERE a.id = ao.id_artista AND ao.id_obra = h.id_obra AND h.id_museo1 = $1 AND h.fecha_fin IS NULL;",[museo]);
    return res.json(artistas.rows);
})

router.get('/buscarColecciones', async (req,res) =>{
    console.log("me imprimo");
    const museo= req.query.museo;
    const colecciones= await pool.query("select id, nombre FROM colecciones where id_museo = $1",[museo]);
    return res.json(colecciones.rows);
})
//Se llama primero a buscarCOL_SAL
//Con lo que devuelve llamas a bucarSalas
// Y obtienes las salas y toda su primary key
router.get('/buscarCol_SAL', async (req,res) =>{
    console.log("me imprimo");
    const museo= req.query.museo;
    const coleccion= req.query.coleccion;
    const salas= await pool.query("select  s.nombre,s.id FROM COL_SAL colsal, sala_exp s WHERE colsal.id_museo1 = $1 AND colsal.id_coleccion = $2 AND s.id=colsal.id_sala",[museo, coleccion]);
    return res.json(salas.rows);
})

router.get('/buscarEmpleados', async (req,res) =>{
    console.log("me imprimo para buscar empleados");
    const museo= req.query.museo;
    const empleados= await pool.query("select  emp.id, hist.cargo,emp.primer_nombre || ' ' ||COALESCE(emp.segundo_nombre, '') || ' ' ||emp.primer_apellido || ' ' ||emp.segundo_apellido AS nombre FROM HISTORICO_EMPLEADO hist, EMPLEADO_profesional emp WHERE hist.id_museo = $1 AND fecha_fin IS NULL AND emp.id=hist.id_empleado",[museo]);
    return res.json(empleados.rows);
})

router.get('/buscarDatosArtistas', async (req,res) =>{
    console.log("me imprimo");
    const artista = req.query.artista;
    const artistaDatos= await pool.query("select p_nombre, s_nombre, p_apellido, s_apellido, apodo, nacimiento, deceso, id_lugar from artistas a WHERE a.id = $1",[artista]);
    return res.json(artistaDatos.rows);
})

router.get('/buscarViewObras', async (req,res) =>{
    console.log("me imprimo");
    const artista = req.query.artista;
    const obras= await pool.query("SELECT obra, tipo, descripcion, museo FROM vista_obras_formulario_artista WHERE id_artista = $1", [artista]);
    return res.json(obras.rows);
})
//momento recursivo
router.get('/buscarLugar', async (req,res) =>{
    console.log("me imprimo");
    const artistaLugar = req.query.artista;
    const lugares= await pool.query("SELECT lg1.nombre AS lugar, lg2.nombre AS padre_1, lg3.nombre AS padre_2 FROM lugar_geografico lg1 LEFT JOIN lugar_geografico lg2 ON lg1.id_padre = lg2.id LEFT JOIN lugar_geografico lg3 ON lg2.id_padre = lg3.id WHERE lg1.id = $1;", [artistaLugar]);
    console.log("Datos de lugar obtenidos:", lugares.rows);
    return res.json(lugares.rows);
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
                if(enviarSQL.rowCount === 0){
                    return res.status(404).json({message:"idioma no encontrado"});
                }else{
                    idIdioma = enviarSQL.rows[0].id 
                }
                console.log(idIdioma);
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
        if(continente ==="" || continente === null){
            console.log("no hay continente");
            await pool.query("INSERT INTO artistas(p_nombre,s_nombre,p_apellido,s_apellido,apodo,nacimiento,deceso) VALUES ($1,$2,$3,$4,$5,$6,$7)",[p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento]);
            return res.status(200).json({message:"Artista agregado con exito"});
        }else{
            console.log("hay continente");
            // Buscar país
            let recibirSQL = await pool.query("SELECT l.id FROM lugar_geografico l WHERE l.nombre = $1 and l.tipo = $2 and l.continente = $3 ORDER BY l.id desc",[pais,"P",continente]);
            if(recibirSQL.rowCount === 0){
                let enviarSQL = await pool.query("INSERT INTO lugar_geografico(nombre,tipo,continente) VALUES ($1,$2,$3) RETURNING id",[pais,"P",continente]);
                idLugarPadre = enviarSQL.rows[0].id;
            }else{
                idLugarPadre = recibirSQL.rows[0].id; 
            }
            // Estado
            if(estado === ""){
                console.log("no hay estado");
                await pool.query("INSERT INTO artistas(p_nombre,s_nombre,p_apellido,s_apellido,apodo,nacimiento,deceso,id_lugar) VALUES ($1,$2,$3,$4,$5,$6,$7,$8)",[p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,idLugarPadre]);
                return res.status(200).json({message:"Artista agregado con exito"});
            }else{
                console.log("hay estado");
                recibirSQL = await pool.query("SELECT l.id FROM lugar_geografico l WHERE l.nombre = $1 and l.tipo = $2 and l.id_padre = $3 ORDER BY l.id desc",[estado,"EST",idLugarPadre]);	
                if(recibirSQL.rowCount === 0){
                    let enviarSQL = await pool.query("INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ($1,$2,$3) RETURNING id",[estado,"EST",idLugarPadre]);
                    idLugarPadre = enviarSQL.rows[0].id;
                }else{
                    idLugarPadre = recibirSQL.rows[0].id; 
                }
            }
            // Ciudad
            if(ciudad === ""){
                console.log("no hay ciudad");
                await pool.query("INSERT INTO artistas(p_nombre,s_nombre,p_apellido,s_apellido,apodo,nacimiento,deceso,id_lugar) VALUES ($1,$2,$3,$4,$5,$6,$7,$8)",[p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,idLugarPadre]);
                return res.status(200).json({message:"Artista agregado con exito"});
            }else{
                console.log("hay ciudad");
                recibirSQL = await pool.query("SELECT l.id FROM lugar_geografico l WHERE l.nombre = $1 and l.tipo = $2 and l.id_padre = $3 ORDER BY l.id desc",[ciudad,"CIU",idLugarPadre]);	
                if(recibirSQL.rowCount === 0){
                    let enviarSQL = await pool.query("INSERT INTO lugar_geografico(nombre,tipo,id_padre) VALUES ($1,$2,$3) RETURNING id",[ciudad,"CIU",idLugarPadre]);
                    idLugarPadre = enviarSQL.rows[0].id;
                }else{
                    idLugarPadre = recibirSQL.rows[0].id; 
                }
                await pool.query("INSERT INTO artistas(p_nombre,s_nombre,p_apellido,s_apellido,apodo,nacimiento,deceso,id_lugar) VALUES ($1,$2,$3,$4,$5,$6,$7,$8)",[p_nombre,s_nombre,p_apellido,s_apellido,apodo,fechaNacimiento,fechaFallecimiento,idLugarPadre]);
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

router.post('/enviarObra', async (req, res) => {
    console.log("Ingresare la obra");
    console.log(req.body);
    const {nombre_obra ,tematica,periodo,dimensiones,fecha,descripcion_estilo,descripcion_materiales,valor_obra ,tipo ,tipoLlegada,destacada, artistas,coleccion,sala,empleado,museo } = req.body;
    try{
        await pool.query("INSERT INTO OBRAS(nombre,fecha_elaboracion, tipo, tematica, periodo, descrip_mov_art_est, descrip_material,tamano) VALUES ($1,$2,$3,$4,$5,$6,$7,$8)",[nombre_obra,fecha,tipo,tematica,periodo,descripcion_estilo,descripcion_materiales,dimensiones]);
        console.log("guarde la obra");
        const obra= await pool.query("SELECT id FROM obras WHERE nombre = $1 AND fecha_elaboracion=$2",[nombre_obra,fecha]);
        if (obra.rowCount===0)
            return res.status(400).json({message:"La obra no se encontro"});
        const obraId = obra.rows[0].id;
        console.log("encontre la obra ", obraId);

        const estructuraOrg= await pool.query("SELECT id_estructura_org FROM COLECCIONES WHERE id = $1",[coleccion]);
        if (estructuraOrg.rowCount===0)
            return res.status(400).json({message:"La estructura organizacional no se encontro"});
        const estructuraOrgId = estructuraOrg.rows[0].id_estructura_org;
         console.log("encontre la estructura_org ", estructuraOrgId);

        const estructuraFis= await pool.query("SELECT id_estructura_fisica FROM SALA_EXP WHERE id = $1",[sala]);
        if (estructuraFis.rowCount===0)
            return res.status(400).json({message:"La estructura fisica no se encontro"});
        const estructuraFisId = estructuraFis.rows[0].id_estructura_fisica;
        console.log("encontre la estructura_fis", estructuraFisId);
        console.log(artistas);
        if (artistas.length != 0) {
            for (let i=0;i<artistas.length;i++)
            {
                await pool.query("INSERT INTO ART_OB (id_artista,id_obra) VALUES ($1,$2);",[artistas[i],obraId]);
            }
            console.log("guarde los art_ob");
        }
        console.log("casi abro el historico");
        await pool.query("INSERT INTO historico_obras_mov (id_obra, fecha_adquisicion, tipo_llegada, destacadas, orden_recorrido, valor_monetario, id_emp_pro, id_museo1, id_estructura_org, id_coleccion, id_mueso2, id_estructura_fis, id_sala_expo, fecha_fin) VALUES ($1, CURRENT_DATE ,$2,$3,NULL ,$4 ,$5 ,$6 ,$7 ,$8 ,$9 ,$10 ,$11,NULL );",[obraId,tipoLlegada,destacada,valor_obra,empleado,museo,estructuraOrgId,coleccion,museo,estructuraFisId,sala]);
        console.log("abro el historico");
        return res.status(200).json({message:"Obra agregada con exito"});
    }
    catch(error){
        console.log(error);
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

router.get('/buscarObrasDestacadas', async (req,res) =>{
    console.log("me imprimo para buscar Obras destacadas");
    const museo=req.query.museo;
    const obrasDestacadas= await pool.query("select o.nombre NOMBRE_OBRA, hist.orden_recorrido, s.nombre NOMBRE_SALA FROM obras o, historico_obras_mov hist, sala_exp s WHERE hist.id_museo1=$1 AND hist.destacadas='SI' AND hist.fecha_fin IS NULL AND orden_recorrido IS NOT NULL AND o.id=hist.id_obra AND s.id=hist.id_sala_expo ORDER BY hist.orden_recorrido;",[museo]);
    console.log(obrasDestacadas.rows);
    return res.json(obrasDestacadas.rows);
});

router.get('/obtenerobras', async (req,res)=>{
    const eleccion = req.query.eleccion;
    const idMuseo = req.query.museo;
    console.log(eleccion);
    console.log(idMuseo);
    try{
        if(eleccion == "OBRAS"){
            const obtenerSQL = pool.query("select o.id, o.nombre, h.fecha_adquisicion, h.fecha_fin from historico_obras_mov h left join obras o on o.id = h.id_obra left join museos m on h.id_museo1 = m.id where m.id = $1 and h.fecha_fin is null order by o.nombre, h.fecha_fin",[idMuseo]);
    
            console.log((await obtenerSQL).rows);
    
            const arrayDeObras = (await obtenerSQL).rows;
    
            return res.json(arrayDeObras);
        }else if(eleccion == "PINTURA"){
            const obtenerSQL = pool.query("select o.id, o.nombre, h.fecha_adquisicion,h.fecha_fin from historico_obras_mov h left join obras o on o.id = h.id_obra left join museos m on h.id_museo1 = m.id where m.id = $1 and o.tipo = 'PINTURA' and h.fecha_fin is null order by h.fecha_adquisicion asc, h.fecha_fin",[idMuseo]);
    
            console.log((await obtenerSQL).rows);
    
            const arrayDeObras = (await obtenerSQL).rows;

            return res.json(arrayDeObras);
        }else if(eleccion == "ESCULTURA"){

            const obtenerSQL = pool.query("select o.id, o.nombre, h.fecha_adquisicion,h.fecha_fin from historico_obras_mov h left join obras o on o.id = h.id_obra left join museos m on h.id_museo1 = m.id where m.id = $1 and o.tipo = 'ESCULTURA' and h.fecha_fin is null order by h.fecha_adquisicion asc, h.fecha_fin",[idMuseo]);
    
            console.log((await obtenerSQL).rows);
    
            const arrayDeObras = (await obtenerSQL).rows;
    
            return res.json(arrayDeObras);
        }

    }catch{
        console.log("hubo un error al consultar");
    }
});

router.post("/obtenerDatosDeObraFicha",async (req,res)=>{
    const {idMuseo,idObra} = req.body;
    console.log(idObra);
    console.log(idMuseo);
    try{
        let consultarSQL = pool.query("select m.nombre as nombreMuseo,o.tipo,o.nombre as nombreObra,art.p_nombre ,art.s_nombre,art.p_apellido,art.s_apellido, art.apodo , TO_CHAR(o.fecha_elaboracion,'YYYY') as fecha_elaboracion, o.tematica, o.periodo, o.tamano, o.descrip_mov_art_est, o.descrip_material,TO_CHAR(h.fecha_adquisicion,'DD-MM-YYYY') as fecha_adquisicion,TO_CHAR(h.fecha_fin,'DD-MM-YYYY') as fecha_fin, h.tipo_llegada from historico_obras_mov h left join obras o on o.id = h.id_obra left join museos m on h.id_museo1 = m.id left join art_ob a on a.id_obra = o.id  left join artistas art on art.id = a.id_artista where m.id = $1 and o.id = $2 order by h.fecha_adquisicion asc, h.fecha_fin",[idMuseo,idObra]);

        const obraProcesado = (await consultarSQL).rows;

        let historialDeLlegada = [];

        let historialDeSalida = [];

        let historialDeTipoLlegada = [];

        for(let i=0;i<obraProcesado.length;i++){
            historialDeLlegada.push(obraProcesado[i].fecha_adquisicion);
            historialDeSalida.push(obraProcesado[i].fecha_fin);
            historialDeTipoLlegada.push(obraProcesado[i].tipo_llegada);
        }

        let nombreArtistaCompleto;

        console.log(obraProcesado);

        if(!obraProcesado[0].p_nombre && !obraProcesado[0].s_nombre && !obraProcesado[0].p_apellido && !obraProcesado[0].s_apellido && !obraProcesado[0].apodo){
            nombreArtistaCompleto = "DESCONOCIDO";
        }else{
            nombreArtistaCompleto = `${obraProcesado[0].p_nombre || ''} ${obraProcesado[0].s_nombre || ''} ${obraProcesado[0].p_apellido || ''} ${obraProcesado[0].s_apellido || ''} ${obraProcesado[0].apodo ? `"${obraProcesado[0].apodo}"` : ''}`
        }

        let arrayObraReportada = [];

        arrayObraReportada.push({nombreMuseo:obraProcesado[0].nombremuseo, tipo:obraProcesado[0].tipo, nombreObra:obraProcesado[0].nombreobra, nombreCompleto:nombreArtistaCompleto, fechaElaboracion: obraProcesado[0].fecha_elaboracion, tematica: obraProcesado[0].tematica, periodo: obraProcesado[0].periodo, tamano: obraProcesado[0].tamano, movEstilo: obraProcesado[0].descrip_mov_art_est, material: obraProcesado[0].descrip_material, fechasLlegadas: historialDeLlegada, fechasSalidas: historialDeSalida, tiposLlegadas: historialDeTipoLlegada});

        console.log(arrayObraReportada);
    
        return res.json(arrayObraReportada);
    }catch{
        console.log("hubo un error")
    }
});


router.get('/buscarColeccionesOrdenadas', async (req,res) =>{
    console.log("me imprimo para buscar colecciones");
    const museo=req.query.museo;
    const colecciones= await pool.query("select id, nombre, orden_recorrido from colecciones where id_museo=$1 ORDER BY orden_recorrido;",[museo]);
    console.log(colecciones.rows);
    return res.json(colecciones.rows);
})

router.get('/buscarSalasXColeccion', async (req,res) =>{
    console.log("me imprimo para buscar salas de exposicion ordenadas");
    const museo=req.query.museo;
    const coleccion=req.query.coleccion;
    const colecciones= await pool.query("select  s.nombre,colsal.orden FROM COL_SAL colsal, sala_exp s WHERE colsal.id_museo1 =$1 AND colsal.id_coleccion = $2 AND s.id=colsal.id_sala ORDER BY colsal.orden",[museo,coleccion]);
    console.log(colecciones.rows);
    return res.json(colecciones.rows);
})

export default router;

