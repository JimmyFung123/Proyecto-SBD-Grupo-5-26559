

async function ingresarMuseo(museoElegido) {
    try {
        const peticion = await fetch(`http://localhost:4000/buscarMuseo?museo=${encodeURIComponent(museoElegido)}`, {
            method: 'GET',
            headers: { 'Content-Type': 'application/json' }
        });

        const data = await peticion.json();
        localStorage.setItem("idMuseo", data.id);
        console.log("ID del museo almacenado:", data.id);
    } catch (error) {
        console.error("Error en la solicitud:", error);
    }
}



    