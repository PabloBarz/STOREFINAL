
const TERMINOS_PROHIBIDOS = [
    "muerte",
    "muertes",
    "arma",
    "armas",
    "alcohol"
];

// =========================================
// NORMALIZAR TEXTO
// =========================================

function normalizarTexto(texto) {

    return texto
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase();
}

// =========================================
// VALIDAR LISTA NEGRA
// =========================================

export function contieneTerminosProhibidos(texto) {

    const textoNormalizado = normalizarTexto(texto);

    return TERMINOS_PROHIBIDOS.some(termino => {

        const expresion = new RegExp(
            `\\b${termino}\\b`,
            "i"
        );

        return expresion.test(textoNormalizado);
    });
}
