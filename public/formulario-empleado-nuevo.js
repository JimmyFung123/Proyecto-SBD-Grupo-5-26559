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

const radios = document.getElementsByName("rol");
const radiosJornada = document.getElementsByName("jornada");
let rolSeleccionado = null;
let jornadaSeleccionada = null;
let arrayDeDepartamentos = null;
const botonConfirmar = document.getElementById("btn-registrar");
botonConfirmar.addEventListener("click", async function(event) {
    event.preventDefault;
    registrarEmpleado();
});

Array.from(radiosJornada).forEach(radio =>{
    radio.addEventListener("change",detectarJornada)
});

Array.from(radios).forEach(radio => {
    radio.addEventListener("change", detectarSeleccion);
});

function detectarJornada(){
    const radios = document.getElementsByName("jornada");
    for (const radio of radios) {
      if (radio.checked) {
        jornadaSeleccionada = radio.value;
        break;
      }
    }
}

async function detectarSeleccion() {
    const radios = document.getElementsByName("rol");
    for (const radio of radios) {
      if (radio.checked) {
        rolSeleccionado = radio.value;
        break;
      }
    }

    const jobPlace = document.getElementById("jobPlace");

    if(rolSeleccionado && (rolSeleccionado == "DIRECTOR" || rolSeleccionado == "CURADOR" || rolSeleccionado == "RESTAURADOR" || rolSeleccionado == "ADMINISTRADOR")){
        console.log(rolSeleccionado);
        let etiquetasTrabajo = document.getElementById("segundo-nombre-label");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("segundo-apellido-label");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("numero-telefonico-label");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("idiomas");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("segundo-nombre");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("segundo-apellido");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("numero-telefonico");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("fecha-nacimiento-label");
        etiquetasTrabajo.style.visibility = "visible"
        etiquetasTrabajo = document.getElementById("fecha-nacimiento");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("titulo");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("titulo-u");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("descripcion-label");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("descripcion");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("fecha-graduacion");
        etiquetasTrabajo.style.visibility = "visible";
         etiquetasTrabajo = document.getElementById("fecha-de-graduacion");
        etiquetasTrabajo.style.visibility = "visible";
        etiquetasTrabajo = document.getElementById("jornada");
        etiquetasTrabajo.style.visibility = "hidden";
        jobPlace.style.visibility = "visible"
        jobPlace.innerHTML = "<p>Seleccione el departamento para el empleado</p>";
        try{
            const peticion = await fetch(`http://localhost:4000/conseguirDepartamentos?rol=${encodeURIComponent(rolSeleccionado)}&museo=${encodeURIComponent(idMuseo)}`,{
                method:"GET",
                headers:{
                    'Accept': 'application/json',
                    'Content-Type': 'application/json'
                },
                
            });
            const data = await peticion.json();
            arrayDeDepartamentos = data;
            console.log(arrayDeDepartamentos);
            let borrarSelect = document.getElementById("dept");
            borrarSelect.innerHTML = "";
        }catch(error){
            console.log("salio algo mal con el envio")
        }
    }else if(rolSeleccionado && (rolSeleccionado == "VIGILANCIA" || rolSeleccionado == "MANTENIMIENTO")){
        let etiquetasTrabajo = document.getElementById("segundo-nombre-label");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("segundo-apellido-label");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("numero-telefonico-label");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("idiomas");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("segundo-nombre");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("segundo-apellido");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("numero-telefonico");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("fecha-nacimiento-label");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("fecha-nacimiento");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("titulo");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("titulo-u");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("descripcion-label");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("descripcion");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("fecha-graduacion");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("fecha-de-graduacion");
        etiquetasTrabajo.style.visibility = "hidden";
        etiquetasTrabajo = document.getElementById("jornada");
        etiquetasTrabajo.style.visibility = "visible";
        jobPlace.style.visibility = "visible"
        jobPlace.innerHTML = "<p>Seleccione el lugar de trabajo para el empleado<p>";
        console.log(rolSeleccionado);
        try{
            const peticion = await fetch(`http://localhost:4000/conseguirDepartamentos?rol=${encodeURIComponent(rolSeleccionado)}&museo=${encodeURIComponent(idMuseo)}`,{
                method:"GET",
                headers:{
                    'Accept': 'application/json',
                    'Content-Type': 'application/json'
                },
                
            });
            const data = await peticion.json();
            arrayDeDepartamentos = data;
            console.log(arrayDeDepartamentos);
            let borrarSelect = document.getElementById("dept");
            borrarSelect.innerHTML = "";
        }catch(error){
            console.log("salio algo mal con el envio")
        }
    }

    const opcionDepartamentos = document.getElementById("dept");
    opcionDepartamentos.style.visibility="visible"
    
    if(arrayDeDepartamentos){
        for(let i=0;i<arrayDeDepartamentos.length;i++){
            let etiquetasOption = document.createElement("option");
            etiquetasOption.setAttribute("value",arrayDeDepartamentos[i].id);
            etiquetasOption.innerHTML = arrayDeDepartamentos[i].nombre;
            opcionDepartamentos.appendChild(etiquetasOption);
        }
    }
}

function obtenerIdiomasSeleccionados() {
  const checkboxes = document.querySelectorAll('#idiomas input[name="idiomas"]:checked');
  const idiomas = Array.from(checkboxes).map(checkbox => checkbox.value);
  return idiomas;
}

async function registrarEmpleado(){
    if(rolSeleccionado == "DIRECTOR" || rolSeleccionado == "CURADOR" || rolSeleccionado == "RESTAURADOR" || rolSeleccionado == "ADMINISTRADOR"){
        let campos = {};
        
        let primerNombre = document.getElementById("primer-nombre").value.trim();
    
        if(primerNombre==""){
            alert("Ingrese un primer nombre");
            return;
        }
    
        campos.primerNombre = primerNombre.toUpperCase();
    
        let segundoNombre = document.getElementById("segundo-nombre").value.trim();
    
        if(segundoNombre==""){
            campos.segundoNombre = null;
        }else{
            campos.segundoNombre = segundoNombre.toUpperCase();
        }
    
        let primerApellido = document.getElementById("primer-apellido").value.trim();
    
        if(primerApellido==""){
            alert("Ingrese un primer apellido");
            return;
        }
    
        campos.primerApellido = primerApellido.toUpperCase();
        
        let segundoApellido = document.getElementById("segundo-apellido").value.trim();
    
        if(segundoApellido==""){
            alert("Ingrese un segundo apellido");
            return;
        }

        campos.segundoApellido = segundoApellido.toUpperCase();
    
        let fechaNacimiento = document.getElementById("fecha-nacimiento").value.trim();
    
        if(!fechaNacimiento){
            alert("Ingrese una fecha de nacimiento");
            return;
        }else{
            let [año, mes, dia] = fechaNacimiento.split('-');
            let fechaFormateada = `${dia}-${mes}-${año}`;
            fechaNacimiento = fechaFormateada;
        }
    
        campos.fechaNacimiento = fechaNacimiento;
    
        let numeroTelefonico = document.getElementById("numero-telefonico").value.trim();
    
        if(numeroTelefonico==""){
            alert("Ingrese un numero telefonico");
            return;
            
        }

        campos.numberTef = numeroTelefonico;
    
        console.log(jornadaSeleccionada);
    
        if(rolSeleccionado=="VIGILANCIA" || rolSeleccionado=="MANTENIMIENTO"){
            if(!jornadaSeleccionada){
                alert("Seleccione una jornada");
                return;
            }else{
                campos.jornada = jornadaSeleccionada;
            }
        }else{
            campos.jornada = "";
        }
    
       
    
        let idiomas = obtenerIdiomasSeleccionados();
    
        if(Array.isArray(idiomas) && idiomas.length === 0){
            alert("Seleccione los idiomas del empleado");
            return;
        }
    
        console.log(idiomas);
    
        campos.idiomas = idiomas;
    
        let docIdentidad = document.getElementById("doc-identidad").value.trim();
    
        if(docIdentidad==""){
            alert("Ingrese el documento de identidad del empleado");
            return;
        }
    
        campos.docIdentidad = docIdentidad;
    
        if(!rolSeleccionado){
            alert("Seleccione un rol para el empleado");
            return;
        }
    
        console.log(rolSeleccionado);
    
        campos.cargo = rolSeleccionado;
    
        const selectDept = document.getElementById("dept");
    
        if (!selectDept) {
            console.log("no existe el elemento");
            return;
        }
    
        let idDepartamento = selectDept.value;
    
        if(idDepartamento == "Seleccionar" || idDepartamento == ""){
            alert("Seleccione un departamento para el empleado");
            return;
        }
    
        console.log(idDepartamento);
    
        campos.idDepartamento = idDepartamento;
    
        let fechaTrabajo = document.getElementById("date-job").value;
    
        if(!fechaTrabajo){
            alert("Ingrese una fecha");
            return;
        }else{
            let [año, mes, dia] = fechaTrabajo.split('-');
            let fechaFormateada = `${dia}-${mes}-${año}`;
            fechaTrabajo = fechaFormateada;
        }
    
        campos.fechaTrabajo = fechaTrabajo;
    
        const titulo = document.getElementById("titulo-u").value;
    
        if(titulo==""){
            alert("Ingrese el titulo del empleado");
            return;
        }
    
        campos.titulo = titulo.toUpperCase();
    
        const descripcion = document.getElementById("descripcion").value;
    
        if(descripcion==""){
            alert("Ingrese la descripcion del titulo del empleado");
            return;
        }
    
        campos.descripcion = descripcion.toUpperCase();
    
        let fechaGraduacion = document.getElementById("fecha-nacimiento").value.trim();
    
        if(!fechaGraduacion){
            alert("Ingrese una fecha");
            return;
        }else{
            let [año, mes, dia] = fechaGraduacion.split('-');
            let fechaFormateada = `${dia}-${mes}-${año}`;
            fechaGraduacion = fechaFormateada;
        }
    
        campos.fechaGraduacion = fechaGraduacion;
    
        campos.idMuseo = idMuseo;
    
        try{
            const peticion = await fetch('http://localhost:4000/enviarEmpleado',{
                method: 'POST',
                headers:{
                    'Accept': 'application/json',
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(campos)
            });

           if(!peticion.ok){
                const errorText = await peticion.text();
                throw new Error(`Error ${peticion.status}: ${errorText}`);
            }
        
            const respuesta = await peticion.json();

            console.log(respuesta);

            if(respuesta.message == "Empleado agregado con exito"){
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
    
        console.log(campos);
    }else{
        let campos = {};
        
        let primerNombre = document.getElementById("primer-nombre").value.trim();
    
        if(primerNombre==""){
            alert("Ingrese un primer nombre");
            return;
        }
    
        campos.primerNombre = primerNombre.toUpperCase();
    
        let segundoNombre = document.getElementById("segundo-nombre").value.trim();
    
        if(segundoNombre==""){
            campos.segundoNombre = null;
        }
    
        let primerApellido = document.getElementById("primer-apellido").value.trim();
    
        if(primerApellido==""){
            alert("Ingrese un primer apellido");
            return;
        }
    
        campos.primerApellido = primerApellido.toUpperCase();
        
        let segundoApellido = document.getElementById("segundo-apellido").value.trim();
    
        if(segundoApellido==""){
            campos.segundoApellido = null;
        }
    
        let fechaNacimiento = document.getElementById("fecha-nacimiento").value.trim();
    
        if(!fechaNacimiento){
            campos.fechaNacimiento = null;
        }
    
        let numeroTelefonico = document.getElementById("numero-telefonico").value.trim();
    
        if(numeroTelefonico==""){
            campos.numberTef = null;
        }
    
        console.log(jornadaSeleccionada);
    
        if(rolSeleccionado=="VIGILANCIA" || rolSeleccionado=="MANTENIMIENTO"){
            if(!jornadaSeleccionada){
                alert("Seleccione una jornada");
                return;
            }else{
                campos.jornada = jornadaSeleccionada;
            }
        }else{
            campos.jornada = "";
        }
    
        let idiomas = obtenerIdiomasSeleccionados();
    
        if(Array.isArray(idiomas) && idiomas.length === 0){
            campos.idiomas = null;
        }
    
        console.log(idiomas);
    
        let docIdentidad = document.getElementById("doc-identidad").value.trim();
    
        if(docIdentidad==""){
            alert("Ingrese el documento de identidad del empleado");
            return;
        }
    
        campos.docIdentidad = docIdentidad;
    
        if(!rolSeleccionado){
            alert("Seleccione un rol para el empleado");
            return;
        }
    
        console.log(rolSeleccionado);
    
        campos.cargo = rolSeleccionado;
    
        const selectDept = document.getElementById("dept");
    
        if (!selectDept) {
            console.log("no existe el elemento");
            return;
        }
    
        let idDepartamento = selectDept.value;
    
        if(idDepartamento == "Seleccionar" || idDepartamento == ""){
            alert("Seleccione un departamento para el empleado");
            return;
        }
    
        console.log(idDepartamento);
    
        campos.idDepartamento = idDepartamento;
    
        let fechaTrabajo = document.getElementById("date-job").value;
    
        if(!fechaTrabajo){
            alert("Ingrese una fecha");
            return;
        }else{
            let [año, mes, dia] = fechaTrabajo.split('-');
            let fechaFormateada = `${dia}-${mes}-${año}`;
            fechaTrabajo = fechaFormateada;
        }
    
        campos.fechaTrabajo = fechaTrabajo;
    
        const titulo = document.getElementById("titulo-u").value;
    
        if(titulo=="" || titulo){
           campos.titulo = null;
        }
    
        const descripcion = document.getElementById("descripcion").value;
    
        if(descripcion=="" || descripcion){
            campos.descripcion = null;
        }
    
        let fechaGraduacion = document.getElementById("fecha-nacimiento").value.trim();
    
        if(!fechaGraduacion || fechaGraduacion){
            campos.fechaGraduacion = fechaGraduacion;
        }
    
        campos.idMuseo = idMuseo;
    
        try{
            const peticion = await fetch('http://localhost:4000/enviarEmpleado',{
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
            
            if(respuesta.message == "Empleado agregado con exito"){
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
    
        console.log(campos);
    }
}

//const rolEvento = addEventListener("")