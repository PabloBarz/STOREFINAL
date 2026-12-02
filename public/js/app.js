const chatForm = document.getElementById("chatForm");
const messageInput = document.getElementById("messageInput");
const chatMessages = document.getElementById("chatMessages");
const sendButton = document.getElementById("sendButton");
const statusMessage = document.getElementById("statusMessage");
const welcome = document.getElementById("welcome");
const thread = document.getElementById("thread");
const historial = [];
const limiteHistorial = 20;

function ajustarCampo() {
    messageInput.style.height = "auto";
    messageInput.style.height = messageInput.scrollHeight + "px";
}

function mostrarMensaje(contenido, tipo) {
    const message = document.createElement("div");
    message.classList.add("message", tipo + "-message");

    const avatar = document.createElement("span");
    avatar.className = "message-avatar";
    avatar.setAttribute("role", "img");
    avatar.setAttribute("aria-label", tipo === "user" ? "Tú" : "Asistente StoreFinal");
    const icono = tipo === "user" ? "#person" : "#bot";
    avatar.innerHTML = '<svg aria-hidden="true"><use href="' + icono + '"/></svg>';

    const bubble = document.createElement("div");
    bubble.className = "message-bubble";
    if (window.marked && window.DOMPurify) {
        bubble.innerHTML = DOMPurify.sanitize(marked.parse(contenido, { breaks: true }));
    } else {
        bubble.textContent = contenido;
        bubble.style.whiteSpace = "pre-wrap";
    }

    message.append(avatar, bubble);
    chatMessages.appendChild(message);
    thread.scrollTop = thread.scrollHeight;
    return message;
}

async function enviarMensaje(mensaje) {
    const respuesta = await fetch("/api/chat", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ mensaje, historial: historial.slice(-limiteHistorial) })
    });

    const data = await respuesta.json();
    if (!respuesta.ok || !data.exito || typeof data.respuesta !== "string" || !data.respuesta.trim()) {
        throw new Error(data.mensaje || "Respuesta no disponible.");
    }
    return data.respuesta;
}

chatForm.addEventListener("submit", async (event) => {
    event.preventDefault();
    const mensaje = messageInput.value.trim();
    if (!mensaje || messageInput.disabled) return;

    welcome.hidden = true;
    messageInput.disabled = true;
    sendButton.disabled = true;
    statusMessage.className = "status-message loading";
    statusMessage.textContent = "El asistente está escribiendo...";
    const pendiente = mostrarMensaje(mensaje, "user");

    try {
        const respuesta = await enviarMensaje(mensaje);
        mostrarMensaje(respuesta, "assistant");
        historial.push(
            { role: "user", content: mensaje },
            { role: "assistant", content: respuesta.slice(0, 4000) }
        );
        if (historial.length > limiteHistorial) {
            historial.splice(0, historial.length - limiteHistorial);
        }
        messageInput.value = "";
        statusMessage.className = "status-message";
        statusMessage.textContent = "";
    } catch {
        pendiente.remove();
        welcome.hidden = historial.length > 0;
        statusMessage.className = "status-message error";
        statusMessage.textContent = "No se pudo enviar tu consulta. Puedes editarla o volver a enviarla.";
    } finally {
        messageInput.disabled = false;
        sendButton.disabled = false;
        ajustarCampo();
        messageInput.focus({ preventScroll: true });
        if (welcome.hidden) thread.scrollTop = thread.scrollHeight;
    }
});

messageInput.addEventListener("input", ajustarCampo);
messageInput.addEventListener("keydown", (event) => {
    if (event.key === "Enter" && !event.shiftKey && !event.isComposing && event.keyCode !== 229) {
        event.preventDefault();
        if (!event.repeat) chatForm.requestSubmit();
    }
});

welcome.addEventListener("click", (event) => {
    const sugerencia = event.target.closest("button[data-prompt]");
    if (!sugerencia) return;
    messageInput.value = sugerencia.dataset.prompt;
    ajustarCampo();
    messageInput.focus();
});

// Algunos teclados móviles solo reducen el área visible del navegador.
function ajustarAlturaVisible() {
    const viewport = window.visualViewport;
    if (viewport && viewport.scale === 1) {
        document.documentElement.style.setProperty("--visible-height", viewport.height + "px");
    }
}
window.visualViewport?.addEventListener("resize", ajustarAlturaVisible);
ajustarAlturaVisible();
