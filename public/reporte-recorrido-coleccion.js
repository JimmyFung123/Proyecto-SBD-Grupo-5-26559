document.addEventListener("DOMContentLoaded",()=>{
    idMuseo = localStorage.getItem("idMuseo");
    if(idMuseo){
        console.log(localStorage.getItem("idMuseo"));
        console.log(localStorage.getItem("Nombre-museo"));
        buscarColecciones(idMuseo);
        document.getElementById("nombre-museo").textContent ="MUSEO: "+localStorage.getItem("Nombre-museo");
    }else{
        console.log("no encontrado");
    }
});

async function buscarColecciones(idMuseo)
{
    try {
        const peticion = await fetch(`http://localhost:4000/buscarColeccionesOrdenadas?museo=${encodeURIComponent(idMuseo)}`, {
            method: 'GET',
            headers: { 'Content-Type': 'application/json' }
        });
        const colecciones = await peticion.json();
        console.log(colecciones);
        cargarColecciones(colecciones);
    } catch (error) {
        console.error("Error en la solicitud:", error);
    }
}

async function cargarColecciones(colecciones) {
    const lista = document.getElementById('lista-colecciones');
    lista.innerHTML = ""; // Limpia la lista antes de agregar

    // Crear encabezado
    const header = document.createElement('li');
    header.classList.add('coleccion-item', 'header-item');

    // Fila para el encabezado
    const filaHeader = document.createElement('div');
    filaHeader.classList.add('fila-coleccion');

    const thOrden = document.createElement('span');
    thOrden.classList.add('orden-recorrido');
    thOrden.textContent = "Orden";

    const thColeccion = document.createElement('span');
    thColeccion.classList.add('nombre-coleccion');
    thColeccion.textContent = "Colección";

    filaHeader.appendChild(thOrden);
    filaHeader.appendChild(thColeccion);
    header.appendChild(filaHeader);
    lista.appendChild(header);

    // Agregar las colecciones
    colecciones.forEach(coleccion => {
        const li = document.createElement('li');
        li.classList.add('coleccion-item');

        // Fila horizontal para orden y nombre
        const fila = document.createElement('div');
        fila.classList.add('fila-coleccion');

        const spanOrden = document.createElement('span');
        spanOrden.classList.add('orden-recorrido');
        spanOrden.textContent = coleccion.orden_recorrido ?? '';

        const spanNombre = document.createElement('span');
        spanNombre.classList.add('nombre-coleccion');
        spanNombre.textContent = coleccion.nombre || coleccion.nombre_coleccion || "Sin nombre";

        fila.appendChild(spanOrden);
        fila.appendChild(spanNombre);
        li.appendChild(fila);

        // Crear una lista de salas para esta colección
        const olSalas = document.createElement('ol');
        olSalas.id = `lista-salas-${coleccion.id}`;

        li.appendChild(olSalas); // Agrega la lista de salas debajo
        lista.appendChild(li);

        // Llama a buscarSalas y pásale el olSalas para llenarlo
        buscarSalas(localStorage.getItem("idMuseo"), coleccion.id, olSalas);
    });
}

async function buscarSalas(idMuseo, idColeccion, olSalas) {
    try {
        const peticion = await fetch(`http://localhost:4000/buscarSalasXColeccion?museo=${encodeURIComponent(idMuseo)}&coleccion=${encodeURIComponent(idColeccion)}`, {
            method: 'GET',
            headers: { 'Content-Type': 'application/json' }
        });
        const salas = await peticion.json();
        cargarSalas(salas, olSalas);
    } catch (error) {
        console.error("Error en la solicitud:", error);
    }
}

function cargarSalas(salas, olSalas) {
    olSalas.innerHTML = "";

    // Encabezado como <div>
    const header = document.createElement('div');
    header.style.fontWeight = "bold";
    header.style.background = "#f0e6d6";
    header.style.borderBottom = "1px solid #bfa76f";
    header.style.padding = "2px 0";

    const spanOrden = document.createElement('span');
    spanOrden.style.display = "inline-block";
    spanOrden.style.width = "60px";
    spanOrden.textContent = "Orden";

    const spanSala = document.createElement('span');
    spanSala.style.marginLeft = "16px";
    spanSala.textContent = "Sala";

    header.appendChild(spanOrden);
    header.appendChild(spanSala);
    olSalas.appendChild(header);

    // Salas
    salas.forEach(sala => {
        const li = document.createElement('li');
        const spanOrdenSala = document.createElement('span');
        spanOrdenSala.style.display = "inline-block";
        spanOrdenSala.style.width = "60px";
        spanOrdenSala.textContent = sala.orden ?? "";

        const spanNombreSala = document.createElement('span');
        spanNombreSala.style.marginLeft = "16px";
        spanNombreSala.textContent = sala.nombre || sala.nombre_sala || "Sala sin nombre";

        li.appendChild(spanOrdenSala);
        li.appendChild(spanNombreSala);
        olSalas.appendChild(li);
    });
}