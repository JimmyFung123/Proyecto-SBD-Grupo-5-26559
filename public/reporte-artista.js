document.addEventListener("DOMContentLoaded", async function() {
    const artistaSelect = document.getElementById("artista");

    try {
        // 🔹 Obtener lista de artistas
        const response = await fetch("http://localhost:4000/buscarArtistas");
        if (!response.ok) throw new Error("Error al obtener artistas");

        const artistas = await response.json();
        artistaSelect.innerHTML = "<option value=''>Selecciona un artista</option>";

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


document.getElementById("artista").addEventListener("change", async function() {
    const artistaId = this.value;
    const nombre = document.getElementById("nombre");
    const nacimiento = document.getElementById("nacimiento");
    const deceso = document.getElementById("deceso");
    const lugarNacimiento = document.getElementById("lugar_nacimiento");
    if (!artistaId) return;

    try {
        // 🔹 Obtener datos del artista
        const response= await fetch(`http://localhost:4000/buscarDatosArtistas?artista=${artistaId}`);
        if (!response.ok) throw new Error("Error al obtener datos del artista");
        let datos= await response.json();
        console.log(datos);
        const nombreCompleto = [datos[0].p_nombre, datos[0].s_nombre, datos[0].p_apellido, datos[0].s_apellido].filter(valor => valor !== null && valor !== undefined).join(" ");
        const nombreFinal = datos[0].apodo ? `${nombreCompleto} ("${datos[0].apodo}")` : nombreCompleto;
        console.log("Nombre completo generado:", nombreCompleto);
        console.log("Nombre final con apodo:", nombreFinal);

        nombre.textContent = nombreFinal;
        nacimiento.textContent = datos[0].nacimiento ? new Date(datos[0].nacimiento).toLocaleDateString() : "No disponible";
        deceso.textContent = datos[0].deceso ? new Date(datos[0].deceso).toLocaleDateString() : "No disponible";
        console.log(datos[0].id_lugar);
        // 🔹 Obtener ubicación del artista
        const responseLugar = await fetch(`http://localhost:4000/buscarLugar?artista=${datos[0].id_lugar}`);
        if (!responseLugar.ok) throw new Error("Error al obtener ubicación");

        const lugar = await responseLugar.json();
        console.log(lugar);
        const lugarFinal = `${lugar[0].lugar || 'Desconocido'}${lugar[0].padre_1 ? ', ' + lugar[0].padre_1 : ''}${lugar[0].padre_2 ? ', ' + lugar[0].padre_2 : ''}`;
        lugarNacimiento.textContent = lugarFinal;

        // 🔹 Obtener obras del artista
        const responseObras = await fetch(`http://localhost:4000/buscarViewObras?artista=${artistaId}`);
        if (!responseObras.ok) throw new Error("Error al obtener obras");

        const obras = await responseObras.json();
        const listaObras = document.getElementById("lista-obras");
        listaObras.innerHTML = ""; 

        obras.forEach(obra => {
            const row = document.createElement("tr");
            row.innerHTML = `
                <td>${obra.obra}</td>
                <td>${obra.tipo}</td>
                <td>${obra.descripcion}</td>
                <td>${obra.museo}</td>
            `;
            listaObras.appendChild(row);
        });

    } catch (error) {
        console.error("Error al cargar datos:", error);
    }
});