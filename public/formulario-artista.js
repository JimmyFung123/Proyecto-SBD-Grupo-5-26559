let idMuseo = null;
document.addEventListener("DOMContentLoaded",()=>{
    idMuseo = localStorage.getItem("idMuseo");
    if(idMuseo){
        console.log(localStorage.getItem("idMuseo"));
        console.log(localStorage.getItem("Nombre-museo"));
    }else{
        console.log("no encontrado");
    }
});
document.getElementById("continente").value = "";
let paisLabel = document.querySelector('label[for="pais"]');
let paisInput = document.getElementById("pais");

let estadoLabel = document.querySelector('label[for="estado"]');
let estadoInput = document.getElementById("estado");

let ciudadLabel = document.querySelector('label[for="ciudad"]');
let ciudadInput = document.getElementById("ciudad");

paisLabel.hidden = true;
paisInput.hidden = true;
paisInput.value = ""; 
        
estadoLabel.hidden = true;
estadoInput.hidden = true;
estadoInput.value = ""; 

ciudadLabel.hidden = true;
ciudadInput.hidden = true;
ciudadInput.value = ""; 

document.getElementById("continente").addEventListener("change", function() {
    if (this.value === "") {
        paisLabel.hidden = true;
        paisInput.hidden = true;
        paisInput.value = ""; 
        
        estadoLabel.hidden = true;
        estadoInput.hidden = true;
        estadoInput.value = ""; 

        ciudadLabel.hidden = true;
        ciudadInput.hidden = true;
        ciudadInput.value = ""; 
    } else {
        paisLabel.hidden = false;
        paisInput.hidden = false;
        
        estadoLabel.hidden = false;
        estadoInput.hidden = false;

        ciudadLabel.hidden = false;
        ciudadInput.hidden = false;
    }
});

const botonConfirmar = document.getElementById("btn-registrar");
botonConfirmar.addEventListener("click", async function(event) {
    event.preventDefault;
    registrarArtista();
});


async function registrarArtista() {
    let campos = {};

    let p_nombre = document.getElementById("p_nombre").value.trim();

    if (p_nombre !== "") {
        campos.p_nombre = p_nombre.toUpperCase();
    } else {
        campos.p_nombre = null;
    }

    let s_nombre = document.getElementById("s_nombre").value.trim();
    
    if (p_nombre === "" && s_nombre !== "") {
        alert("Debe ingresar un primer nombre para colocar el segundo.");
        return;
    } else {
        if (s_nombre === "") {
            campos.s_nombre = null;
        } else {
            campos.s_nombre = s_nombre.toUpperCase()
        };
    } 

    let p_apellido = document.getElementById("p_apellido").value.trim();

    if (p_apellido !== "") {
        campos.p_apellido = p_apellido.toUpperCase();
    }else {
        campos.p_apellido = null;
    }

    let s_apellido = document.getElementById("s_apellido").value.trim();

    if (p_apellido === "" && s_apellido !== "") {
        alert("Debe ingresar un primer apellido para colocar el segundo.");
        return;
    } else {
        if (s_apellido === "") {
            campos.s_apellido = null;
        } else {
            campos.s_apellido = s_apellido.toUpperCase();
        };
    }

    let apodo = document.getElementById("apodo").value.trim();

    if (apodo !== "") {
        campos.apodo = apodo.toUpperCase();
    } else {
        campos.apodo = null;
    }

    if (apodo === "" && p_nombre === "" && p_apellido === "") {
        alert("Debe ingresar al menos un nombre, apellido o apodo.");
        return;
    }

    let fechaNacimiento = document.getElementById("nacimiento").value.trim();
    
    let fechaFallecimiento = document.getElementById("deceso").value.trim();
    
    if (new Date(fechaFallecimiento) < new Date(fechaNacimiento)) {
        alert("La fecha de fallecimiento no puede ser anterior a la fecha de nacimiento.");
        return;
    }

    if(!fechaNacimiento){
        campos.fechaNacimiento = null;
    }else{
        let [año, mes, dia] = fechaNacimiento.split('-');
        let fechaFormateada = `${dia}-${mes}-${año}`;
        fechaNacimiento = fechaFormateada;
        campos.fechaNacimiento = fechaNacimiento;
    }

    if(!fechaFallecimiento){
        campos.fechaFallecimiento = null;
    }else{
        let [año, mes, dia] = fechaFallecimiento.split('-');
        fechaFormateada = `${dia}-${mes}-${año}`;
        fechaFallecimiento = fechaFormateada;
        campos.fechaFallecimiento = fechaFallecimiento;
    }

    let continente = document.getElementById("continente").value.trim();

    let pais = document.getElementById("pais").value.trim();

    if (continente === "" && pais !== "") {
        alert("Debe seleccionar un continente para el país.");
        return;
    }

    if (pais === "" && continente !== "") {
        alert("Debe seleccionar un país si desea ingresar un continente.");
        return;
    }

    if (pais !== "" && continente !== "") {
        campos.continente = continente.toUpperCase();
        campos.pais = pais.toUpperCase();
    }else {
        campos.continente = null;
        campos.pais = null;
    }

    let estado = document.getElementById("estado").value.trim();

    let ciudad = document.getElementById("ciudad").value.trim();

    if (pais === "" && estado !== "") {
        alert("Debe seleccionar un país si desea ingresar un estado o provincia.");
        return;
    }

    if (ciudad !== "" && estado === "") {
        alert("Debe seleccionar un estado o provincia si desea ingresar una ciudad.");
        return;
    }
    
    if (estado !== "") {
        campos.estado = estado.toUpperCase();
    }else{
        campos.estado = null;
    }
    
    if (ciudad !== "") {
        campos.ciudad = ciudad.toUpperCase();
    }else{
        campos.ciudad = null;
    }

    if((fechaNacimiento !== "" || fechaFallecimiento !== "" || pais !== "" ) && (p_nombre ==="" && p_apellido ==="" && apodo ==="") ){
        alert("Debe agregar un primer nombre o primer apellido o apodo para agregar el artista.");
        return;
    }

    try{
        const peticion = await fetch('http://localhost:4000/enviarArtista',{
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
            
        if(respuesta.message == "Artista agregado con exito"){
            alert('Registro exitoso!');
            document.getElementById('form_empleado').reset();
            let jobPlace = document.getElementById("jobPlace");
            jobPlace.style.visibility = "hidden";
            jobPlace = document.getElementById("dept");
            jobPlace.style.visibility = "hidden";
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

