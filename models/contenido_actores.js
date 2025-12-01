export class ContenidoActor {
    constructor(id, contenido_id, actor_id) {
        this.id = id;
        this.contenido_id = contenido_id; // FK
        this.actor_id = actor_id;         // FK
    }
}
