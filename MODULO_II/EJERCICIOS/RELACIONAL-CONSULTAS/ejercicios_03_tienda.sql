-- BBDD 03_tienda:
-- Lista el nombre de todos los productos que hay en la tabla productos.
SELECT producto FROM productos;
-- Lista los nombres y los precios de todos los productos de la tabla productos.
SELECT producto, precio FROM productos;
-- Lista todas las columnas de la tabla producto.
SELECT * FROM productos;
-- Lista el nombre de los productos, el precio en euros y el precio en dólares estadounidenses (USD).
SELECT producto, precio ROUND(precio * 1.08, 2) FROM productos; 
-- Lista el nombre de los productos, el precio en euros y el precio en dólares estadounidenses (USD). Utiliza los siguientes alias para las columnas: nombre de producto, euros, dólares.
-- SELECT producto, "nombre de producto" precio AS euros ROUND(precio * 0.92, 2) AS dólares FROM productos;
-- Lista los nombres y los precios de todos los productos de la tabla productos, convirtiendo los nombres a mayúscula.
SELECT UPPER(producto), precio FROM productos;
-- Lista los nombres y los precios de todos los productos de la tabla productos, convirtiendo los nombres a minúscula.
SELECT LOWER(producto), precio FROM productos;
-- Lista el nombre de todos los fabricantes en una columna, y en otra columna obtenga en mayúsculas los dos primeros caracteres del nombre del fabricante.
SELECT fabricante, UPPER(LEFT(fabricante, 2)) FROM fabricantes;
select id_fabricante, fabricante, upper(substring(fabricante, -2)) from fabricantes;
select id_fabricante, fabricante, upper(substring(fabricante from 1 for 2)) from fabricantes;
select id_fabricante, fabricante, upper(substring(fabricante, 1, 2)) from fabricantes;
-- Lista los nombres y los precios de todos los productos de la tabla productos, redondeando el valor del precio.
SELECT producto, ROUND(precio) AS precio_redondeado FROM productos; 
-- Lista los nombres y los precios de todos los productos de la tabla productos, truncando el valor del precio para mostrarlo sin ninguna cifra decimal.
SELECT producto, TRUNCATE(precio, 0) AS precio_redondeado FROM productos;
-- Lista el código de los fabricantes que tienen productos en la tabla productos.
SELECT id_frabricante FROM productos WHERE producto IS NOT NULL;

-- Lista el código de los fabricantes que tienen productos en la tabla productso, eliminando los códigos que aparecen repetidos.
-- Lista los nombres de los fabricantes ordenados de forma ascendente.
-- Lista los nombres de los fabricantes ordenados de forma descendente.
-- Lista los nombres de los productos ordenados en primer lugar por el nombre de forma ascendente y en segundo lugar por el precio de forma descendente.
-- Devuelve una lista con las 5 primeras filas de la tabla fabricante.
-- Devuelve una lista con 2 filas a partir de la cuarta fila de la tabla fabricante. La cuarta fila también se debe incluir en la respuesta.
-- Lista el nombre y el precio del producto más barato. (Utilice solamente las cláusulas ORDER BY y LIMIT)
-- Lista el nombre y el precio del producto más caro. (Utilice solamente las cláusulas ORDER BY y LIMIT)
-- Lista el nombre de todos los productos del fabricante cuyo código de fabricante es igual a 2.
-- Lista el nombre de los productos que tienen un precio menor o igual a 120€.
-- Lista el nombre de los productos que tienen un precio mayor o igual a 400€.
-- Lista el nombre de los productos que no tienen un precio mayor o igual a 400€.
-- Lista todos los productos que tengan un precio entre 80€ y 300€. Sin utilizar el operador BETWEEN.
-- Lista todos los productos que tengan un precio entre 60€ y 200€. Utilizando el operador BETWEEN.
-- Lista todos los productos que tengan un precio mayor que 200€ y que el código de fabricante sea igual a 6.
-- Lista todos los productos donde el código de fabricante sea 1, 3 o 5. Sin utilizar el operador IN.
-- Lista todos los productos donde el código de fabricante sea 1, 3 o 5. Utilizando el operador IN.
-- Lista el nombre y el precio de los productos en céntimos (Habrá que multiplicar por 100 el valor del precio). Cree un alias para la columna que contiene el precio que se llame céntimos.
-- Lista los nombres de los fabricantes cuyo nombre empiece por la letra S.
-- Lista los nombres de los fabricantes cuyo nombre termine por la vocal e.
-- Lista los nombres de los fabricantes cuyo nombre contenga el carácter w.
-- Lista los nombres de los fabricantes cuyo nombre sea de 4 caracteres.
-- Devuelve una lista con el nombre de todos los productos que contienen la cadena Portátil en el nombre.
-- Devuelve una lista con el nombre de todos los productos que contienen la cadena Monitor en el nombre y tienen un precio inferior a 215 €.
-- Lista el nombre y el precio de todos los productos que tengan un precio mayor o igual a 180€. Ordene el resultado en primer lugar por el precio (en orden descendente) y en segundo lugar por el nombre (en orden ascendente).