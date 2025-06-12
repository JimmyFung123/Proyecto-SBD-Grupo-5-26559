document.addEventListener("DOMContentLoaded",()=>{
    idMuseo = localStorage.getItem("idMuseo");
    if(idMuseo){
        console.log(localStorage.getItem("idMuseo"));
        console.log(localStorage.getItem("Nombre-museo"));
        buscarObrasDestacadas(idMuseo);
        document.getElementById("nombre-museo").textContent ="MUSEO: "+localStorage.getItem("Nombre-museo");
    }else{
        console.log("no encontrado");
    }
});

async function buscarObrasDestacadas(idMuseo) {
    try {
        const peticion = await fetch(`http://localhost:4000/buscarObrasDestacadas?museo=${encodeURIComponent(idMuseo)}`, {
            method: 'GET',
            headers: { 'Content-Type': 'application/json' }
        });
        const obras = await peticion.json();
        cargarObrasDestacadas(obras);
    } catch (error) {
        console.error("Error en la solicitud:", error);
    }
}

function cargarObrasDestacadas(obras) {
    const lista = document.getElementById('lista-obras');
    lista.innerHTML = ""; // Limpia la lista antes de agregar

    // Crear encabezado
    const header = document.createElement('li');
    header.classList.add('obra-item', 'header-item');

    const thOrden = document.createElement('span');
    thOrden.classList.add('orden-recorrido');
    thOrden.textContent = "Orden de Recorrido";

    const thObra = document.createElement('span');
    thObra.classList.add('nombre-obra');
    thObra.textContent = "Nombre de la obra";

    const thSala = document.createElement('span');
    thSala.classList.add('nombre-sala');
    thSala.textContent = "Sala de exposicion";

    header.appendChild(thOrden);
    header.appendChild(thObra);
    header.appendChild(thSala);
    lista.appendChild(header);

    // Ahora las filas de datos
    obras.forEach(obra => {
        const li = document.createElement('li');
        li.classList.add('obra-item');

        const spanOrden = document.createElement('span');
        spanOrden.classList.add('orden-recorrido');
        spanOrden.textContent = obra.orden_recorrido ?? '';

        const spanObra = document.createElement('span');
        spanObra.classList.add('nombre-obra');
        spanObra.textContent = obra.nombre_obra ?? obra.obra ?? obra.nombre ?? '';

        const spanSala = document.createElement('span');
        spanSala.classList.add('nombre-sala');
        spanSala.textContent = obra.nombre_sala ?? obra.sala ?? '';

        li.appendChild(spanOrden);
        li.appendChild(spanObra);
        li.appendChild(spanSala);
        lista.appendChild(li);
    });
}