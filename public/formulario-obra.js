let idMuseo = null;
document.addEventListener("DOMContentLoaded",()=>{
    idMuseo = localStorage.getItem("idMuseo");
    if(idMuseo){
        console.log(localStorage.getItem("idMuseo"));
        console.log(localStorage.getItem("Nombre-museo"));
        document.getElementById('anuncio-sala').style.display = 'none';
        cargarColecciones(idMuseo);
        cargarEmpleados(idMuseo);
    }else{
        console.log("no encontrado");
    }
});
const asignarBtn = document.getElementById("asignarBtn");
const artistasContainer = document.getElementById("artistas-container");

// Array donde guardaremos los artistas obtenidos del servidor
let arrayArtistas = [];
let coleccionSeleccionada;
let salaSeleccionada;
let empleadoSeleccionado;
// Array donde guardaremos los artistas seleccionados
let artistasSeleccionados = [];

// Obtener artistas del servidor al cargar la página
document.addEventListener("DOMContentLoaded", async () => {
    await obtenerArtistas();
});

// Función para obtener artistas desde el servidor
async function obtenerArtistas() {
    try {
        const respuesta = await fetch("http://localhost:4000/buscarArtistas");
        if (!respuesta.ok) throw new Error("Error al obtener los artistas");

        const data = await respuesta.json();
        
        // Formatear los datos para unificar nombres completos
        arrayArtistas = data.map(artista => ({
            id: artista.id,
            nombre: `${artista.p_nombre || ""} ${artista.s_nombre || ""} ${artista.p_apellido || ""} ${artista.s_apellido || ""}`.trim() || artista.apodo
        }));

        console.log("Artistas obtenidos:", arrayArtistas);
    } catch (error) {
        console.error("Error al traer los artistas:", error);
    }
}

// Evento para asignar artistas al formulario
asignarBtn.addEventListener("click", () => {
    agregarSelectArtista();
});

function agregarSelectArtista() {
    const contenedor = document.createElement("div");
    contenedor.classList.add("artista-item");

    // Input para filtrar
    const filtroInput = document.createElement("input");
    filtroInput.type = "text";
    filtroInput.placeholder = "Escriba para buscar...";

    // Select de artistas
    const select = document.createElement("select");
    select.name = "Asignar Artista";

    // Opción por defecto
    const opcionDefault = document.createElement("option");
    opcionDefault.value = "";
    opcionDefault.textContent = "Seleccione un artista";
    select.appendChild(opcionDefault);

    // Agregar artistas al select
    arrayArtistas.forEach(artista => {
        const option = document.createElement("option");
        option.value = artista.id;
        option.textContent = artista.nombre;
        select.appendChild(option);
    });

    // Botón para eliminar el select
    const eliminarBtn = document.createElement("button");
    eliminarBtn.textContent = "✖";
    eliminarBtn.classList.add("btn-eliminar");

    eliminarBtn.addEventListener("click", () => {
        eliminarArtista(select.value);
        contenedor.remove();
    });

    // Evento para guardar el artista seleccionado
    select.addEventListener("change", function () {
    guardarArtistaSeleccionado(this.value, this);
    });

    filtroInput.addEventListener("input", () => filtrarArtistas(filtroInput, select));

    // Agregar elementos al contenedor
    contenedor.appendChild(filtroInput);
    contenedor.appendChild(select);
    contenedor.appendChild(eliminarBtn);

    artistasContainer.appendChild(contenedor);
}

function filtrarArtistas(input, select) {
    const filtro = input.value.toLowerCase();
    const opciones = select.querySelectorAll("option");

    opciones.forEach(opcion => {
        if (opcion.textContent.toLowerCase().includes(filtro) || opcion.value === "") {
            opcion.style.display = "block";
        } else {
            opcion.style.display = "none";
        }
    });
}

function guardarArtistaSeleccionado(id, select) {
    if (id !== "") {
        // Primero elimina el artista previo si existía
        artistasSeleccionados = artistasSeleccionados.filter(artistaId => artistaId !== select.dataset.prevId);

        if (!artistasSeleccionados.includes(id)) {
            artistasSeleccionados.push(id);
            console.log("IDs actualizados de artistas seleccionados:", artistasSeleccionados);
        }

        // Guardamos el nuevo ID en el dataset del select
        select.dataset.prevId = id;

        // Llamamos a la función que actualiza los selects
        actualizarOpcionesSelects();
    }
}

function actualizarOpcionesSelects() {
    // Obtener todos los selects de artistas
    const selects = document.querySelectorAll('select[name="Asignar Artista"]');

    selects.forEach(select => {
        const opciones = select.querySelectorAll("option");

        opciones.forEach(opcion => {
            if (opcion.value !== "" && artistasSeleccionados.includes(opcion.value)) {
                opcion.disabled = true; // Deshabilitar si ya está seleccionado
            } else {
                opcion.disabled = false; // Habilitar si aún no está en otro select
            }
        });
    });
}

function eliminarArtista(id) {
    artistasSeleccionados = artistasSeleccionados.filter(artistaId => artistaId != id);
    console.log("IDs actualizados:", artistasSeleccionados);
}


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

    if(artistasSeleccionados.length === 0){
        campos.artistas = [];
    }else{
        campos.artistas = artistasSeleccionados;
    }

    if (!coleccionSeleccionada){
        alert("Seleccione una colección");
        return;
    }
    else{
        campos.coleccion=coleccionSeleccionada;
    }

    if (!salaSeleccionada){
        alert("Seleccione una sala");
        return;
    }
    else{
        campos.sala=salaSeleccionada;
    }
    if (!empleadoSeleccionado){
        alert("Seleccione una empleado encargado");
        return;
    }
    else{
        campos.empleado=empleadoSeleccionado;
    }
    campos.museo=localStorage.getItem("idMuseo");
    console.log(campos);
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
            
        if(respuesta.message == "Obra agregada con exito" || peticion.ok){
            alert('Registro exitoso!');
            document.getElementById('form_obra').reset();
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

function crearSalas(salas){
    document.getElementById('anuncio-sala').style.display = 'block';
    const salaContainer = document.getElementById('salas-exposicion');
    salaContainer.innerHTML = ""; // Limpia el contenido anterior

    salas.forEach(sala => {
        // Crea un contenedor para cada radio+texto
        const contenedor = document.createElement('div');
        contenedor.style.display = "flex";
        contenedor.style.alignItems = "center";
        contenedor.style.gap = "8px";

        // Crea el input radio
        const input = document.createElement('input');
        input.type = 'radio';
        input.name = 'salas-exposicion';
        input.value = sala.id;
        input.id = `sala-${sala.id}`;

        // Crea el nodo de texto con el nombre de la colección
        const texto = document.createTextNode(sala.nombre);

        // Agrega el radio y el texto al contenedor
        contenedor.appendChild(input);
        contenedor.appendChild(texto);

        salaContainer.appendChild(contenedor);
        input.addEventListener('change', function() {
        salaSeleccionada = this.value;
        console.log("he seleccionado la sala", salaSeleccionada);
    });
});
}

function crearColecciones(colecciones) {
    const coleccionContainer = document.getElementById('coleccion');
    coleccionContainer.innerHTML = ""; // Limpia el contenido anterior

    colecciones.forEach(coleccion => {
        // Crea un contenedor para cada radio+texto
        const contenedor = document.createElement('div');
        contenedor.style.display = "flex";
        contenedor.style.alignItems = "center";
        contenedor.style.gap = "8px";

        // Crea el input radio
        const input = document.createElement('input');
        input.type = 'radio';
        input.name = 'coleccion';
        input.value = coleccion.id;
        input.id = `coleccion-${coleccion.id}`;

        // Crea el nodo de texto con el nombre de la colección
        const texto = document.createTextNode(coleccion.nombre);

        // Agrega el radio y el texto al contenedor
        contenedor.appendChild(input);
        contenedor.appendChild(texto);

        // Agrega el contenedor al div principal
        coleccionContainer.appendChild(contenedor);
         // Agrega el event listener para reaccionar a la selección
    input.addEventListener('change', async function() {
    try {
        let coleccionElegida = this.value;
        coleccionSeleccionada=coleccionElegida;
        console.log( "he seleccionado la coleccion", coleccionSeleccionada);
        const peticion = await fetch(
            `http://localhost:4000/buscarCol_SAL?museo=${encodeURIComponent(idMuseo)}&coleccion=${encodeURIComponent(coleccionElegida)}`,
            {
                method: 'GET',
                headers: { 'Content-Type': 'application/json' }
            }
        );
        if (peticion.ok) {
            let salas = await peticion.json();
            console.log("he aqui las salas");
            console.log(salas);
            crearSalas(salas);
        }
        } catch (error) {
            console.log("Error completo:", error);
        }
    });
    });
}

async function cargarColecciones(idMuseo){
        try{
            const peticion = await fetch(`http://localhost:4000/buscarColecciones?museo=${encodeURIComponent(idMuseo)}`, {
                method: 'GET',
                headers: { 'Content-Type': 'application/json' }
            });
            if (peticion.ok){
            let colecciones= await peticion.json();
            console.log("he aqui las colecciones");
            console.log(colecciones);
            crearColecciones(colecciones);
            }
        }
        catch(error)
        {
            console.log("Error completo:", error);
        }
}

function agregarEmpleados(empleados) {
    const select = document.getElementById('empleados');
    select.innerHTML = ""; // Limpia opciones previas

    // Opción por defecto
    const opcionDefault = document.createElement("option");
    opcionDefault.value = "";
    opcionDefault.textContent = "Seleccionar";
    select.appendChild(opcionDefault);

    empleados.forEach(empleado => {
        const option = document.createElement("option");
        // Concatenar nombre y cargo
        option.value = empleado.id; // Usa el id del empleado como valor
        option.textContent = `${empleado.nombre} - ${empleado.cargo}`;
        select.appendChild(option);
    });
    select.addEventListener('change', function() {
        empleadoSeleccionado = this.value;
        console.log("Empleado seleccionado:", empleadoSeleccionado);
    });
}

async function cargarEmpleados(idMuseo){
        try{
            const peticion = await fetch(`http://localhost:4000/buscarEmpleados?museo=${encodeURIComponent(idMuseo)}`, {
                method: 'GET',
                headers: { 'Content-Type': 'application/json' }
            });
            if (peticion.ok){
            let empleados= await peticion.json();
            console.log("he aqui los empleados");
            console.log(empleados);
            agregarEmpleados(empleados);
            }
        }
        catch(error)
        {
            console.log("Error completo:", error);
        }
}