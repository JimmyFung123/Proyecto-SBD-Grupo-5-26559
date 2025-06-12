let idMuseo = null;
document.addEventListener("DOMContentLoaded",()=>{
    idMuseo = localStorage.getItem("idMuseo");
    if(idMuseo){
        console.log(idMuseo);
        console.log(localStorage.getItem("idMuseo"));
        console.log(localStorage.getItem("Nombre-museo"));
    }else{
        console.log("no encontrado");
    }
});

let eleccionSeleccionado = null;
let arrayDeNombreDeObras = null;
let arrayDeObrasParaReporte = null;

const radiobtn = document.getElementsByName("eleccion");
const seleccionador = document.getElementById("obras-id");

Array.from(radiobtn).forEach(radio=>{
    radio.addEventListener("change",detectarEleccion);
});

const generarBtn = document.getElementById("btn-registrar");

generarBtn.addEventListener("click", async function(event){
    event.preventDefault;
    generarReporte();
})

async function detectarEleccion(){
    const radios = document.getElementsByName("eleccion");
    for(const radio of radios){
        if(radio.checked){
            eleccionSeleccionado = radio.value;
            break;
        }
    }

    try{
        const peticion = await fetch(`http://localhost:4000/obtenerobras?eleccion=${encodeURIComponent(eleccionSeleccionado)}&museo=${encodeURIComponent(idMuseo)}`,{
            method:"GET",
                headers:{
                    'Accept': 'application/json',
                    'Content-Type': 'application/json'
                },
        });
        const data = await peticion.json();
        arrayDeNombreDeObras = data;
    }catch{
        console.log("Fallo en el envio de datos");
    }

    console.log(arrayDeNombreDeObras);

    if(arrayDeNombreDeObras.length > 0){
        seleccionador.innerHTML = "";
        for(let i=0;i<arrayDeNombreDeObras.length;i++){
            let opcion = document.createElement("option");
            opcion.setAttribute("value",arrayDeNombreDeObras[i].id);
            opcion.innerHTML = arrayDeNombreDeObras[i].nombre;
            seleccionador.appendChild(opcion);
        }
    }else if(arrayDeNombreDeObras.length == 0){
        seleccionador.innerHTML = "";
        let opcion = document.createElement("option");
        opcion.innerHTML = "No Disponible";
        seleccionador.appendChild(opcion);
    }
}

async function generarReporte(){
    let campos = {};

    campos.idMuseo = idMuseo;

    if(!eleccionSeleccionado){
        alert("Pulse una opcion");
    }

    const idObra = document.getElementById("obras-id");
    campos.idObra = idObra.value;

    try{
        const peticion = await fetch('http://localhost:4000/obtenerDatosDeObraFicha',{
            method: 'POST',
            headers:{
                'Accept': 'application/json',
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(campos)
        });

        const data = await peticion.json();
        arrayDeObrasParaReporte = data;
        console.log(arrayDeObrasParaReporte);

        localStorage.setItem('arrayDeReporte',JSON.stringify(arrayDeObrasParaReporte));
        window.location.href = "ficha_de_obras.html";
    }catch(error){ 
        console.log("Hubo un error en el envio");
    }
}
