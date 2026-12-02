# MiniStore — Práctica de consultas con Outer JOINs

## Descripción del proyecto

Este proyecto tiene como objetivo practicar y comprender el funcionamiento de `LEFT JOIN`, `RIGHT JOIN` y `FULL OUTER JOIN`, utilizando una base de datos de una tienda llamada MiniStore.

A través de tres consultas se analizan las relaciones entre el catálogo de productos y los registros de ventas, identificando productos que no fueron vendidos y ventas asociadas a productos que no existen en el catálogo.

## Estructura del repositorio

- `schema.sql`: contiene la creación de las tablas y la inserción de los datos de prueba.
- `soluciones.sql`: contiene las consultas SQL correspondientes a los ejercicios.
- `README.md`: presenta la descripción del proyecto y explica las decisiones tomadas en cada consulta.

## Desarrollo de las consultas

### 1. ¿Por qué usé LEFT JOIN para la Consulta 1 y no INNER JOIN?

Utilicé `LEFT JOIN` porque necesitaba mostrar todos los productos registrados en el catálogo, independientemente de que tuvieran ventas asociadas o no.

La tabla `productos` es la tabla izquierda y `ventas` es la tabla derecha. Con `LEFT JOIN` se conservan todos los registros de `productos` y se incorporan los datos de `ventas` cuando existe una coincidencia entre ambas tablas.

Si hubiera utilizado `INNER JOIN`, solamente aparecerían los productos que tienen al menos una venta asociada. Se perderían los productos que nunca fueron vendidos, que justamente son importantes para responder la pregunta de negocio.

Por ejemplo, los productos **Hub USB-C 7p (108)** y **Parlante Bluetooth (109)** aparecen en el resultado con `NULL` en las columnas correspondientes a las ventas, porque no tienen transacciones registradas.

### 2. ¿Por qué usé RIGHT JOIN para la Consulta 2? ¿Qué tabla está a la izquierda y cuál a la derecha?

Utilicé `RIGHT JOIN` porque necesitaba conservar todos los registros de la tabla `ventas`, incluso aquellos que no tuvieran un producto correspondiente en el catálogo.

En esta consulta, la tabla `productos` está a la izquierda y la tabla `ventas` está a la derecha:

```sql
FROM productos p
RIGHT JOIN ventas v
    ON p.producto_id = v.producto_id
```

`RIGHT JOIN` conserva todos los registros de la tabla derecha (`ventas`) y busca sus coincidencias en la tabla izquierda (`productos`).

Esto permite identificar posibles inconsistencias en los datos. Por ejemplo, la venta **venta_id 10** tiene asociado el `producto_id 999`, que no existe en el catálogo. Gracias al `RIGHT JOIN`, esa venta se conserva en el resultado y podemos detectar que no tiene correspondencia con un producto registrado.

### 3. ¿Qué representan los valores NULL en cada resultado?

Los valores `NULL` representan la ausencia de una coincidencia entre las tablas relacionadas. Su significado depende de la consulta y de la columna en la que aparecen.

- **Consulta 1 — LEFT JOIN:** cuando `venta_id` aparece como `NULL`, significa que el producto existe en el catálogo, pero no tiene ninguna venta asociada. Por ejemplo, los productos Hub USB-C 7p (108) y Parlante Bluetooth (109) no registran ventas.

- **Consulta 2 — RIGHT JOIN:** cuando `productos.producto_id` aparece como `NULL`, significa que existe una venta, pero el producto asociado no se encuentra en el catálogo. Por ejemplo, la venta 10 tiene el `producto_id 999`, pero ese identificador no existe en la tabla `productos`.

Por lo tanto, en la primera consulta el `NULL` indica que no hay una venta asociada; en la segunda, indica que no existe un producto correspondiente en el catálogo.

### 4. ¿Cuándo usaría FULL OUTER JOIN en un caso real de negocio?

Utilizaría `FULL OUTER JOIN` cuando necesitara comparar dos conjuntos de información y conservar todos sus registros, incluso cuando no exista una coincidencia entre ellos.

Un caso real podría ser una auditoría entre el catálogo de productos y los registros de ventas de una empresa. Esta consulta permitiría identificar tanto los productos que nunca fueron vendidos como las ventas que hacen referencia a productos inexistentes en el catálogo.

En este ejercicio, `FULL OUTER JOIN` permite reunir los tres escenarios:

- Productos que tienen ventas asociadas.
- Productos que no registran ventas.
- Ventas cuyo producto no existe en el catálogo.

De esta manera, se obtiene una vista integral de la información, útil para detectar inconsistencias y facilitar el control y la auditoría de los datos.

## Conclusión

Esta práctica permitió comprender cómo los diferentes tipos de Outer JOIN ayudan a analizar relaciones entre tablas sin perder información relevante.

Cada tipo de JOIN responde a una necesidad distinta: `LEFT JOIN` conserva todos los productos, `RIGHT JOIN` conserva todas las ventas y `FULL OUTER JOIN` permite analizar ambos conjuntos de información de manera completa.
