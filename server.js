
import "dotenv/config";

import app from "./src/app.js";

const PORT = process.env.PORT || 3000;

async function iniciarServidor() {

    try {

        const { default: pool } = await import(
            "./src/config/database.js"
        );

        // Comprobar conexión con MySQL.

        const connection = await pool.getConnection();

        console.log("Conexión a MySQL establecida correctamente.");

        connection.release();

        // Iniciar servidor.

        app.listen(PORT, () => {

            console.log(
                `StoreFinal ejecutándose en http://localhost:${PORT}`
            );

        });

    } catch (error) {

        console.error(
            "No se pudo iniciar la aplicación:",
            error.message
        );

        process.exit(1);

    }
}

iniciarServidor();
