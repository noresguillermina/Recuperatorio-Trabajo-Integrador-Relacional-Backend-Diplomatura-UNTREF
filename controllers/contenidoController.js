// 🎬 Controlador de contenidos
// 📊 CRUD directo con MySQL desde el controlador (sin services)

// 🗃️ Importamos la conexión
import db from "../conexion/database.js";

// 📋 Filtrar por query (título, género, categoría)
export const filtrarPorQuery = (req, res, next) => {
    req.filtros = {
        titulo: req.query.titulo || null,
        genero: req.query.genero || null,
        categoria: req.query.categoria || null,
    };
    next();
};

// 📋 Obtener todos los contenidos + filtros opcionales
export const obtenerContenidos = async (req, res) => {
    try {
        let query = `
            SELECT DISTINCT c.*, cat.nombre AS categoria
            FROM contenidos c
            JOIN categorias cat ON c.categoria_id = cat.id
        `;

        const params = [];

        // ⭐ Si se filtra por género agregamos los JOINS necesarios
        if (req.filtros.genero) {
            query += `
                JOIN contenido_generos cg ON cg.contenido_id = c.id
                JOIN generos g ON g.id = cg.genero_id
            `;
        }

        query += ` WHERE 1 = 1 `;

        // 🔍 Filtro por título
        if (req.filtros.titulo) {
            query += " AND c.titulo LIKE ?";
            params.push(`%${req.filtros.titulo}%`);
        }

        // 🔍 Filtro por género
        if (req.filtros.genero) {
            query += " AND g.nombre LIKE ?";
            params.push(`%${req.filtros.genero}%`);
        }

        // 🔍 Filtro por categoría
        if (req.filtros.categoria) {
            query += " AND cat.nombre LIKE ?";
            params.push(`%${req.filtros.categoria}%`);
        }

        const [rows] = await db.execute(query, params);
        res.json(rows);

    } catch (err) {
        console.error("❌ Error al obtener contenidos:", err);
        res.status(500).json({ error: "Error interno del servidor" });
    }
};

// 📋 Obtener un contenido por ID
export const obtenerPorId = async (req, res) => {
    try {
        const [rows] = await db.execute(
            "SELECT * FROM contenidos WHERE id = ?",
            [req.params.id]
        );

        if (rows.length === 0) {
            return res.status(404).json({ mensaje: "Contenido no encontrado" });
        }

        res.json(rows[0]);
    } catch (err) {
        console.error("❌ Error al obtener contenido:", err);
        res.status(500).json({ error: "Error interno del servidor" });
    }
};

// ➕ Crear contenido
export const crearContenido = async (req, res) => {
    try {
        const { titulo, categoria_id, resumen, temporadas, trailer } = req.body;

        if (!titulo || !categoria_id) {
            return res.status(400).json({ error: "Título y categoría son obligatorios" });
        }

        const query = `
            INSERT INTO contenidos (titulo, categoria_id, resumen, temporadas, trailer)
            VALUES (?, ?, ?, ?, ?)
        `;

        const [result] = await db.execute(query, [
            titulo,
            categoria_id,
            resumen || null,
            temporadas || null,
            trailer || null
        ]);

        res.status(201).json({
            mensaje: "Contenido creado",
            id: result.insertId
        });

    } catch (err) {
        console.error("❌ Error al crear contenido:", err);
        res.status(500).json({ error: "Error interno del servidor" });
    }
};

// ✏️ Actualizar FULL (PUT)
export const actualizarCompleto = async (req, res) => {
    try {
        const { titulo, categoria_id, resumen, temporadas, trailer } = req.body;

        const query = `
            UPDATE contenidos
            SET titulo = ?, categoria_id = ?, resumen = ?, temporadas = ?, trailer = ?
            WHERE id = ?
        `;

        await db.execute(query, [
            titulo,
            categoria_id,
            resumen,
            temporadas,
            trailer,
            req.params.id
        ]);

        res.json({ mensaje: "Contenido actualizado" });

    } catch (err) {
        console.error("❌ Error al actualizar contenido:", err);
        res.status(500).json({ error: "Error interno del servidor" });
    }
};

// 🩹 Actualizar parcialmente (PATCH)
export const actualizarParcial = async (req, res) => {
    try {
        const campos = Object.keys(req.body)
            .map(key => `${key} = ?`)
            .join(", ");

        const valores = Object.values(req.body);
        valores.push(req.params.id);

        const query = `UPDATE contenidos SET ${campos} WHERE id = ?`;

        await db.execute(query, valores);

        res.json({ mensaje: "Contenido parcialmente actualizado" });

    } catch (err) {
        console.error("❌ Error en PATCH:", err);
        res.status(500).json({ error: "Error interno del servidor" });
    }
};

// 🗑️ Eliminar
export const eliminarContenido = async (req, res) => {
    try {
        await db.execute("DELETE FROM contenidos WHERE id = ?", [req.params.id]);
        res.json({ mensaje: "Contenido eliminado" });

    } catch (err) {
        console.error("❌ Error al eliminar:", err);
        res.status(500).json({ error: "Error interno del servidor" });
    }
};

