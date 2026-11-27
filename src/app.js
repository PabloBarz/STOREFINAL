
import express from "express";

import path from "node:path";
import { fileURLToPath } from "node:url";

import chatRoutes from "./routes/chatRoutes.js";

const app = express();

// Obtener la ubicación de la carpeta del proyecto.

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// =========================================
// MIDDLEWARES
// =========================================

app.use(express.json({
    limit: "100kb"
}));

app.use(express.urlencoded({
    extended: true
}));

// =========================================
// ARCHIVOS ESTÁTICOS
// =========================================

app.use(
    express.static(
        path.join(__dirname, "../public")
    )
);

// =========================================
// RUTAS
// =========================================

app.use("/api/chat", chatRoutes);

// =========================================
// RUTA NO ENCONTRADA
// =========================================

app.use((req, res) => {

    res.status(404).json({
        exito: false,
        mensaje: "La ruta solicitada no existe."
    });

});

// =========================================
// MANEJO CENTRALIZADO DE ERRORES
// =========================================

app.use((error, req, res, next) => {

    console.error("Error del servidor:", error);

    if (res.headersSent) {
        return next(error);
    }

    res.status(500).json({
        exito: false,
        mensaje: "Ocurrió un error interno del servidor."
    });

});

export default app;
