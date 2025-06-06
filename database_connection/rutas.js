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

export default router;

