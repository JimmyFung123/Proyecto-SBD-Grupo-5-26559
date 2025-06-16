let idMuseo = null;
document.addEventListener("DOMContentLoaded", async function () {
    idMuseo = localStorage.getItem("idMuseo");
    console.log(localStorage.getItem("idMuseo"));
    console.log(localStorage.getItem("Nombre-museo"));
    const artistaSelect = document.getElementById("artista");
    const reporte = document.getElementById("reporte");
    reporte.style.display = "none"; // Ocultar el reporte al inicio

    try {
        artistaSelect.innerHTML = "<option value=''>Cargando artistas...</option>";

        const response = await fetch(`http://localhost:4000/buscarArtistasMuseo?museo=${idMuseo}`);
        if (!response.ok) throw new Error("Error al obtener artistas");

        const artistas = await response.json();
        artistaSelect.innerHTML = "<option value=''>Selecciona un artista</option>";
        console.log(artistas);

        artistas.forEach(artista => {
            const option = document.createElement("option");
            option.value = artista.id;
            option.textContent = `${artista.p_nombre} ${artista.s_nombre || ''} ${artista.p_apellido} ${artista.s_apellido || ''}`;
            artistaSelect.appendChild(option);
        });

    } catch (error) {
        console.error("Error al cargar artistas:", error);
        artistaSelect.innerHTML = "<option value=''>Error al cargar artistas</option>";
    }
});

document.getElementById("artista").addEventListener("change", async function () {
    const artistaId = this.value;
    const nombre = document.getElementById("titulo-artista");
    const nacimiento = document.getElementById("nacimiento");
    const deceso = document.getElementById("deceso");
    const lugarNacimiento = document.getElementById("lugar_nacimiento");
    const listaObras = document.getElementById("lista-obras");
    const reporte = document.getElementById("reporte");

    if (!artistaId) {
        reporte.style.display = "none";
        return;
    }

    try {
        reporte.style.display = "block";
        listaObras.innerHTML = "<p>Cargando datos...</p>";

        // 🔹 Obtener datos del artista
        const response = await fetch(`http://localhost:4000/buscarDatosArtistas?artista=${artistaId}`);
        if (!response.ok) throw new Error("Error al obtener datos del artista");

        let datos = await response.json();

        const nombreCompleto = [datos[0].p_nombre, datos[0].s_nombre, datos[0].p_apellido, datos[0].s_apellido].filter(v => v).join(" ");
        nombre.textContent = datos[0].apodo ? `${nombreCompleto} ("${datos[0].apodo}")` : nombreCompleto;
        nacimiento.textContent = datos[0].nacimiento ? new Date(datos[0].nacimiento).toLocaleDateString() : "No disponible";
        deceso.textContent = datos[0].deceso ? new Date(datos[0].deceso).toLocaleDateString() : "---";

        // 🔹 Obtener ubicación del artista
        const responseLugar = await fetch(`http://localhost:4000/buscarLugar?artista=${datos[0].id_lugar}`);
        if (!responseLugar.ok) throw new Error("Error al obtener ubicación");

        const lugar = await responseLugar.json();
        lugarNacimiento.textContent = `${lugar[0].lugar || 'Desconocido'}${lugar[0].padre_1 ? ', ' + lugar[0].padre_1 : ''}${lugar[0].padre_2 ? ', ' + lugar[0].padre_2 : ''}`;

        // 🔹 Obtener obras del artista y agruparlas por museo
        const responseObras = await fetch(`http://localhost:4000/buscarViewObras?artista=${artistaId}`);
        if (!responseObras.ok) throw new Error("Error al obtener obras");

        const obras = await responseObras.json();
        listaObras.innerHTML = "";

        const museos = {};
        obras.forEach(obra => {
            if (!museos[obra.museo]) {
                museos[obra.museo] = [];
            }
            museos[obra.museo].push(`• ${obra.obra} (${obra.tipo}, ${obra.descripcion})`);
        });

        for (const [museo, obrasLista] of Object.entries(museos)) {
            const museoElement = document.createElement("h3");
            museoElement.textContent = museo;
            listaObras.appendChild(museoElement);

            const obrasElement = document.createElement("p");
            obrasElement.innerHTML = obrasLista.join("<br>");
            listaObras.appendChild(obrasElement);
        }

    } catch (error) {
        console.error("Error al cargar datos:", error);
        listaObras.innerHTML = "<p>Error al cargar obras</p>";
    }
});