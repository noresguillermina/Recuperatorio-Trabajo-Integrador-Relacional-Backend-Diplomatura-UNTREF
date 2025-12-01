// controllers/categoriasController.js
import db from "../conexion/database.js";

export const obtenerCategorias = async (req, res) => {
    try {
        const [rows] = await db.execute("SELECT * FROM categorias");
        res.json(rows);
    } catch (err) {
        console.error("❌ Error al obtener categorías:", err);
        res.status(500).json({ error: "Error interno del servidor" });
    }
};
