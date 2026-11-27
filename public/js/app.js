
const chatForm = document.getElementById("chatForm");

const messageInput = document.getElementById("messageInput");

const chatMessages = document.getElementById("chatMessages");

const sendButton = document.getElementById("sendButton");

const statusMessage = document.getElementById("statusMessage");

// Historial de conversación.

const historial = [];

// =========================================
// MOSTRAR MENSAJES
// =========================================

function mostrarMensaje(contenido, tipo) {

    const message = document.createElement("div");

    message.classList.add(
        "message",
        `${tipo}-message`
    );

    const avatar = document.createElement("div");

    avatar.classList.add("message-avatar");

    avatar.textContent = tipo === "user" ? "👤" : "🤖";

    const bubble = document.createElement("div");

    bubble.classList.add("message-bubble");

    const html = marked.parse(contenido);

    bubble.innerHTML = DOMPurify.sanitize(html);

    message.append(avatar, bubble);

    chatMessages.appendChild(message);

    // Desplazar el chat hasta el último mensaje.

    chatMessages.scrollTop = chatMessages.scrollHeight;
}

// =========================================
// ENVIAR MENSAJE
// =========================================

async function enviarMensaje(mensaje) {

    const respuesta = await fetch("/api/chat", {

        method: "POST",

        headers: {
            "Content-Type": "application/json"
        },

        body: JSON.stringify({

            mensaje,

            historial: historial.slice(-20)

        })

    });

    const data = await respuesta.json();

    if (!respuesta.ok || !data.exito) {

        throw new Error(
            data.mensaje || "No se pudo procesar el mensaje."
        );

    }

    return data.respuesta;
}

// =========================================
// EVENTO DEL FORMULARIO
// =========================================

chatForm.addEventListener("submit", async (event) => {

    event.preventDefault();

    const mensaje = messageInput.value.trim();

    if (!mensaje) {
        return;
    }

    // Mostrar mensaje del usuario.

    mostrarMensaje(mensaje, "user");

    // Bloquear el formulario durante la petición.

    messageInput.disabled = true;
    sendButton.disabled = true;

    statusMessage.textContent = "El asistente está escribiendo...";

    try {

        const respuesta = await enviarMensaje(mensaje);

        // Mostrar respuesta del asistente.

        mostrarMensaje(respuesta, "assistant");

        // Guardar conversación.

        historial.push(
            {
                role: "user",
                content: mensaje
            },
            {
                role: "assistant",
                content: respuesta
            }
        );

        // Mantener solamente los últimos 20 mensajes.

        if (historial.length > 20) {
            historial.splice(0, historial.length - 20);
        }

    } catch (error) {

        mostrarMensaje(
            "Lo siento, ocurrió un problema al procesar tu consulta. Inténtalo nuevamente.",
            "assistant"
        );

        statusMessage.textContent = error.message;

    } finally {

        messageInput.disabled = false;
        sendButton.disabled = false;

        messageInput.value = "";
        messageInput.focus();

        if (statusMessage.textContent === "El asistente está escribiendo...") {
            statusMessage.textContent = "";
        }

    }

});
