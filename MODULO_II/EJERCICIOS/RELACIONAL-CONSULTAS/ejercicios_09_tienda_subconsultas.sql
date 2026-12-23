-- *** BBDD 03_tienda ***
-- *** Subconsultas (En la cláusula WHERE) ***

-- *** Con operadores básicos de comparación ***
-- Devuelve todos los productos del fabricante Lenovo. (Utilizando al menos una subconsulta).
SELECT producto
FROM productos
WHERE fk_fabricante = (SELECT id_fabricante 
	   				   FROM fabricantes
	   				   WHERE LOWER(fabricante) = 'Lenovo');
-- Devuelve todos los datos de los productos que tienen el mismo precio que el producto más caro del fabricante Lenovo.
-- (Utilizando al menos una subconsulta).
SELECT * FROM productos 
WHERE precio = (SELECT MAX(precio)
				FROM productos 
				JOIN fabricantes ON fk_fabricante = id_fabricante 
				WHERE fabricante = 'Lenovo');
-- Lista el nombre del producto más caro del fabricante Lenovo.
SELECT producto
FROM productos
WHERE fk_fabricante = (SELECT id_fabricante
					   FROM fabricantes
					   WHERE fabricante = 'Lenovo')
AND precio = (SELECT MAX(precio)
			  FROM productos
			  WHERE fk_fabricante = (SELECT id_fabricante
									 FROM fabricantes
									 WHERE fabricante = 'Lenovo'));
-- Lista el nombre del producto más barato del fabricante Hewlett-Packard.
SELECT producto 
FROM productos 
JOIN fabricantes ON fk_fabricante = id_fabricante
WHERE fabricante = 'Hewlett-Packard'
AND precio = (SELECT MIN(precio)
			  FROM productos
			  JOIN fabricantes ON fk_fabricante = id_fabricante 
			  WHERE fabricante = 'Hewlett-Packard'); 
-- Devuelve todos los productos de la base de datos que tienen un precio mayor o igual al producto más caro del fabricante Lenovo.
SELECT producto
FROM productos
WHERE precio >= (SELECT MAX(precio)
				 FROM productos
				 JOIN fabricantes ON fk_fabricante = id_fabricante
				 WHERE fabricante = 'Lenovo');
-- Lista todos los productos del fabricante Asus que tienen un precio superior al precio medio de todos sus productos.
SELECT producto
FROM productos
JOIN fabricantes ON fk_fabricante = id_fabricante 
WHERE fabricante = 'Asus'
AND precio > (SELECT AVG(precio)
			  FROM productos
			  JOIN fabricantes ON fk_fabricante = id_fabricante
			  WHERE fabricante = 'Asus');

-- *** Subconsultas con ALL y ANY ***
-- Devuelve el producto más caro que existe en la tabla producto sin hacer uso de MAX, ORDER BY ni LIMIT.
SELECT producto
FROM productos
WHERE precio >= ALL (SELECT precio FROM productos);
-- Devuelve el producto más barato que existe en la tabla producto sin hacer uso de MIN, ORDER BY ni LIMIT.
	-- Por favor, no copiar y pegar del anterior. Volver a pensarlo y escribirlo completo!!!
SELECT producto
FROM productos 
WHERE precio <= ALL (SELECT precio FROM productos); 
-- Devuelve los nombres de los fabricantes que tienen productos asociados. (Utilizando ALL o ANY).
SELECT fabricante
FROM fabricantes
WHERE id_fabricante = ANY (SELECT fk_fabricante 
					  	   FROM productos);
-- Devuelve los nombres de los fabricantes que no tienen productos asociados. (Utilizando ALL o ANY).
SELECT fabricante
FROM fabricantes
WHERE id_fabricante <> ALL (SELECT fk_fabricante 
					  	    FROM productos
					   	    WHERE fk_fabricante IS NOT NULL);

-- *** Subconsultas con IN y NOT IN ***
-- Devuelve los nombres de los fabricantes que tienen productos asociados. (Utilizando IN o NOT IN).
SELECT fabricante
FROM fabricantes 
WHERE id_fabricante IN (SELECT fk_fabricante
						FROM productos);
-- Devuelve los nombres de los fabricantes que no tienen productos asociados. (Utilizando IN o NOT IN).
SELECT fabricante
FROM fabricantes 
WHERE id_fabricante NOT IN (SELECT fk_fabricante
							FROM productos);
-- *** Subconsultas con EXISTS y NOT EXISTS ***
-- Devuelve los nombres de los fabricantes que tienen productos asociados. (Utilizando EXISTS o NOT EXISTS).
SELECT fabricante
FROM fabricantes 
WHERE EXISTS (SELECT * 
			  FROM productos
			  WHERE fk_fabricante = id_fabricante);
-- Devuelve los nombres de los fabricantes que no tienen productos asociados. (Utilizando EXISTS o NOT EXISTS).
SELECT fabricante
FROM fabricantes 
WHERE NOT EXISTS (SELECT *
			  	  FROM productos
				  WHERE fk_fabricante = id_fabricante);
-- *** Subconsultas correlacionadas ***
-- Lista el nombre de cada fabricante con el nombre y el precio de su producto más caro.
SELECT fabricante, producto, precio
FROM productos 
JOIN fabricantes ON fk_fabricante = id_fabricante 
WHERE precio = (SELECT MAX(precio)
				FROM productos
				WHERE fk_fabricante = id_fabricante);				
-- Devuelve un listado de todos los productos que tienen un precio mayor o igual a la media de todos los productos de su mismo fabricante.
SELECT producto, precio
FROM productos
WHERE precio >= (SELECT AVG(precio)
				 FROM productos
				 WHERE fk_fabricante = fk_fabricante);









