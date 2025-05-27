import pg from 'pg';
const {Pool} = pg;

export const pool = new Pool({
    host:'localhost', 
    port:'', //puerto del servidor de la base de datos
    database:'', //nombre de la base de datos
    user:'', //usuarios permitidos para acceder a la base de datos
    password:'' //contraseña del usuario
})