// controllers/generosController.js
import db from "../conexion/database.js";

export const obtenerGeneros = async (req, res) => {
    try {
        const [rows] = await db.execute("SELECT * FROM generos");
        res.json(rows);
    } catch (err) {
        console.error("❌ Error al obtener géneros:", err);
        res.status(500).json({ error: "Error interno del servidor" });
    }
};
