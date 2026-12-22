-- *** BBDD 08_jardineria ***

-- 1 Devuelve el nombre de los clientes que no hayan hecho pagos y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.
SELECT nombre_cliente, nombre, o.ciudad
FROM clientes
JOIN empleados ON fk_empleado_rep_ventas = id_empleado
JOIN oficinas o ON fk_oficina = id_oficina 
LEFT JOIN pagos ON id_cliente = fk_cliente 
WHERE id_transaccion IS NULL;
-- 2 Devuelve un listado que muestre los clientes que no han realizado ningún pago y los que no han realizado ningún pedido.
SELECT DISTINCT id_cliente, nombre_cliente
FROM clientes
LEFT JOIN pagos p on p.fk_cliente = id_cliente
LEFT JOIN pedidos ped on ped.fk_cliente = id_cliente
WHERE p.id_transaccion is null or ped.id_pedido IS NULL;

SELECT DISTINCT id_cliente, nombre_cliente 
FROM clientes
WHERE NOT EXISTS (SELECT * FROM pagos WHERE fk_cliente = id_cliente)
OR NOT EXISTS (SELECT * FROM pedidos WHERE fk_cliente = id_cliente)

SELECT DISTINCT id_cliente, nombre_cliente
FROM clientes
WHERE id_cliente NOT IN (SELECT fk_cliente from pagos)
	OR id_cliente NOT IN (SELECT fk_cliente from pedidos);
    -- NOT IN es lo mismo que != ALL: EL VALOR ES DISTINTO A TODOS LOS ELEMENTOS
    
-- 3 Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.
SELECT DISTINCT nombre_cliente
FROM clientes
JOIN pagos ON id_cliente = fk_cliente;

SELECT DISTINCT id_cliente, nombre_cliente
FROM clientes
WHERE EXISTS (SELECT * FROM pagos WHERE fk_cliente = id_cliente);

SELECT DISTINCT id_cliente, nombre_cliente
FROM clientes
WHERE id_cliente IN (SELECT fk_cliente FROM pagos);
	-- IN es lo mismo que ANY: EL VALOR ES IGUAL A AL MENOS UNO DE LOS ELEMENTOS

-- 4 Calcula el número de clientes que tiene la empresa.
SELECT COUNT(id_cliente) FROM clientes;
-- 5 Devuelve el nombre del producto que tenga el precio de venta más caro.
SELECT * 
FROM productos
WHERE precio_venta = (SELECT MAX(precio_venta) FROM productos);

SELECT *
FROM productos
WHERE precio_venta >= ALL (SELECT DISTINCT precio_venta FROM productos);
-- 6 Devuelve un listado indicando todas las ciudades donde hay oficinas y el número de empleados que tiene.
SELECT ciudad, COUNT(id_empleado) AS nro_empleados
FROM oficinas
JOIN empleados ON id_oficina = fk_oficina
GROUP BY ciudad ORDER BY nro_empleados DESC;
-- 7 Devuelve un listado con el código de pedido, código de cliente, fecha esperada y fecha de entrega de los pedidos que no han sido entregados a tiempo.
SELECT id_pedido, fk_cliente, fecha_esperada, fecha_entrega
FROM pedidos 
WHERE DATEDIFF(fecha_esperada, fecha_entrega) < 0
OR fecha_entrega IS NULL AND DATEDIFF(fecha_esperada, CURRENT_DATE()) < 0;
-- 8 Devuelve un listado de los productos que nunca han aparecido en un pedido.
SELECT id_producto, nombre 
FROM productos p
JOIN pedidos ped ON p.cantidad_en_stock 

SELECT id_producto, nombre
FROM productos p 
WHERE NOT EXISTS (SELECT * FROM detalles_pedido);
-- 9 Calcula el número de clientes que no tiene asignado representante de ventas.
SELECT COUNT(id_cliente)
FROM clientes
WHERE fk_empleado_rep_ventas IS NULL;
-- 10 Devuelve un listado con el nombre, apellidos y puesto de aquellos empleados que no sean representantes de ventas.
SELECT nombre, apellido1, apellido2, puesto 
FROM empleados
WHERE puesto != 'Representante ventas';
-- 11 Devuelve un listado con todos los clientes que sean de la ciudad de Madrid y cuyo representante de ventas tenga el código de empleado 11 o 30.
SELECT id_cliente, nombre_cliente  
FROM clientes
WHERE ciudad = 'Madrid'
AND (fk_empleado_rep_ventas = '11' OR fk_empleado_rep_ventas = '30');
-- 12 Devuelve el nombre del puesto, nombre, apellidos y email del jefe de la empresa.
SELECT id_empleado, nombre, apellido1, email, puesto
FROM empleados
WHERE fk_jefe IS NULL;
-- 13 Devuelve un listado con los clientes que han realizado algún pedido pero no han realizado ningún pago, utilizando una subconsulta
SELECT id_cliente, nombre_cliente
FROM clientes
JOIN pedidos  
-- 14 Devuelve un listado con todos los pagos que se realizaron en el año 2008 mediante Paypal. Ordene el resultado de mayor a menor.
SELECT *
FROM pagos
WHERE YEAR(fecha_pago) = 2008
AND LOWER(forma_pago) = 'paypal'
ORDER BY total DESC;
-- 15 Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados que no sean representantes de ventas de
-- ningún cliente, utilizando una subconsulta
SELECT nombre, apellido1, apellido2, puesto, o.telefono
FROM empleados
JOIN oficinas o ON fk_oficina = o.id_oficina
WHERE id_empleado NOT IN (SELECT DISTINCT fk_empleado_rep_ventas 
						  FROM clientes
						  WHERE fk_empleado_rep_ventas IS NOT NULL);
-- 16 Muestra el nombre de los clientes que hayan realizado pagos junto con el nombre de sus representantes de ventas.
SELECT DISTINCT nombre_cliente, nombre
FROM clientes
JOIN pagos ON id_cliente = fk_cliente
JOIN empleados ON fk_empleado_rep_ventas = id_empleado 
WHERE puesto = 'Representante Ventas';
-- 17 Devuelve el nombre del producto del que se han vendido más unidades. (Tenga en cuenta que tendrá que calcular cuál es el número
-- total de unidades que se han vendido de cada producto a partir de los datos de la tabla detalle_pedido)
	-- Calcular la cantidad más vendida, para ello calculamos la cantidad vendida por producto:
	SELECT fk_producto, SUM(cantidad) cant
	FROM detalles_pedido  
	GROUP BY fk_producto;
	-- Ahora calculamos la cantidad vendida máxima:
	SELECT MAX(cant) cant_max
	FROM (SELECT fk_producto, SUM(cantidad) cant
		  FROM detalles_pedido
		  GROUP BY fk_producto) cantidades;
	-- Ahora buscamos el/los productos de los cuales se vendieron esa cantidad:
	SELECT id_producto, nombre, SUM(cantidad) cant
	FROM productos
	JOIN detalles_pedido ON id_producto = fk_producto 
	GROUP BY id_producto 
	HAVING cant = (SELECT MAX(cant) cant_mayor
				   FROM (SELECT fk_producto, SUM(cantidad) cant
						 FROM detalles_pedido
						 GROUP BY fk_producto) 
				   cantidades);
-- 18 Devuelve un listado que muestre los empleados que no tienen una oficina asociada y los que no tienen un cliente asociado.
	SELECT id_empleado, nombre, apellido1, apellido2
	FROM empleados
	JOIN oficinas ON fk_oficina = id_oficina 
	JOIN clientes ON id_empleado = fk_empleado_rep_ventas
	WHERE fk_oficina IS NULL
	AND fk_empleado_rep_ventas IS NULL;
-- 20 ¿Cuántos clientes existen con domicilio en la ciudad de Madrid?
SELECT COUNT(id_cliente) 
FROM clientes
WHERE ciudad = 'Madrid';
-- 21 Devuelve un listado con el código de oficina y la ciudad donde hay oficinas.
SELECT oficina, ciudad
FROM oficinas
WHERE oficina IS NOT NULL;
-- 22 Devuelve un listado con los datos de los empleados que no tienen clientes asociados y el nombre de su jefe asociado.
SELECT *
FROM empleados e
LEFT JOIN empleados e2 ON e.fk_jefe = e2.id_empleado 
WHERE NOT EXISTS (SELECT * FROM clientes
				  WHERE fk_empleado_rep_ventas = e.id_empleado);
-- 23 Devuelve el producto que más unidades tiene en stock.
SELECT id_producto, nombre, cantidad_en_stock
FROM productos
WHERE cantidad_en_stock = (SELECT MAX(cantidad_en_stock)
						   FROM productos);
-- 24 Muestra el nombre de los clientes que no hayan realizado pagos junto con el nombre de sus representantes de ventas.
SELECT DISTINCT nombre_cliente, nombre
FROM clientes
LEFT JOIN pagos ON id_cliente = fk_cliente
JOIN empleados ON fk_empleado_rep_ventas = id_empleado 
WHERE puesto = 'Representante Ventas';
-- 25 Devuelve un listado con la ciudad y el teléfono de las oficinas de España.
SELECT ciudad, telefono
FROM oficinas
WHERE LOWER(pais) = 'ESPAÑA'; 
-- 26 La facturación que ha tenido la empresa en toda la historia, indicando la base imponible, el IVA y el total facturado.
	-- La base imponible se calcula sumando el coste del producto por el número de unidades vendidas de la tabla detalles_pedido.
	-- El IVA es el 21 % de la base imponible, y el total la suma de los dos campos anteriores.
SELECT SUM(precio_venta * cantidad) AS base_imponible,
SUM(precio_venta * cantidad) * 0.21 AS IVA,
SUM(precio_venta * cantidad) * 1.21 AS Total_facturado
FROM productos
JOIN detalles_pedido ON id_producto = fk_producto;
	
	-- Con Subconsulta:

-- 27 Devuelve un listado con el nombre, apellidos y email de los empleados cuyo jefe tiene un código de jefe igual a 7.
SELECT DISTINCT e.nombre, e.apellido1, e.apellido2, e.email
FROM empleados e
JOIN empleados j ON e.id_empleado = j.fk_jefe 
WHERE j.fk_jefe = '7';
-- 28 Lista la dirección de las oficinas que tengan clientes en Fuenlabrada.
SELECT o.linea_direccion1, o.linea_direccion2
FROM oficinas o 
JOIN empleados e ON o.id_oficina = e.fk_oficina 
JOIN clientes c ON e.id_empleado = c.fk_empleado_rep_ventas 
WHERE LOWER(c.ciudad) = 'Fuenlabrada';
-- 29 Devuelve un listado de todos los pedidos que fueron rechazados en 2009.
SELECT id_pedido, fecha_pedido, estado
FROM pedidos
WHERE LOWER(estado) = 'rechazado'
AND YEAR(fecha_pedido) = 2009; 
-- 30 Devuelve un listado con todas las formas de pago que aparecen en la tabla pago.
-- (Tenga en cuenta que no deben aparecer formas de pago repetidas).
SELECT DISTINCT forma_pago
FROM pagos;
-- 31 Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
SELECT DISTINCT id_cliente, nombre_cliente
FROM clientes
LEFT JOIN pagos ON id_cliente = fk_cliente;
-- 32 Devuelve un listado con los clientes que han realizado algún pedido pero no han realizado ningún pago.
SELECT DISTINCT id_cliente, nombre_cliente
FROM clientes
JOIN pedidos ped ON id_cliente = ped.fk_cliente 
LEFT JOIN pagos p ON id_cliente = p.fk_cliente;
-- 33 Calcula la suma de la cantidad total de todos los productos que aparecen en cada uno de los pedidos.
SELECT fk_pedido AS id_pedido, SUM(cantidad) cantidades
FROM detalles_pedido
GROUP BY fk_pedido;
-- 34 Devuelve un listado de las diferentes gamas de producto que ha comprado cada cliente.
SELECT DISTINCT id_cliente, nombre_cliente, gama
FROM clientes
JOIN pedidos ped ON id_cliente = ped.fk_cliente 
JOIN detalles_pedido ON ped.id_pedido = fk_pedido 
JOIN productos pr ON fk_producto = pr.id_producto
JOIN gamas_productos ON pr.fk_gama = id_gama;
-- 35 Devuelve un listado que muestre solamente los empleados que no tienen un cliente asociado.
SELECT DISTINCT id_empleado, nombre, apellido1, apellido2
FROM empleados
LEFT JOIN clientes ON id_empleado = fk_empleado_rep_ventas;
-- 36 Devuelve un listado con los distintos estados por los que puede pasar un pedido.
SELECT DISTINCT estado
FROM pedidos;
-- 37 Devuelve un listado con todos los productos que pertenecen a la gama Ornamentales y que tienen más de 100 unidades en stock.
-- El listado deberá estar ordenado por su precio de venta, mostrando en primer lugar los de mayor precio.
SELECT id_producto, nombre, precio_venta  
FROM productos
JOIN gamas_productos ON fk_gama = id_gama 
WHERE LOWER(gama) = 'ornamentales'
AND cantidad_en_stock > 100
ORDER BY precio_venta DESC;
-- 38 Calcula el precio de venta del producto más caro y más barato en una misma consulta.
SELECT MAX(precio_venta) prod_mas_caro, MIN(precio_venta) prod_mas_barato
FROM productos;
-- 39 Devuelve el nombre de los clientes y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.
SELECT nombre_cliente, nombre AS nombre_rep_ventas, o.ciudad AS ciudad_of_rep
FROM clientes
JOIN empleados ON fk_empleado_rep_ventas = id_empleado 
JOIN oficinas o ON fk_oficina = o.id_oficina; 
-- 40 Devuelve el nombre de los representantes de ventas y el número de clientes al que atiende cada uno.
SELECT id_empleado, nombre, apellido1, COUNT(id_cliente) cant_clientes
FROM empleados
JOIN clientes ON id_cliente = fk_empleado_rep_ventas 
GROUP BY fk_empleado_rep_ventas;
-- 41 Devuelve el nombre del cliente, el nombre y primer apellido de su representante de ventas y el número
-- de teléfono de la oficina del representante de ventas, de aquellos clientes que no hayan realizado ningún pago.
SELECT nombre_cliente, nombre AS nombre_rep_ventas, apellido1, o.telefono
FROM clientes 
JOIN empleados ON fk_empleado_rep_ventas = id_empleado 
JOIN oficinas o ON fk_oficina = id_oficina
WHERE NOT EXISTS (SELECT * 
				  FROM pagos 
				  WHERE id_cliente = fk_cliente);
-- 42 Devuelve el nombre de los clientes que hayan hecho pedidos en 2008 ordenados alfabéticamente de menor a mayor.
SELECT DISTINCT nombre_cliente
FROM clientes
JOIN pedidos ON id_cliente = fk_cliente 
WHERE YEAR(fecha_pedido) = 2008
ORDER BY nombre_cliente;
-- 43 Devuelve el nombre, los apellidos y el email de los empleados que están a cargo de Alberto Soria.
SELECT e.nombre, e.apellido1, e.apellido2, e.email
FROM empleados e
JOIN empleados j ON e.fk_jefe = j.id_empleado
WHERE (j.nombre, j.apellido1) = ('Alberto', 'Soria');
-- 44 Devuelve un listado de los productos que han aparecido en un pedido alguna vez.
SELECT DISTINCT id_producto, nombre
FROM productos
JOIN detalles_pedido ON id_producto = fk_producto;
-- 45 Devuelve el nombre de los clientes que han hecho pagos y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.
SELECT DISTINCT nombre_cliente, e.nombre AS nombre_rep_ventas, o.ciudad 
FROM clientes
JOIN pagos ON id_cliente = fk_cliente
JOIN empleados e ON fk_empleado_rep_ventas = id_empleado 
JOIN oficinas o ON fk_oficina = id_oficina 
WHERE puesto = 'Representante Ventas';
-- 46 Devuelve un listado de los 20 productos más vendidos y el número total de unidades que se han vendido de cada uno.
	-- El listado deberá estar ordenado por el número total de unidades vendidas.
SELECT id_producto, nombre, SUM(cantidad) cant
FROM productos
JOIN detalles_pedido ON id_producto = fk_producto 
GROUP BY id_producto 
HAVING cant IN (SELECT *
				FROM (SELECT DISTINCT SUM(cant)
					  FROM detalles_pedido
					  GROUP BY fk_producto 
					  ORDER BY cant DESC LIMIT 20) cantidades)
ORDER BY cant DESC;

SELECT id_producto, nombre, ranking, cant
FROM (SELECT fk_producto, SUM(cantidad) cant, DENSE_RANK() OVER(ORDER BY SUM(cantidad) DESC) ranking
	  FROM detalles_pedido
	  GROUP BY fk_producto) ranking
JOIN productos ON fk_producto = id_producto 
WHERE ranking <= 20;
-- 47 Devuelve el listado de clientes donde aparezca el nombre del cliente, el nombre y primer apellido de su representante de ventas y la ciudad donde está su oficina.
SELECT nombre_cliente, nombre AS nombre_rep_ventas, apellido1, o.ciudad 
FROM clientes
JOIN empleados ON fk_empleado_rep_ventas = id_empleado
JOIN oficinas o ON fk_oficina = id_oficina;
-- 48 Devuelve un listado con el código de cliente de aquellos clientes que realizaron algún pago en 2008. Tenga en cuenta que deberá eliminar aquellos códigos de cliente que aparezcan repetidos.
-- Resuelva la consulta: Utilizando la función YEAR de MySQL., Utilizando la función DATE_FORMAT de MySQL., Sin utilizar ninguna de las funciones anteriores.
SELECT DISTINCT id_cliente, nombre_cliente
FROM clientes
JOIN pedidos ON id_cliente = fk_cliente 
WHERE YEAR(fecha_pedido) = 2008;

SELECT DISTINCT id_cliente, nombre_cliente
FROM clientes
JOIN pedidos ON id_cliente = fk_cliente 
WHERE DATE_FORMAT(fecha_pedido, '%Y') = 2008; 

SELECT DISTINCT id_cliente, nombre_cliente
FROM clientes
JOIN pedidos ON id_cliente = fk_cliente 
WHERE fecha_pedido BETWEEN '2007-12-01' AND '2008-12-31';
-- 49 Obtén un listado con el nombre de cada cliente y el nombre y apellido de su representante de ventas.
SELECT nombre_cliente, nombre AS nombre_rep_ventas, apellido1
FROM clientes
JOIN empleados ON fk_empleado_rep_ventas = id_empleado;
-- 50 Calcula la fecha del primer y último pago realizado por cada uno de los clientes. 
-- El listado deberá mostrar el nombre y los apellidos de cada cliente.
SELECT nombre_contacto, apellido_contacto, MIN(fecha_pago) AS primer_pago, MAX(fecha_pago) AS ultimo_pago
FROM clientes
JOIN pagos ON id_cliente = fk_cliente
GROUP BY id_cliente, nombre_contacto, apellido_contacto
ORDER BY nombre_contacto;
-- 51 Los clientes cuyo límite de crédito sea mayor que los pagos que haya realizado. (Sin utilizar INNER JOIN).
SELECT id_cliente, nombre_cliente
FROM clientes
WHERE limite_credito > (SELECT SUM(total)
						FROM clientes 
						JOIN pagos ON id_cliente = fk_cliente);
-- 52 Devuelve un listado con el nombre de los empleados junto con el nombre de sus jefes.
SELECT e.nombre AS nombre_empleado, j.nombre AS nombre_jefe
FROM empleados e 
JOIN empleados j ON e.fk_jefe = j.id_empleado;
-- 53 ¿Cuántos pedidos hay en cada estado? Ordena el resultado de forma descendente por el número de pedidos.
SELECT estado, COUNT(*) AS nro_pedidos
FROM pedidos
GROUP BY estado
ORDER BY nro_pedidos DESC;
-- 54 Devuelve las oficinas donde no trabajan ninguno de los empleados que hayan sido los representantes de ventas de algún cliente
-- que haya realizado la compra de algún producto de la gama Frutales.
SELECT id_oficina, oficina
FROM oficinas
WHERE id_oficina NOT IN (
						SELECT DISTINCT fk_oficina
						FROM empleados
						JOIN clientes ON id_cliente = fk_empleado_rep_ventas 
						JOIN pedidos ON id_cliente = fk_cliente
						JOIN detalles_pedido ON id_pedido = fk_pedido
						JOIN productos ON fk_producto = id_producto
						JOIN gamas_productos ON fk_gama = id_gama 
						WHERE fk_oficina IS NOT NULL
						AND LOWER(gama) = 'frutales');
-- 55 Devuelve un listado con el nombre de los todos los clientes españoles.
SELECT id_cliente, nombre_cliente 
FROM clientes
WHERE LOWER(pais) = 'spain';
-- 56 Devuelve un listado que muestre solamente los empleados que no tienen un cliente asociado junto con los datos de la oficina donde trabajan.
SELECT id_empleado, nombre, apellido1, apellido2, oficinas.* 
FROM empleados
LEFT JOIN clientes ON id_empleado = fk_empleado_rep_ventas
JOIN oficinas ON fk_oficina = id_oficina
WHERE fk_empleado_rep_ventas IS NULL;
-- 57 Devuelve el producto que menos unidades tiene en stock.
SELECT id_producto, nombre, cantidad_en_stock
FROM productos
WHERE cantidad_en_stock = (
	SELECT MIN(cantidad_en_stock)
	FROM productos);
-- 58 Calcula cuántos clientes tiene cada una de las ciudades que empiezan por M
SELECT ciudad, COUNT(*) AS nro_clientes
FROM clientes
WHERE ciudad LIKE 'M%'
GROUP BY ciudad
ORDER BY ciudad;
-- 59 Devuelve un listado de todos los pedidos que han sido entregados en el mes de enero de cualquier año.
SELECT id_pedido, estado, fecha_entrega 
FROM pedidos
WHERE LOWER(estado) = 'entregado'
AND DATE_FORMAT(fecha_entrega, '%m') = 01;
-- 60 ¿Cuál fue el pago medio en 2009?
SELECT AVG(total) AS pago_medio_2009
FROM pagos 
WHERE YEAR(fecha_pago) = 2009; 
-- 61 Devuelve el nombre del cliente con mayor límite de crédito.
SELECT nombre_cliente, limite_credito
FROM clientes
WHERE limite_credito = (SELECT MAX(limite_credito)
						FROM clientes);
-- 62 Devuelve el listado de clientes indicando el nombre del cliente y cuántos pedidos ha realizado. Tenga en cuenta que pueden existir clientes que no han realizado ningún pedido.
SELECT nombre_cliente, COUNT(id_pedido)
FROM clientes 
LEFT JOIN pedidos ON id_cliente = fk_cliente
GROUP BY nombre_cliente
ORDER BY nombre_cliente;
-- 63 Devuelve un listado de los productos que nunca han aparecido en un pedido. El resultado debe mostrar el nombre y la descripción.
SELECT nombre, descripcion
FROM productos
LEFT JOIN detalles_pedido ON id_producto = fk_producto 
WHERE fk_producto IS NULL;
-- 64 Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados que no sean representante de ventas de ningún cliente.
SELECT id_empleado, nombre, apellido1, apellido2, puesto, o.telefono
FROM empleados
JOIN oficinas o ON fk_oficina = id_oficina
LEFT JOIN clientes ON id_empleado = fk_empleado_rep_ventas
WHERE fk_empleado_rep_ventas IS NULL
AND LOWER(puesto) != 'Representante ventas';
-- 65 Devuelve un listado que muestre el nombre de cada empleado, el nombre de su jefe y el nombre del jefe de su jefe.
SELECT e.nombre, e.apellido1, e.apellido2, j.nombre AS nombre_jefe, j.apellido1, j.apellido2, jj.nombre AS nombre_jefe_del_jefe ,jj.apellido1, jj.apellido2  
FROM empleados e 
JOIN empleados j ON j.id_empleado = e.fk_jefe 
JOIN empleados jj ON j.fk_jefe = jj.id_empleado;
-- 66 Muestre la suma total de todos los pagos que se realizaron para cada uno de los años que aparecen en la tabla pagos.
SELECT YEAR(fecha_pago) AS anyo_pago, SUM(total) AS total_pagos
FROM pagos
GROUP BY YEAR(fecha_pago)
ORDER BY anyo_pago;
-- 67 Devuelve un listado que muestre solamente los clientes que no han realizado ningún pedido.
SELECT id_cliente, nombre_cliente
FROM clientes
LEFT JOIN pedidos ON id_cliente = fk_cliente 
WHERE id_pedido IS NULL;
-- 68 Devuelve el nombre del cliente con mayor límite de crédito utilizando una subconsulta
SELECT id_cliente, nombre_cliente, limite_credito
FROM clientes
WHERE limite_credito = (SELECT MAX(limite_credito)
						FROM clientes)
GROUP BY id_cliente;
-- 69 Devuelve un listado con el código de pedido, código de cliente, fecha esperada y fecha de entrega de los pedidos cuya fecha de entrega ha sido al menos dos días antes de la fecha esperada.
-- Utilizando la función ADDDATE de MySQL., Utilizando la función DATEDIFF de MySQL., ¿Sería posible resolver esta consulta utilizando el operador de suma + o resta -?
SELECT id_pedido, id_cliente, fecha_esperada, fecha_entrega
FROM pedidos
JOIN clientes ON fk_cliente = id_cliente 
WHERE ADDDATE(fecha_esperada, -2) >= fecha_entrega;
SELECT id_pedido, id_cliente, fecha_esperada, fecha_entrega
FROM pedidos
JOIN clientes ON fk_cliente = id_cliente 
WHERE DATEDIFF(fecha_esperada, fecha_entrega) >= 2;
SELECT id_pedido, id_cliente, fecha_esperada, fecha_entrega
FROM pedidos
JOIN clientes ON fk_cliente = id_cliente 
WHERE fecha_esperada - fecha_entrega >= 2;
-- 70 Devuelve el nombre, apellido1 y cargo de los empleados que no representen a ningún cliente.
SELECT nombre, apellido1, puesto
FROM empleados
LEFT JOIN clientes ON fk_empleado_rep_ventas = id_empleado;
-- 71 Devuelve el nombre del producto que tenga el precio de venta más caro utilizando una subconsulta
SELECT nombre, precio_venta 
FROM productos
WHERE precio_venta = (SELECT MAX(precio_venta)
					  FROM productos);
-- 72 Devuelve un listado con los nombres de los clientes y el total pagado por cada uno de ellos. Tenga en cuenta que pueden existir clientes que no han realizado ningún pago.
SELECT nombre_cliente, SUM(total) AS total_pagado
FROM clientes
LEFT JOIN pagos ON id_cliente = fk_cliente
GROUP BY nombre_cliente
ORDER BY nombre_cliente; 
-- 73 ¿Cuántos clientes tiene cada país?
SELECT pais, COUNT(id_cliente) AS nro_clientes
FROM clientes
GROUP BY pais; 
-- 75 Lista las ventas totales de los productos que hayan facturado más de 3000 euros. Se mostrará el nombre, unidades vendidas, total facturado y total facturado con impuestos (21% IVA).
SELECT nombre, SUM(cantidad) AS uds_vendidas, SUM(cantidad * precio_unidad) AS total_facturado, SUM(cantidad * precio_unidad) * 1.21 AS total_con_IVA
FROM detalles_pedido 
JOIN productos ON fk_producto = id_producto
GROUP BY nombre
HAVING total_facturado > 3000
ORDER BY total_facturado;
-- 76 Calcula el número de productos diferentes que hay en cada uno de los pedidos.
SELECT DISTINCT fk_pedido, SUM(cantidad)
FROM detalles_pedido
GROUP BY fk_producto;
-- 77 ¿Cuántos empleados hay en la compañía?
SELECT COUNT(id_empleado)
FROM empleados;
-- 78 Devuelve el nombre de los clientes a los que no se les ha entregado a tiempo un pedido.
SELECT DISTINCT nombre_cliente 
FROM clientes
LEFT JOIN pedidos ON id_cliente = fk_cliente 
WHERE fecha_entrega > fecha_esperada
ORDER BY nombre_cliente;
-- 79 Devuelve un listado que muestre solamente los empleados que no tienen una oficina asociada.
SELECT id_empleado, nombre, apellido1, apellido2
FROM empleados
WHERE fk_oficina IS NULL;
	-- para comprobar si fk_oficina admite NULL o no (tipo de relación en DER)
	DESCRIBE empleados; -- Null = NO, no admite, así que la consulta de arriba es correcta, no devuelve ninguno.

-- *** Vistas ***
-- 80 Escriba una vista que se llame listado_pagos_clientes que muestre un listado donde aparezcan todos los clientes y los pagos que ha realizado cada uno de ellos.
-- La vista deberá tener las siguientes columnas: nombre y apellidos del cliente concatenados, teléfono, ciudad, pais, fecha_pago, total del pago, id de la transacción
CREATE VIEW listado_pagos_clientes AS 
SELECT CONCAT_WS(' ', nombre_contacto, apellido_contacto) AS nombre_apellidos, telefono, ciudad, pais, fecha_pago, total AS total_pago, id_transaccion
FROM clientes
LEFT JOIN pagos ON id_cliente = fk_cliente;

-- 81 Escriba una vista que se llame listado_pedidos_clientes que muestre un listado donde aparezcan todos los clientes y los pedidos que ha realizado cada uno de ellos.
-- La vista debe tener las siguientes columnas: nombre y apellidos del cliente concatendados, teléfono, ciudad, pais, código del pedido, fecha del pedido, fecha esperada,
-- fecha de entrega y la cantidad total del pedido, que será la suma del producto de todas las cantidades por el precio de cada unidad, que aparecen en cada línea de pedido.
CREATE VIEW listado_pedidos_clientes AS
SELECT CONCAT_WS(' ', nombre_contacto, apellido_contacto) AS nombre_apellidos, telefono, ciudad, pais, id_pedido, fecha_pedido, fecha_esperada, fecha_entrega,
SUM(cantidad * precio_unidad) AS cant_total_pedido
FROM clientes 
LEFT JOIN pedidos ON id_cliente = fk_cliente 
LEFT JOIN detalles_pedido ON id_pedido = fk_pedido
GROUP BY id_cliente, id_pedido;
-- 82 Utilice las vistas que ha creado en los pasos anteriores para devolver un listado de los clientes de la ciudad de Madrid que han realizado pagos.
SELECT nombre_apellidos, ciudad
FROM listado_pagos_clientes 
WHERE LOWER(ciudad) = 'Madrid'; 
-- 83 Utilice las vistas que ha creado en los pasos anteriores para devolver un listado de los clientes que todavía no han recibido su pedido.
SELECT DISTINCT nombre_apellidos, fecha_esperada
FROM listado_pedidos_clientes
WHERE fecha_entrega IS NULL
AND id_pedido IS NOT NULL;
-- 84 Utilice las vistas que ha creado en los pasos anteriores para calcular el número de pedidos que ha realizado cada uno de los clientes.
SELECT nombre_apellidos, COUNT(id_pedido) AS nro_pedidos
FROM listado_pedidos_clientes
GROUP BY nombre_apellidos;
-- 85 Utilice las vistas que ha creado en los pasos anteriores para calcular el valor del pedido máximo y mínimo que ha realizado cada cliente.
SELECT nombre_apellidos, MAX(cant_total_pedido) AS ped_max, MIN(cant_total_pedido) AS ped_min
FROM listado_pedidos_clientes
GROUP BY nombre_apellidos
ORDER BY nombre_apellidos;

