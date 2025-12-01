// 🎭 Actores y reparto
// 🗃️ Modelo Actor: representación directa de la tabla "actores"

export class Actor {
    constructor(id, nombre, fecha_nacimiento, nacionalidad) {
        this.id = id;                     // 🔢 PK
        this.nombre = nombre;             // 🎭 Nombre del actor
        this.fecha_nacimiento = fecha_nacimiento; // 📅 Fecha de nacimiento
        this.nacionalidad = nacionalidad; // 🌍 País
    }
}
