// 🖥️ Servidor principal
import express from "express";
import dotenv from "dotenv";

// 🛣️ Rutas principales
import contenidoRoutes from "./routes/contenidoRoutes.js";
import categoriasRoutes from "./routes/categoriasRoutes.js";
import generosRoutes from "./routes/generosRoutes.js";
import actoresRoutes from "./routes/actoresRoutes.js";

// 📘 Swagger
import { swaggerUi, swaggerSpec } from "./docs/swagger.js";

// 🔐 Variables de entorno
dotenv.config();

const app = express();

// Para parsear JSON
app.use(express.json());

// 🌍 Ruta raíz
app.get("/", (req, res) => {
    res.send("🚀 API TrailerFlix funcionando correctamente");
});

// 📘 Documentación Swagger UI
app.use("/api-docs", swaggerUi.serve, swaggerUi.setup(swaggerSpec));


// =================================================================
// 🔗 RUTAS DE LA API
// =================================================================

// 🎬 Contenido
app.use("/contenido", contenidoRoutes);

// 🧩 Categorías
app.use("/categorias", categoriasRoutes);

// 📚 Géneros
app.use("/generos", generosRoutes);

// 🎭 Actores
app.use("/actores", actoresRoutes);


// =================================================================
// 🚀 Servidor
// =================================================================

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
    console.log(`🔥 Servidor corriendo en http://localhost:${PORT}`);
    console.log(`📘 Swagger listo en http://localhost:${PORT}/api-docs`);
});
