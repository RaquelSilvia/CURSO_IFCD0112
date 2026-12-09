-- Cantidad de productos por fabricante:
SELECT id_fabricante, fabricante, COUNT(id_producto) cant FROM productos JOIN fabricantes ON fk_fabricante = id_fabricante GROUP BY fk_fabricante;
-- Agrupado por fabricante, contando sus productos, precio medio, mínimo y máximo:
SELECT id_fabricante, fabricante, COUNT(id_producto) cant, AVG(precio) media_precio, MIN(precio) minimo, MAX(precio) maximo FROM productos 
JOIN fabricantes ON fk_fabricante = id_fabricante GROUP BY fk_fabricante;
-- Todos menos Samsung: 
SELECT id_fabricante, fabricante, COUNT(id_producto) cant, AVG(precio) media_precio, MIN(precio) minimo, MAX(precio) maximo FROM productos 
JOIN fabricantes ON fk_fabricante = id_fabricante WHERE fabricante != 'Samsung' GROUP BY fk_fabricante;
-- Sólo los que tengan más de 1 producto, UTILIZAMOS HAVING:
SELECT id_fabricante, fabricante, COUNT(id_producto) cant, AVG(precio) media_precio, MIN(precio) minimo, MAX(precio) maximo FROM productos 
JOIN fabricantes ON fk_fabricante = id_fabricante WHERE fabricante != 'Samsung' GROUP BY fk_fabricante HAVING cant > 1 ORDER BY id_fabricante;
-- Incluir los fabricantes que no tienen productos:
SELECT id_fabricante, fabricante, COUNT(id_producto) cant, AVG(precio) media_precio, MIN(precio) minimo, MAX(precio) maximo FROM productos
RIGHT JOIN fabricantes on fk_fabricante = id_fabricante WHERE fabricante != 'Samsung' GROUP BY id_fabricante -- HAVING cant > 1
ORDER BY id_fabricante;