let idMuseo = null;
document.addEventListener("DOMContentLoaded",()=>{
    idMuseo = localStorage.getItem("idMuseo");
    if(idMuseo){
        console.log(idMuseo);
    }else{
        console.log("no encontrado");
    }
});


async function registrarArtista() {
    let campos = {};

    let p_nombre = document.getElementById("p_nombre").value.trim();

    if (p_nombre !== "") {
        campos.p_nombre = p_nombre.toUpperCase();
    }

    let s_nombre = document.getElementById("s_nombre").value.trim();
    
    if (p_nombre === "" && s_nombre !== "") {
        alert("Debe ingresar un primer nombre para colocar el segundo.");
        return;
    } else {
        campos.s_nombre = s_nombre.toUpperCase();
    }

    let p_apellido = document.getElementById("p_apellido").value.trim();

    if (p_apellido !== "") {
        campos.p_apellido = p_apellido.toUpperCase();
    }

    let s_apellido = document.getElementById("s_apellido").value.trim();

    if (p_apellido === "" && s_apellido !== "") {
        alert("Debe ingresar un primer apellido para colocar el segundo.");
        return;
    } else {
        campos.s_apellido = s_apellido.toUpperCase();
    }

    let apodo = document.getElementById("apodo").value.trim();

    if (apodo !== "") {
        campos.apodo = apodo.toUpperCase();
    }

    if (apodo === "" && p_nombre !== "" && p_apellido !== "") {
        alert("Debe ingresar al menos un nombre apellido o apodo.");
        return;
    }

    let fechaNacimiento = document.getElementById("nacimiento").value.trim();
    
    let fechaFallecimiento = document.getElementById("deceso").value.trim();
    
    if (new Date(fechaFallecimiento) < new Date(fechaNacimiento)) {
        alert("La fecha de fallecimiento no puede ser anterior a la fecha de nacimiento.");
        return;
    }

    let continente = document.getElementById("continente").value.trim();

    let pais = document.getElementById("pais").value.trim();

    let estado = document.getElementById("estado").value.trim();

    let ciudad = document.getElementById("ciudad").value.trim();


}