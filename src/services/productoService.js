
import pool from "../config/database.js";

// =========================================
// NORMALIZAR Y SEPARAR PALABRAS
// =========================================

function obtenerPalabras(termino) {

    const palabrasIgnoradas = [
        "el", "la", "los", "las",
        "un", "una", "de", "del",
        "por", "favor", "quiero",
        "muestrame", "mostrar", "dame",
        "consultar", "consulta",
        "especificaciones", "especificacion",
        "tecnicas", "tecnica",
        "caracteristicas", "caracteristica",
        "producto", "productos",
        "computadora", "computadoras",
        "equipo", "equipos"
    ];

    return termino
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase()
        .replace(/[^\p{L}\p{N}\s]/gu, " ")
        .split(/\s+/)
        .filter(palabra =>
            palabra.length > 0 &&
            !palabrasIgnoradas.includes(palabra)
        );
}

// =========================================
// BUSCAR PRODUCTOS
// =========================================

export async function buscarProductos({
    termino = "",
    categoria = "",
    marca = "",
    precioMaximo = null
} = {}) {

    let sql = `
        SELECT
            id,
            categoria,
            marca,
            modelo,
            descripcion,
            garantia,
            stock,
            fotografia,
            metodopago,
            precio,
            disponible
        FROM productos
        WHERE disponible = TRUE
    `;

    const parametros = [];

    // Buscar cada palabra en los campos del producto.

    if (termino.trim()) {

        const palabras = obtenerPalabras(termino);

        for (const palabra of palabras) {

            sql += `
                AND LOWER(
                    CONCAT_WS(
                        ' ',
                        marca,
                        modelo,
                        categoria,
                        descripcion
                    )
                ) LIKE ?
            `;

            parametros.push(`%${palabra}%`);
        }
    }

    if (categoria.trim()) {

        sql += " AND categoria LIKE ?";

        parametros.push(`%${categoria}%`);
    }

    if (marca.trim()) {

        sql += " AND marca LIKE ?";

        parametros.push(`%${marca}%`);
    }

    if (
        typeof precioMaximo === "number" &&
        Number.isFinite(precioMaximo) &&
        precioMaximo >= 0
    ) {

        sql += " AND precio <= ?";

        parametros.push(precioMaximo);
    }

    sql += " ORDER BY precio ASC LIMIT 20";

    const [productos] = await pool.execute(
        sql,
        parametros
    );

    return productos;
}

// =========================================
// CONSULTAR ESPECIFICACIONES POR NOMBRE
// =========================================

export async function consultarEspecificaciones(nombreProducto) {

    const palabras = obtenerPalabras(nombreProducto);

    if (palabras.length === 0) {

        return {
            encontrado: false,
            mensaje: "Debes indicar el nombre del producto."
        };
    }

    // Buscar productos que coincidan con todas las palabras.

    let sqlBusqueda = `
        SELECT
            id,
            marca,
            modelo,
            categoria,
            precio
        FROM productos
        WHERE disponible = TRUE
    `;

    const parametros = [];

    for (const palabra of palabras) {

        sqlBusqueda += `
            AND LOWER(
                CONCAT_WS(
                    ' ',
                    marca,
                    modelo,
                    categoria,
                    descripcion
                )
            ) LIKE ?
        `;

        parametros.push(`%${palabra}%`);
    }

    sqlBusqueda += " LIMIT 6";

    const [productos] = await pool.execute(
        sqlBusqueda,
        parametros
    );

    // Comprobar si encontramos el producto.

    if (productos.length === 0) {

        return {
            encontrado: false,
            mensaje: `No encontramos el producto "${nombreProducto}" en el catálogo.`
        };
    }

    // Comprobar si existen varios productos coincidentes.

    if (productos.length > 1) {

        return {
            encontrado: false,
            ambiguo: true,
            mensaje: "Encontramos varios productos similares. Solicita al cliente que indique cuál desea consultar.",
            opciones: productos.map(producto => ({
                id: producto.id,
                marca: producto.marca,
                modelo: producto.modelo
            }))
        };
    }

    const producto = productos[0];

    // Consultar mediante la relación entre las dos tablas.

    const [filas] = await pool.execute(
        `
        SELECT
            p.id,
            p.marca,
            p.modelo,
            p.categoria,
            p.precio,
            e.especificacion,
            e.valor
        FROM productos p

        LEFT JOIN especificaciones e
            ON p.id = e.idproducto

        WHERE p.id = ?

        ORDER BY e.id ASC
        `,
        [producto.id]
    );

    // Comprobar si el producto tiene especificaciones.

    const especificaciones = filas
        .filter(fila => fila.especificacion !== null)
        .map(fila => ({
            especificacion: fila.especificacion,
            valor: fila.valor
        }));

    if (especificaciones.length === 0) {

        return {
            encontrado: true,
            tieneEspecificaciones: false,
            producto,
            mensaje: "El producto existe, pero todavía no tiene especificaciones registradas."
        };
    }

    // Registrar el acceso a las especificaciones.

    await pool.execute(
        `
        INSERT INTO consultados (idproducto)
        VALUES (?)
        `,
        [producto.id]
    );

    return {
        encontrado: true,
        tieneEspecificaciones: true,
        producto,
        especificaciones
    };
}
