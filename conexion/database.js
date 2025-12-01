// 🗃️ Base de datos y almacenamiento
// ⚙️ Configuración y setup

import mysql from "mysql2/promise";
import dotenv from "dotenv";
dotenv.config(); // 🔌 Cargamos el .env

// Conexión con variables de entorno
const db = await mysql.createConnection({
    host: process.env.DB_HOST,      
    user: process.env.DB_USER,      
    password: process.env.DB_PASSWORD,  
    database: process.env.DB_NAME,  
});

// 🎉 Confirmación
console.log("✅ Conectado a MySQL (database.js)");

export default db;
