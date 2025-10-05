-- ...::: 1.4.4 CONSULTAS SOBRE UNA TABLA :::... --

-- 1) Devuelve un listado con el código de oficina y la ciudad donde hay oficinas.
Select codigo_oficina as "Código Oficina", ciudad
from oficina;

-- 2) Devuelve un listado con la ciudad y el teléfono de las oficinas de España.
Select ciudad, telefono from oficina
where pais = "España";

-- 3) Devuelve un listado con el nombre, apellido y email de los empleados cuyo jefe tiene un código de jefe igual a 7
Select concat(ifnull(nombre," ")," ",
			  ifnull(apellido1," ")," ",
              ifnull(apellido2," ")," ") as Empleado,
email from empleado
where codigo_jefe = 7;       

-- 4) Devuelve el nombre del puesto, nombre, apellidos y email del jefe de la empresa.
Select puesto, concat(ifnull(nombre," ")," ",
					  ifnull(apellido1," ")," ",
                      ifnull(apellido2," ")," ") as Empleado,
email from empleado 
where codigo_empleado = 1;

-- 5) Devuelve un listado con el nombre, apellidos y puesto de aquellos empleados que no sean representantes de ventas.
Select concat(ifnull(nombre," ")," ",
			  ifnull(apellido1," ")," ",
              ifnull(apellido2," ")," ") as Empleados,
puesto from empleado
where not puesto = "representante ventas";

-- 6) Devuelve un listado con el nombre de los todos los clientes españoles.
Select nombre_cliente
from cliente
where pais = 'Spain';

-- 7) Devuelve un listado con los distintos estados por los que puede pasar un pedido.
Select distinct estado 
from pedido;

-- 8) Devuelve un listado con el código de cliente de aquellos clientes que realizaron algún pago en 2008.
--    Tenga en cuenta que deberá eliminar aquellos códigos de cliente que aparezcan repetidos. Resuelva la consulta:
-- 		• Utilizando la función YEAR de MySQL.
		Select distinct a.codigo_cliente 
        from cliente a inner join pago b 
        on a.codigo_cliente = b.codigo_cliente
        where year(b.fecha_pago) = 2008;

-- 		• Utilizando la función DATE_FORMAT de MySQL.
		Select distinct a.codigo_cliente 
        from cliente a inner join pago b 
        on a.codigo_cliente = b.codigo_cliente
        where date_format(b.fecha_pago,"%Y") = 2008;

-- 		• Sin utilizar ninguna de las funciones anteriores.
		Select distinct a.codigo_cliente 
        from cliente a inner join pago b 
        on a.codigo_cliente = b.codigo_cliente
        where b.fecha_pago like "2008%";
        
-- 9) Devuelve un listado con el código de pedido, código de cliente, fecha esperada y fecha de entrega de los pedidos que no han sido entregados a tiempo.
Select codigo_pedido, codigo_cliente, 
fecha_esperada, fecha_entrega from pedido
where fecha_entrega > fecha_esperada;

-- 10) Devuelve un listado con el código de pedido, código de cliente, fecha esperada y fecha de entrega de los pedidos cuya fecha de entrega ha sido al menos dos días antes de la fecha esperada
-- 		• Utilizando la función ADDDATE de MySQL.
		Select codigo_pedido, codigo_cliente, 
		fecha_esperada, fecha_entrega from pedido
        where fecha_entrega <= adddate(fecha_esperada, interval -2 day);
                
-- 		• Utilizando la función DATEDIFF de MySQL.
		Select codigo_pedido, codigo_cliente, 
		fecha_esperada, fecha_entrega from pedido
        where datediff(fecha_esperada,fecha_entrega)>=2;

-- 		• ¿Sería posible resolver esta consulta utilizando el operador de suma + o resta -?
		Select codigo_pedido, codigo_cliente, 
		fecha_esperada, fecha_entrega from pedido
        where fecha_entrega <= fecha_esperada - interval 2 day;

-- 11) Devuelve un listado de todos los pedidos que fueron rechazados en 2009.
Select * from pedido
where estado = "rechazado" 
and year(fecha_pedido) = 2009;

-- 12) Devuelve un listado de todos los pedidos que han sido entregados en el mes de enero de cualquier año.
Select * from pedido
where estado = "Entregado"
and month(fecha_entrega)= 01;

-- 13) Devuelve un listado con todos los pagos que se realizaron en el año 2008 mediante Paypal. Ordene el resultado de mayor a menor.
Select * from pago
where year(fecha_pago) = 2008 and forma_pago = "paypal";

-- 14) Devuelve un listado con todas las formas de pago que aparecen en la tabla pago. Tenga en cuenta que no deben aparecer formas de pago repetidas.
select distinct forma_pago 
as "Formas de Pago" 
from pago;

-- 15) Devuelve un listado con todos los productos que pertenecen a la gama Ornamentales y que tienen más de 100 unidades en stock.
--     El listado deberá estar ordenado por su precio de venta, mostrando en primer lugar los de mayor precio.
Select * from producto 
where gama = "Ornamentales" and cantidad_en_stock > 100
Order by precio_venta desc;

-- 16. Devuelve un listado con todos los clientes que sean de la ciudad de Madrid y cuyo representante de ventas tenga el código de empleado 11 o 30.
Select * from cliente
where ciudad = "Madrid" and 
codigo_empleado_rep_ventas in (11,30);

-- ...::: 1.4.5 Consultas multitabla (Composición interna) :::... --

-- Resuelva todas las consultas utilizando la sintaxis de SQL1 y SQL2.
-- Las consultas con sintaxis de SQL2 se deben resolver con INNER JOIN y NATURAL JOIN.

-- 1) Obtén un listado con el nombre de cada cliente y el nombre y apellido de su representante de ventas.
Select nombre_cliente as Cliente, 
concat(ifnull(nombre," ")," ",
	   ifnull(apellido1," ")," ",
       ifnull(apellido2," ")," ") as "Representante de Venta"
from cliente a inner join empleado b on
a.codigo_empleado_rep_ventas = b.codigo_empleado;

-- 2) Muestra el nombre de los clientes que hayan realizado pagos junto con el nombre de sus representantes de ventas.
Select a.nombre_cliente as Cliente, 
concat(ifnull(b.nombre,"")," ",
	   ifnull(b.apellido1,"")," ",
       ifnull(b.apellido2,"")," ") as "Representante de Venta"
from cliente a inner join empleado b on
a.codigo_empleado_rep_ventas = b.codigo_empleado
where a.codigo_cliente in (select codigo_cliente from pago); 

-- 3) Muestra el nombre de los clientes que no hayan realizado pagos junto con el nombre de sus representantes de ventas.
Select a.nombre_cliente as Cliente, 
concat(ifnull(b.nombre,"")," ",
	   ifnull(b.apellido1,"")," ",
       ifnull(b.apellido2,"")," ") as "Representante de Venta"
from cliente a inner join empleado b on
a.codigo_empleado_rep_ventas = b.codigo_empleado
where a.codigo_cliente not in (select codigo_cliente from pago); 

-- 4) Devuelve el nombre de los clientes que han hecho pagos y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.
Select b.nombre_cliente as Cliente, 
concat(ifnull(a.nombre,"")," ",
	   ifnull(a.apellido1,"")," ",
       ifnull(a.apellido2,"")," ") as "Representante de Venta",
c.ciudad from empleado a
inner join cliente b on a.codigo_empleado = b.codigo_empleado_rep_ventas
inner join oficina c on a.codigo_oficina = c.codigo_oficina
where b.codigo_cliente in (select codigo_cliente from pago); 

-- 5) Devuelve el nombre de los clientes que no hayan hecho pagos y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.
Select distinct b.nombre_cliente as Cliente, -- revisar
concat(ifnull(a.nombre,"")," ",
	   ifnull(a.apellido1,"")," ",
       ifnull(a.apellido2,"")," ") as "Representante de Venta",
c.ciudad from empleado a
inner join cliente b on a.codigo_empleado = b.codigo_empleado_rep_ventas
inner join oficina c on a.codigo_oficina = c.codigo_oficina
where b.codigo_cliente not in (select codigo_cliente from pago); 

-- 6) Lista la dirección de las oficinas que tengan clientes en Fuenlabrada.
Select distinct concat(ifnull(b.linea_direccion1,"")," ",
					   ifnull(b.linea_direccion2,""),", ",
                       ifnull(b.ciudad,""),", ",
                       ifnull(b.pais,"")," ") as "Dirección Oficinas"
from empleado a 
inner join oficina b on a.codigo_oficina = b.codigo_oficina
inner join cliente c on a.codigo_empleado = c.codigo_empleado_rep_ventas
where c.ciudad ="Fuenlabrada";

-- 7) Devuelve el nombre de los clientes y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.
select b.nombre_cliente as Cliente,
concat(ifnull(a.nombre,''),' ',
	   ifnull(a.apellido1,''),' ',
       ifnull(a.apellido2,''),' ') as "Representante de Venta",
       c.ciudad as "Oficina"
from empleado a
inner join cliente b on a.codigo_empleado = b.codigo_empleado_rep_ventas
inner join oficina c on a.codigo_oficina = c.codigo_oficina;

-- 8) Devuelve un listado con el nombre de los empleados junto con el nombre de sus jefes.
select concat(ifnull(a.nombre,''),' ',
			  ifnull(a.apellido1,''),' ',
              ifnull(a.apellido2,''),' ') as Empleados,
	   concat(ifnull(b.nombre,''),' ',
			  ifnull(b.apellido1,''),' ',
              ifnull(b.apellido2,''),' ') as Jefes
from empleado a
left join empleado b on a.codigo_jefe = b.codigo_empleado;

-- 9) Devuelve un listado que muestre el nombre de cada empleados, el nombre de su jefe y el nombre del jefe de sus jefe.
select concat(ifnull(a.nombre,''),' ',
			  ifnull(a.apellido1,''),' ',
              ifnull(a.apellido2,''),' ') as Empleados,
	   concat(ifnull(b.nombre,''),' ',
			  ifnull(b.apellido1,''),' ',
              ifnull(b.apellido2,''),' ') as Jefes,
	   concat(ifnull(c.nombre,''),' ',
			  ifnull(c.apellido1,''),' ',
              ifnull(c.apellido2,''),' ') as "Jefe Superior"
from empleado a
left join empleado b on a.codigo_jefe = b.codigo_empleado
left join empleado c on b.codigo_jefe = c.codigo_empleado;

-- 10) Devuelve el nombre de los clientes a los que no se les ha entregado a tiempo un pedido.
select distinct a.nombre_cliente as Clientes
from cliente a
inner join pedido b on a.codigo_cliente = b.codigo_cliente
where b.fecha_entrega > b.fecha_esperada;

-- 11) Devuelve un listado de las diferentes gamas de producto que ha comprado cada cliente.
Select distinct d.nombre_cliente as "Clientes", b.gama as "Gama de productos"
from detalle_pedido a
inner join producto b on a.codigo_producto = b.codigo_producto
inner join pedido c on a.codigo_pedido = c.codigo_pedido 
inner join cliente d on c.codigo_cliente = d.codigo_cliente


-- ...::: 1.4.6 Consultas multitabla (Composición externa) :::... --

-- Resuelva todas las consultas utilizando las cláusulas LEFT JOIN, RIGHT JOIN, NATURAL LEFT JOIN Y NATURAL RIGHT JOIN.

-- 1) Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
Select a.nombre_cliente as "Clientes"
from cliente a 
natural left join pago b
where b.codigo_cliente is null;

-- 2) Devuelve un listado que muestre solamente los clientes que no han realizado ningún pedido.
Select a.nombre_cliente as "Clientes"
from cliente a
natural left join pedido b
where b.codigo_cliente is null;

-- 3) Devuelve un listado que muestre los clientes que no han realizado ningún pago y los que no han realizado ningún pedido.
select a.nombre_cliente as "Clientes"
from cliente a
natural left join pedido b 
natural left join pago c
where b.codigo_cliente is null and c.codigo_cliente is null;

-- 4) Devuelve un listado que muestre solamente los empleados que no tienen una oficina asociada.
Select concat(ifnull(a.nombre,''),' ',
			  ifnull(a.apellido1,''),' ',
              ifnull(a.apellido2,''),' ') as Empleados
from empleado a
natural left join oficina b
where b.codigo_oficina is null;

-- 5) Devuelve un listado que muestre solamente los empleados que no tienen un cliente asociado.
Select concat(ifnull(a.nombre,''),' ',
			  ifnull(a.apellido1,''),' ',
              ifnull(a.apellido2,''),' ') as Empleados
from empleado a
left join cliente b on a.codigo_empleado = b.codigo_empleado_rep_ventas
where b.codigo_empleado_rep_ventas is null;

-- 6) Devuelve un listado que muestre solamente los empleados que no tienen un cliente asociado junto con los datos de la oficina donde trabajan.
Select distinct concat(ifnull(a.nombre,''),' ',
					   ifnull(a.apellido1,''),' ',
                       ifnull(a.apellido2,''),' ') as Empleados,
				concat(ifnull(c.linea_direccion1,''),' ',
					   ifnull(c.linea_direccion2,''),', ',
                       ifnull(c.ciudad,''),', ',
                       ifnull(c.region,''),'. ',
                       ifnull(c.pais,''),' ') as Oficinas,
c.telefono as Contacto
from empleado a
left join cliente b on a.codigo_empleado = b.codigo_empleado_rep_ventas
inner join oficina c on a.codigo_oficina = c.codigo_oficina
where b.codigo_empleado_rep_ventas is null;

-- 7) Devuelve un listado que muestre los empleados que no tienen una oficina asociada y los que no tienen un cliente asociado.
select distinct concat(ifnull(a.nombre,''),' ',
					   ifnull(a.apellido1,''),' ',
                       ifnull(a.apellido2,''),' ') as Empleados
from empleado a
natural left join oficina b
left join cliente c on a.codigo_empleado = c.codigo_empleado_rep_ventas
where b.codigo_oficina is null or c.codigo_empleado_rep_ventas is null; 

-- 8) Devuelve un listado de los productos que nunca han aparecido en un pedido.
select distinct *
from producto a 
natural left join detalle_pedido b 
where b.codigo_producto is null;

-- 9) Devuelve un listado de los productos que nunca han aparecido en un pedido. El resultado debe mostrar el nombre, la descripción y la imagen del producto.
select a.codigo_producto as Codigo,
a.nombre as "Productos", 
a.descripcion as "Descripción del producto",
d.imagen as Imagen
from producto a 
natural left join detalle_pedido b
natural left join gama_producto d 
where b.codigo_producto is null;

-- 10) Devuelve las oficinas donde no trabajan ninguno de los empleados 
-- que hayan sido los representantes de ventas de algún 
-- cliente que haya realizado la compra de algún producto de la gama Frutales.
Select *
from oficina
where codigo_oficina not in (Select distinct b.codigo_oficina
							from cliente a
							inner join empleado b on a.codigo_empleado_rep_ventas = b.codigo_empleado
							inner join pedido c on a.codigo_cliente = c.codigo_cliente
							inner join detalle_pedido d on c.codigo_pedido = d.codigo_pedido
							inner join producto e on d.codigo_producto = e.codigo_producto
							inner join gama_producto f on e.gama = f.gama
							where f.gama = "Frutales")

-- 11) Devuelve un listado con los clientes que han realizado algún pedido pero no han realizado ningún pago.
select distinct a.nombre_cliente as "Clientes"
from cliente a 
inner join pedido b on a.codigo_cliente = b.codigo_cliente 
left join pago c on a.codigo_cliente = c.codigo_cliente
where c.codigo_cliente is null;

-- 12) Devuelve un listado con los datos de los empleados que no tienen clientes asociados y el nombre de su jefe asociado.
Select concat(ifnull(a.nombre,''),' ',
			  ifnull(a.apellido1,''),' ',
			  ifnull(a.apellido2,''),' ') as Empleados,
a.email as Contacto, a.puesto as Puesto,
	   concat(ifnull(b.nombre,''),' ',
			  ifnull(b.apellido1,''),' ',
			  ifnull(b.apellido2,''),' ') as Jefes
from empleado a
left join empleado b on a.codigo_jefe = b.codigo_empleado
left join cliente c on a.codigo_empleado = c.codigo_empleado_rep_ventas
where c.codigo_empleado_rep_ventas is null;


-- ...::: 1.4.7 Consultas resumen :::... --

-- 1) ¿Cuántos empleados hay en la compañía?
select count(codigo_empleado) as "Cantidad de empleados"
from empleado;

-- 2) ¿Cuántos clientes tiene cada país?
select pais, count(pais) as Clientes
from cliente
group by pais;

-- 3) ¿Cuál fue el pago medio en 2009?
select round(avg(total),2) as "Pago medio en 2009"
from pago
where year(fecha_pago) = 2009;

-- 4) ¿Cuántos pedidos hay en cada estado? Ordena el resultado de forma descendente por el número de pedidos.
select estado as "Estado del pedido", 
count(estado) as "Cantidad"
from pedido
group by estado
order by count(estado) desc;

-- 5) Calcula el precio de venta del producto más caro y más barato en una misma consulta.
select max(precio_venta) as "Producto más Caro",
	   min(precio_venta) as "Producto más Barato"
from producto;

-- 6) Calcula el número de clientes que tiene la empresa.
select count(codigo_cliente) as "Total Clientes"
from cliente;

-- 7) ¿Cuántos clientes existen con domicilio en la ciudad de Madrid?
select count(codigo_cliente) as "Total Clientes Madrid"
from cliente
where ciudad = "Madrid";

-- Usando group by y having
select count(codigo_cliente) as "Total Clientes Madrid"
from cliente
group by ciudad
having ciudad = "Madrid";

-- 8) ¿Calcula cuántos clientes tiene cada una de las ciudades que empiezan por M?
select ciudad,
count(codigo_cliente) as "Clientes"
from cliente
where ciudad like "M%"
group by ciudad;

-- 9) Devuelve el nombre de los representantes de ventas y el número de clientes al que atiende cada uno.
select min(concat(ifnull(a.nombre,''),' ',
			  ifnull(a.apellido1,''),' ',
              ifnull(a.apellido2,''),' ')) as "Representante de ventas",
count(b.codigo_empleado_rep_ventas) as "Cantidad de clientes"
from empleado a
left join cliente b on b.codigo_empleado_rep_ventas = a.codigo_empleado
where a.puesto = "Representante Ventas"
group by a.codigo_empleado;

-- 10) Calcula el número de clientes que no tiene asignado representante de ventas.
select count(codigo_cliente) as "Cantidad de clientes"
from cliente
where codigo_empleado_rep_ventas is null;

-- 11) Calcula la fecha del primer y último pago realizado por cada uno de los clientes. El listado deberá mostrar el nombre y los apellidos de cada cliente.
select concat(ifnull(a.nombre_contacto,''),' ',
			  ifnull(a.apellido_contacto,''),' ') as "Nombre Cliente",
min(b.fecha_pago) as "Fecha primer pago",
max(b.fecha_pago) as "Fecha último pago"
from cliente a
inner join pago b on a.codigo_cliente = b.codigo_cliente
group by concat(ifnull(a.nombre_contacto,''),' ',
			  ifnull(a.apellido_contacto,''),' '); 

-- 12) Calcula el número de productos diferentes que hay en cada uno de los pedidos.
select codigo_pedido as "Código de pedido", 
	   count(distinct codigo_producto) as "Número de producto"
from detalle_pedido
group by codigo_pedido;

-- 13) Calcula la suma de la cantidad total de todos los productos que aparecen en cada uno de los pedidos.
select b.codigo_pedido as "Código de pedido", 
sum((b.precio_unidad*b.cantidad)) as "Cantidad total"
from producto a
inner join detalle_pedido b on a.codigo_producto = b.codigo_producto
group by b.codigo_pedido;

-- 14) Devuelve un listado de los 20 productos más vendidos y el número total de unidades que se han vendido de cada uno.
--     El listado deberá estar ordenado por el número total de unidades vendidas.
select a.codigo_producto as "Codigo", a.nombre as "Producto",count(b.cantidad) as "Total unidades"
from producto a
inner join detalle_pedido b on a.codigo_producto = b.codigo_producto
group by a.codigo_producto
order by count(b.cantidad) desc
limit 20;

-- 15) La facturación que ha tenido la empresa en toda la historia, indicando la base imponible, el IVA y el total facturado.
--     La base imponible se calcula sumando el coste del producto por el número de unidades vendidas de la tabla detalle_pedido.
--     El IVA es el 21 % de la base imponible, y el total la suma de los dos campos anteriores.

Select
	round(sum(a.precio_unidad * a.cantidad),2) as "Base imponible",
	round(((sum(a.precio_unidad * a.cantidad)) * 0.21),2) as "IVA", 
	round((sum(a.precio_unidad * a.cantidad) + (sum(a.precio_unidad * a.cantidad)*0.21)),2) as "Total Facturado"
from detalle_pedido a;

-- 16) La misma información que en la pregunta anterior, pero agrupada por código de producto.
Select a.codigo_producto as "Código de producto",
	round(sum(a.precio_unidad * a.cantidad),2) as "Base imponible",
	round(((sum(a.precio_unidad * a.cantidad)) * 0.21),2) as "IVA", 
	round((sum(a.precio_unidad * a.cantidad) + (sum(a.precio_unidad * a.cantidad)*0.21)),2) as "Total Facturado"
from detalle_pedido a
group by a.codigo_producto;

-- 17) La misma información que en la pregunta anterior, pero agrupada por código de producto filtrada por los códigos que empiecen por OR.
Select a.codigo_producto as "Código de producto",
	round(sum(a.precio_unidad * a.cantidad),2) as "Base imponible",
	round(((sum(a.precio_unidad * a.cantidad)) * 0.21),2) as "IVA", 
	round((sum(a.precio_unidad * a.cantidad) + (sum(a.precio_unidad * a.cantidad)*0.21)),2) as "Total Facturado"
from detalle_pedido a
where a.codigo_producto like "OR%"
group by a.codigo_producto;

-- 18) Lista las ventas totales de los productos que hayan facturado más de 3000 euros. 
-- Se mostrará el nombre, unidades vendidas, total facturado y total facturado con impuestos (21% IVA).
Select a.codigo_producto as "Código",
	   b.nombre as "Nombre Producto", 
	   sum(a.cantidad) as "Unidades vendidas",
	   round(sum(a.precio_unidad * a.cantidad),2) as "Total Facturado",
       round(sum(a.precio_unidad * a.cantidad) + (sum(a.precio_unidad * a.cantidad)*0.21),2) as "Total Facturado con impuestos"
from detalle_pedido a
inner join producto b on a.codigo_producto = b.codigo_producto
group by a.codigo_producto, b.nombre
having round(sum(a.precio_unidad * a.cantidad)*1.21,2) > 3000;

-- 19) Muestre la suma total de todos los pagos que se realizaron para cada uno de los años que aparecen en la tabla pagos.
Select year(fecha_pago) as "Año", 
sum(total) as "Total pagos"
from pago 
group by year(fecha_pago)
order by year(fecha_pago) asc;

-- ...::: 1.4.8 Subconsultas :::... --

-- ...::: 1.4.8.1 Con operadores básicos de comparación  :::... --

-- 1) Devuelve el nombre del cliente con mayor límite de crédito.
Select nombre_cliente as Cliente, 
limite_credito as "Límite de Crédito"
from cliente 
where limite_credito = (select max(limite_credito) 
						from cliente);

-- 2) Devuelve el nombre del producto que tenga el precio de venta más caro.
select nombre as Producto,
precio_venta as "Precio de venta"
from producto
where precio_venta = (select max(precio_venta)
					  from producto);
                      
-- 3) Devuelve el nombre del producto del que se han vendido más unidades. 
-- (Tenga en cuenta que tendrá que calcular cuál es el número total de unidades que se han vendido 
-- de cada producto a partir de los datos de la tabla detalle_pedido)
Select a.nombre as "Producto", 
	   sum(b.cantidad) as "Más vendido"
from producto a natural join detalle_pedido b
group by a.codigo_producto
having sum(b.cantidad) = (select max(total) from 
						 (select sum(b.cantidad) as total 
						  from detalle_pedido b natural join producto a
						  group by b.codigo_producto) as c); 

-- 4) Los clientes cuyo límite de crédito sea mayor que los pagos que haya realizado. (Sin utilizar INNER JOIN).
select a.nombre_cliente as Clientes,
	   a.limite_credito as "Limite crédito"
from cliente a
where a.limite_credito > (select sum(b.total) 
						  from pago b
                          where b.codigo_cliente = a.codigo_cliente);

-- 5) Devuelve el producto que más unidades tiene en stock.
select nombre as Producto,
	   cantidad_en_stock as Stock
from producto
where cantidad_en_stock = (select max(cantidad_en_stock)
						   from producto);

-- 6) Devuelve el producto que menos unidades tiene en stock.
select nombre, cantidad_en_stock
from producto
where cantidad_en_stock = (select min(cantidad_en_stock)
						   from producto);

-- 7) Devuelve el nombre, los apellidos y el email de los empleados que están a cargo de Alberto Soria.
select concat(ifnull(nombre,''),' ',
			  ifnull(apellido1,''),' ',
              ifnull(apellido2,''),' ') as Empleados,
              email as Correo
from empleado
where codigo_jefe = (select a.codigo_empleado from empleado a
				     where a.nombre = "Alberto" and apellido1 = "Soria");

-- ...::: 1.4.8.2 Subconsultas con ALL y ANY  :::... --

-- 8) Devuelve el nombre del cliente con mayor límite de crédito.
select nombre_cliente as "Cliente",
limite_credito as "Límite de Crédito"
from cliente
where limite_credito >= all (select limite_credito from cliente); 

-- 9) Devuelve el nombre del producto que tenga el precio de venta más caro.
Select nombre as Producto,
precio_venta as "Precio de venta"
from producto
where precio_venta >= all (select precio_venta from producto);

-- 10) Devuelve el producto que menos unidades tiene en stock.
Select nombre as Producto,
cantidad_en_stock as "Stock"
from producto
where cantidad_en_stock <= all(select cantidad_en_stock from producto);

-- ...::: 1.4.8.3 Subconsultas con IN y NOT IN  :::... --

-- 11) Devuelve el nombre, apellido y cargo de los empleados que no representen a ningún cliente.
select concat(ifnull(nombre,''),' ',
			  ifnull(apellido1,''),' ',
              ifnull(apellido2,''),' ') as Empleados,
              puesto as Puesto
from empleado
where codigo_empleado not in (select codigo_empleado_rep_ventas from cliente);

-- 12) Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
select distinct nombre_cliente as Clientes
from cliente
where codigo_cliente not in (select codigo_cliente from pago);

-- 13) Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.
select distinct nombre_cliente as Clientes
from cliente
where codigo_cliente in (select codigo_cliente from pago);

-- 14) Devuelve un listado de los productos que nunca han aparecido en un pedido. 
select codigo_producto as Codigo, nombre as Producto 
from producto 
where codigo_producto not in (select codigo_producto from detalle_pedido);

-- 15) Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados que no sean representante de ventas de ningún cliente.
select concat(ifnull(a.nombre,''),' ',
			  ifnull(a.apellido1,''),' ',
              ifnull(a.apellido2,''),' ') as Empleados,
a.puesto as Puesto, b.telefono as "Teléfono de Oficina"
from empleado a natural join oficina b
where a.codigo_empleado not in (select codigo_empleado_rep_ventas from cliente);

-- 16) Devuelve las oficinas donde no trabajan ninguno de los empleados 
-- que hayan sido los representantes de ventas de algún 
-- cliente que haya realizado la compra de algún producto de la gama Frutales.
Select *
from oficina
where codigo_oficina not in (Select distinct b.codigo_oficina
							from cliente a
							inner join empleado b on a.codigo_empleado_rep_ventas = b.codigo_empleado
							inner join pedido c on a.codigo_cliente = c.codigo_cliente
							inner join detalle_pedido d on c.codigo_pedido = d.codigo_pedido
							inner join producto e on d.codigo_producto = e.codigo_producto
							inner join gama_producto f on e.gama = f.gama
							where f.gama = "Frutales");

-- 17) Devuelve un listado con los clientes que han realizado algún pedido 
-- pero no han realizado ningún pago.
Select *
from cliente
where codigo_cliente in (select distinct a.codigo_cliente from pedido a
						 natural join cliente b) 
  and codigo_cliente not in (select distinct a.codigo_cliente from pago a
							natural join cliente b);

-- ...::: 1.4.8.4 Subconsultas con EXISTS y NOT EXISTS :::... --

-- 18) Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
Select *
from cliente b
where not exists (select a.codigo_cliente from pago a 
                  where a.codigo_cliente = b.codigo_cliente);

-- 19) Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.
Select *
from cliente b
where exists (select a.codigo_cliente from pago a 
			  where a.codigo_cliente = b.codigo_cliente);

-- 20) Devuelve un listado de los productos que nunca han aparecido en un pedido.
Select *
from producto b
where not exists (select a.codigo_producto from detalle_pedido a
				  where a.codigo_producto = b.codigo_producto);

-- 21) Devuelve un listado de los productos que han aparecido en un pedido alguna vez.
Select *
from producto b
where exists (select a.codigo_producto from detalle_pedido a
			  where a.codigo_producto = b.codigo_producto);

-- ...::: 1.4.9 Consultas variadas :::... --

-- 1) Devuelve el listado de clientes indicando el nombre del cliente y cuántos pedidos ha realizado.
--    Tenga en cuenta que pueden existir clientes que no han realizado ningún pedido.
select a.nombre_cliente as Cliente,
count(b.codigo_pedido) as "Cantidad de pedidos"
from cliente a 
natural left join pedido b
group by a.nombre_cliente;

-- 2) Devuelve un listado con los nombres de los clientes y el total pagado por cada uno de ellos.
--    Tenga en cuenta que pueden existir clientes que no han realizado ningún pago.
select a.nombre_cliente as Cliente,
sum(ifnull(b.total,0)) as "Total pagado"
from cliente a
natural left join pago b
group by a.nombre_cliente;

-- 3) Devuelve el nombre de los clientes que hayan hecho pedidos en 2008 ordenados alfabéticamente de menor a mayor.
select distinct a.nombre_cliente as Clientes
from cliente a 
natural join pedido b
where year(b.fecha_pedido) = 2008
order by a.nombre_cliente asc;

-- 4) Devuelve el nombre del cliente, el nombre y primer apellido de su representante de ventas y el número de teléfono de la oficina del representante de ventas, de aquellos clientes que no hayan realizado ningún pago.
select a.nombre_cliente as Cliente, 
concat(ifnull(b.nombre,''),' ',
	   ifnull(b.apellido1,''),' ') as "Representante de ventas",
       c.telefono as Contacto
from cliente a
inner join empleado b on a.codigo_empleado_rep_ventas=b.codigo_empleado
inner join oficina c on b.codigo_oficina = c.codigo_oficina
where not exists (select d.codigo_cliente from pago d
				  where d.codigo_cliente = a.codigo_cliente);

-- 5) Devuelve el listado de clientes donde aparezca el nombre del cliente, el nombre y primer apellido de su representante de ventas y la ciudad donde está su oficina.
Select a.nombre_cliente as Cliente,
concat(ifnull(b.nombre,''),' ',
	   ifnull(b.apellido1,''),' ') as "Representante de ventas",
       c.ciudad as Oficina
from cliente a
inner join empleado b on a.codigo_empleado_rep_ventas=b.codigo_empleado
inner join oficina c on b.codigo_oficina = c.codigo_oficina;

-- 6) Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados que no sean representante de ventas de ningún cliente.
select concat(ifnull(a.nombre,''),' ',
			  ifnull(a.apellido1,''),' ',
              ifnull(a.apellido2,''),' ') as "Empleados",
a.puesto as Puesto, b.telefono as Contacto
from empleado a
natural join oficina b
where not exists (select c.codigo_empleado_rep_ventas from cliente c
			  where c.codigo_empleado_rep_ventas=a.codigo_empleado);

-- 7) Devuelve un listado indicando todas las ciudades donde hay oficinas y el número de empleados que tiene.
select b.ciudad as Oficina,
count(a.codigo_empleado) as "Número de empleados"
from empleado a
natural left join oficina b
group by b.ciudad









