import pg from 'pg';
const {Pool} = pg;

export const pool = new Pool({
    host:'localhost', 
    port:'5432', //puerto del servidor de la base de datos
    database:'ProyectoBD', //nombre de la base de datos
    user:'postgres', //usuarios permitidos para acceder a la base de datos
    password:'Jp30871276!' //contraseña del usuario
})