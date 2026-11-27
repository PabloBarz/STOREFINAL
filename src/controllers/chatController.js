
import { consultarChat } from "../services/chatService.js";

import {
    contieneTerminosProhibidos
} from "../services/seguridadService.js";

// =========================================
// CONTROLADOR DEL CHAT
// =========================================

export async function enviarMensaje(req, res, next) {

    try {

        const { mensaje, historial = [] } = req.body;

        // Validar el mensaje.

        if (
            typeof mensaje !== "string" ||
            !mensaje.trim()
        ) {
            return res.status(400).json({
                exito: false,
                mensaje: "Debes escribir un mensaje."
            });
        }

        if (mensaje.length > 4000) {
            return res.status(400).json({
                exito: false,
                mensaje: "El mensaje supera el límite permitido."
            });
        }

        // Validar el historial.

        if (!Array.isArray(historial) || historial.length > 20) {
            return res.status(400).json({
                exito: false,
                mensaje: "El historial de conversación no es válido."
            });
        }

        const historialValido = historial.every(item =>
            item &&
            ["user", "assistant"].includes(item.role) &&
            typeof item.content === "string" &&
            item.content.length <= 4000
        );

        if (!historialValido) {
            return res.status(400).json({
                exito: false,
                mensaje: "El historial contiene datos inválidos."
            });
        }

        // Comprobar la lista negra.

        if (contieneTerminosProhibidos(mensaje)) {

            return res.json({
                exito: true,
                respuesta:
                    "Lo sentimos, ese término no es adecuado para nuestra atención. Estoy aquí para ayudarte con nuestros productos y servicios."
            });
        }

        // Construir la conversación.

        const mensajes = [
            ...historial,
            {
                role: "user",
                content: mensaje.trim()
            }
        ];

        const respuesta = await consultarChat(mensajes);

        return res.json({
            exito: true,
            respuesta
        });

    } catch (error) {

        next(error);

    }
}
