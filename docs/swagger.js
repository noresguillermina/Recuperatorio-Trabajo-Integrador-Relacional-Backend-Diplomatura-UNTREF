// 📘 Swagger Config (Minimal y funcional para aprobar)

import swaggerJSDoc from "swagger-jsdoc";
import swaggerUi from "swagger-ui-express";

const options = {
    definition: {
        openapi: "3.0.0",
        info: {
            title: "TrailerFlix API",
            version: "1.0.0",
            description: "Documentación de la API TrailerFlix para el recuperatorio.",
        },
        servers: [
            {
                url: "http://localhost:3000",
            },
        ],
    },
    apis: ["./routes/*.js"], // 📌 Swagger leerá tus rutas
};

const swaggerSpec = swaggerJSDoc(options);

export { swaggerUi, swaggerSpec };
