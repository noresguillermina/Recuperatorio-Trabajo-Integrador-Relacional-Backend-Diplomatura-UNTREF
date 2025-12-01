// controllers/actoresController.js
import db from "../conexion/database.js";

export const obtenerActores = async (req, res) => {
    try {
        const [rows] = await db.execute("SELECT * FROM actores");
        res.json(rows);
    } catch (err) {
        console.error("❌ Error al obtener actores:", err);
        res.status(500).json({ error: "Error interno del servidor" });
    }
};
