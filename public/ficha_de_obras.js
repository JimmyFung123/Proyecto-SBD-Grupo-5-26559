let arrayDeObraReporte = null;
document.addEventListener("DOMContentLoaded",()=>{
    arrayDeObraReporte = JSON.parse(localStorage.getItem("arrayDeReporte"));
    if(arrayDeObraReporte){
        console.log(arrayDeObraReporte);
        console.log(localStorage.getItem("idMuseo"));
        console.log(localStorage.getItem("Nombre-museo"));
        let camposAllenar = document.getElementById("nombre_museo");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].nombreMuseo;

        camposAllenar = document.getElementById("info-pintura-escultura");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].tipo;

        camposAllenar = document.getElementById("titulo");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].nombreObra;

        camposAllenar = document.getElementById("nombre-artista");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].nombreCompleto;

        camposAllenar = document.getElementById("fecha-creacion");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].fechaElaboracion;

        camposAllenar = document.getElementById("tecnica");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].tematica;

        camposAllenar = document.getElementById("periodo");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].periodo;

        camposAllenar = document.getElementById("tamano");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].tamano;

        camposAllenar = document.getElementById("estilo");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].movEstilo;

        camposAllenar = document.getElementById("material");
        camposAllenar.innerHTML = "";
        camposAllenar.innerHTML = arrayDeObraReporte[0].material;

        const arrayDeFechasLlegadas = arrayDeObraReporte[0].fechasLlegadas;

        const arrayDeFechasSalidas = arrayDeObraReporte[0].fechasSalidas;

        const arrayDeTipoLLegadas = arrayDeObraReporte[0].tiposLlegadas;

        for(let i=0;i<arrayDeFechasLlegadas.length;i++){
            let crearDiv = document.createElement("div");
            crearDiv.setAttribute("class","campo");

            let crearSpan = document.createElement("span");
            crearSpan.innerHTML = "Fecha de llegada al museo:";

            let crearP = document.createElement("p");
            crearP.setAttribute("class","dato");
            crearP.innerHTML = arrayDeFechasLlegadas[i];

            let unirFicha = document.getElementById("ficha");
            unirFicha.appendChild(crearDiv);
            crearDiv.appendChild(crearSpan);
            crearDiv.appendChild(crearP);

            if(arrayDeFechasSalidas[i]){
                crearDiv = document.createElement("div");
                crearDiv.setAttribute("class","campo");
                
                crearSpan = document.createElement("span");
                crearSpan.innerHTML = "Fecha de salida del museo:";
    
                crearP = document.createElement("p");
                crearP.setAttribute("class","dato");
                crearP.innerHTML = arrayDeFechasSalidas[i];
    
                crearDiv.appendChild(crearSpan);
                crearDiv.appendChild(crearP);

                unirFicha = document.getElementById("ficha");
                unirFicha.appendChild(crearDiv);
            }

            crearDiv = document.createElement("div");
            crearDiv.setAttribute("class","campo");
            
            crearSpan = document.createElement("span");
            crearSpan.innerHTML = "Tipo de llegada al museo:";

            crearP = document.createElement("p");
            crearP.setAttribute("class","dato");
            crearP.innerHTML = arrayDeTipoLLegadas[i];

            crearDiv.appendChild(crearSpan);
            crearDiv.appendChild(crearP);
            unirFicha = document.getElementById("ficha");
            unirFicha.appendChild(crearDiv);
        }

    }else{
        console.log("no encontrado");
    }
});
