import express from 'express';//Importa la dependencia de express
import cors from 'cors'//Importa la dependencia de cors
import rutas from './rutas.js'//Importa las rutas de la aplicación
const app = express(); 

app.use(express.json())//linea de codigo que permite convertir los datos en arreglos tipo JSON
app.use(cors());//linea de codigo para habilitar el CORS policy
app.use(rutas);

app.listen(4000);//Puerto del servidor entre los formularios y la base de datos es en el puerto 4000
console.log("Server listening on port 4000")