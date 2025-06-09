let idMuseo = null;
document.addEventListener("DOMContentLoaded",()=>{
    idMuseo = localStorage.getItem("idMuseo");
    if(idMuseo){
        console.log(idMuseo);
    }else{
        console.log("no encontrado");
    }
});
const botonConfirmar = document.getElementById("btn-registrar");
botonConfirmar.addEventListener("click", async function(event) {
    event.preventDefault();
    registrarObra();
});

const radiosTipo = document.getElementsByName("tipo-obra");
const radiosLlegada = document.getElementsByName("tipo-llegada");
const radiosDestacada = document.getElementsByName("obra-destacada");
let TipoSeleccionado = null;
let LlegadaSeleccionada = null;
let DestacadaSeleccionada = null;

let arrayArtistas = null;

Array.from(radiosTipo).forEach(radio => {
    radio.addEventListener("change", detectarTipo);
});

Array.from(radiosLlegada).forEach(radio =>{
    radio.addEventListener("change", detectarLlegada);
});

Array.from(radiosDestacada).forEach(radio =>{
    radio.addEventListener("change", detectarDestacada);
});

/*Hice 3 funciones distintas porque se ponía raro el js
Pero, realmente se puede hacer una sola 
Todas hacen lo mismo, detectar el valor del radio seleccionado*/ 

function detectarDestacada(){
    for (const radio of radiosDestacada) {
        if (radio.checked) {
            DestacadaSeleccionada = radio.value;
            break;
        }
    }
}
function detectarTipo() {
    for (const radio of radiosTipo) {
        if (radio.checked) {
            TipoSeleccionado = radio.value;
            break;
        }
    }
}
function detectarLlegada() {
    for (const radio of radiosLlegada) {
        if (radio.checked) {
            LlegadaSeleccionada = radio.value;
            break;
        }
    }
}


async function registrarObra() {
    let campos = {};

    let nombre_obra = document.getElementById("nombre-obra").value.trim();

    if (nombre_obra !== "") {
        campos.nombre_obra = nombre_obra.toUpperCase();
    } else {
        alert("Ingrese un nombre de obra");
        return;
    }

    let tematica = document.getElementById("tematica").value.trim();

    if (tematica === "") {
        alert("Ingrese una temática");
        return;
    } else {
        campos.tematica = tematica.toUpperCase();
    }
    
    let periodo = document.getElementById("periodo").value.trim();

    if (periodo !== "") {
        campos.periodo = periodo.toUpperCase();
    }else {
        campos.periodo = null;
    }

    let dimensiones = document.getElementById("dimensiones").value.trim();

    if (dimensiones === "") {
        alert("Ingrese las dimensiones");
        return;
    } else {
        campos.dimensiones = dimensiones.toUpperCase();
    }

    let fecha = document.getElementById("fecha-elaboracion").value.trim();

    if (fecha !== "") {
        let [año, mes, dia] = fecha.split('-');
        let fechaFormateada = `${dia}-${mes}-${año}`;
        fecha = fechaFormateada;
        campos.fecha = fecha;
    } else {
        alert("Ingrese la fecha de elaboración");
        return;
    }

    let descripcion_estilo = document.getElementById("descripcion-estilo").value.trim();

    if (descripcion_estilo === "") {
        alert("Ingrese una descripción del estilo");
        return;
    } else {
        campos.descripcion_estilo = descripcion_estilo.toUpperCase();
    }

    let descripcion_materiales = document.getElementById("descripcion-materiales").value.trim();

    if (descripcion_materiales === "") {
        alert("Ingrese una descripción de los materiales");
        return;
    } else {
        campos.descripcion_materiales = descripcion_materiales.toUpperCase();
    }

    let valor_obra = document.getElementById("valor-obra").value.trim();

    if (valor_obra !== "") {
        campos.valor_obra = valor_obra;
    }else {
        campos.valor_obra = null;
    }

    if(!TipoSeleccionado){
        alert("Seleccione un tipo de obra");
        return;
    }else{
        campos.tipo = TipoSeleccionado;
    }

    if(!LlegadaSeleccionada){
        alert("Seleccione un tipo de llegada");
        return;
    }else{
        campos.tipoLlegada = LlegadaSeleccionada;
    }

    if(!DestacadaSeleccionada){
        alert("Seleccione si la obra es destacada o no");
        return;
    }else{
        campos.destacada = DestacadaSeleccionada;
    }

    try{
        const peticion = await fetch('http://localhost:4000/enviarObra',{
            method: 'POST',
            headers:{
                'Accept': 'application/json',
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(campos)
        });

        if (!peticion.ok) {
            const errorText = await peticion.text();
            throw new Error(`Error ${peticion.status}: ${errorText}`);
        }
        
        const respuesta = await peticion.json();
            
        if(respuesta.message == "Obra agregada con exito"){
            alert('Registro exitoso!');
            document.getElementById('form_artista').reset();
        } else {
            alert(respuesta?.error.message || "Error en el registro");
        }
    
    }catch(error){
        console.error("Error completo:", error);
        const errorMensaje = JSON.parse(error.message.replace('Error 400: ', ''));
        console.error(errorMensaje);
        alert(errorMensaje.error || "Error al enviar el formulario");
    }
}