export class ContenidoGenero {
    constructor(id, contenido_id, genero_id) {
        this.id = id;
        this.contenido_id = contenido_id; // FK
        this.genero_id = genero_id;       // FK
    }
}
