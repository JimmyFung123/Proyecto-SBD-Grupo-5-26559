import {Router} from 'express';
import {pool} from '../database_connection/connection_Postgresql.js';

const router = Router();

router.get('/buscarMuseo', async (req,res) =>{
    console.log("me imprimo");
    const museo= req.query.museo;
    const {rows} = await pool.query("select id from museos where nombre = $1",[museo]) 
    return res.json(rows[0].id);
})

router
export default router;

