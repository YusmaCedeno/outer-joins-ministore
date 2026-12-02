-- ══════════════════════════════════════════
-- MiniStore — Soluciones con Outer JOINs
-- Autor: Yusmary Cedeño
-- Fecha: 01/12/26
-- ══════════════════════════════════════════
-- ── CONSULTA 1: LEFT JOIN ─────────────────
-- Pregunta de negocio: ¿Qué productos del catálogo nunca fueron vendidos?
--  Respuesta: Los productos Hub USB-C 7p y parlante bluetooth nunca fueron vendidos.
-- Mostrá todos los productos y sus ventas asociadas.
-- Los productos sin ventas aparecerán con NULL en las columnas de ventas.
--  Respuesta: Al ejecutar el script se muestran los productos y sus ventas asociadas, y los productos sin ventas se reflejan con NULL en la columna de ventas.
-- Consulta:
SELECT
p.producto_id,
p.nombre,
p.categoria,
p.precio,
v.venta_id,
v.cantidad,
(v.cantidad*p.precio) AS total
FROM productos p LEFT JOIN ventas v ON p.producto_id = v.producto_id
ORDER BY v.venta_id;

-- ── CONSULTA 2: RIGHT JOIN ────────────────
-- Pregunta de negocio: ¿Existen ventas registradas con productos
-- que no figuran en nuestro catálogo? (posible error de carga de datos)
--  Respuesta: Si, la venta_id 10 registra una (1) unidad vendida cuyo producto_id 999 es inexistente en el catalogo.
-- Los registros huérfanos aparecerán con NULL en las columnas de productos.
--  Respuesta: Al ejecutar la consulta, se identifica la venta_id 10, cuyo producto_id (999) no tiene correspondencia en el catálogo. 
--  Por ello, las columnas correspondientes a los productos aparecen con NULL.. 
-- Consulta:
SELECT
v.venta_id,
v.cliente_id,
v.producto_id AS id_producto_venta,
p.producto_id AS id_producto_catalogo,
p.nombre,
p.categoria,
p.precio,
v.cantidad,
(v.cantidad*p.precio) AS total,
v.fecha_venta
FROM productos p
RIGHT JOIN ventas v ON p.producto_id = v.producto_id
WHERE p.producto_id IS NULL
ORDER BY v.venta_id;

-- ── CONSULTA 3: FULL OUTER JOIN ───────────
-- Pregunta de negocio: Vista completa de auditoría que muestre
-- todos los productos y todas las ventas sin perder ninguna fila,
-- identificando tanto productos sin ventas como ventas sin producto.

--  Resultado esperado:
--  Se conservan todos los registros de ambas tablas.
--  Los productos sin ventas presentan NULL en las columnas de ventas.
--  Las ventas sin producto en catálogo presentan NULL en las columnas de productos.
--  COALESCE permite mostrar el producto_id disponible de cualquiera de las dos tablas.
--  Conclusion: La consulta permite realizar una auditoría integral del catálogo y las ventas, identificando productos sin movimientos comerciales 
--  y posibles inconsistencias en los registros de ventas.
-- Consulta:
SELECT
COALESCE(p.producto_id, v.producto_id) AS producto_id,
p.nombre,
p.categoria,
p.precio,
v.venta_id,
v.cliente_id,
v.cantidad,
(v.cantidad*p.precio) AS total,
v.fecha_venta
FROM productos p
FULL OUTER JOIN ventas v ON p.producto_id = v.producto_id
ORDER BY COALESCE(p.producto_id, v.producto_id), v.venta_id;