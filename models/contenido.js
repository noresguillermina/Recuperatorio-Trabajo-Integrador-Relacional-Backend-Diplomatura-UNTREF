// 🎬 Contenidos y multimedia (Películas y Series)

export class Contenido {
    constructor(id, titulo, categoria_id, resumen, temporadas, trailer) {
        this.id = id;                 // 🔢 PK
        this.titulo = titulo;         // 🎬 Título
        this.categoria_id = categoria_id; // 🔗 FK -> categorias
        this.resumen = resumen;       // 📝 Descripción
        this.temporadas = temporadas; // 📺 Total de temporadas (si es serie)
        this.trailer = trailer;       // 🎞️ URL del trailer
    }
}

    