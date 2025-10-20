
-- Consultemos en Wikipedia
select s.sucursales_id , s.nombre AS Nombre_Sucursal,
       COALESCE(SUM(r.costo),0) AS ingresos_ultimo_mes
from rentas r
join inventario i ON r.inventario_id  = i.inventario_id 
join sucursales s ON i.sucursales_id  = s.sucursales_id 
where r.fecha_de_renta  >= (current_date - interval '1 month')
group by s.sucursales_id , s.nombre 
order by ingresos_ultimo_mes DESC;

select c.cliente_id, c.nombre, c.apellido, c.email,
       SUM(p.monto) AS total_pagado
from clientes c
join pagos p ON c.cliente_id = p.cliente_id
group by c.cliente_id, c.nombre, c.apellido, c.email
order by total_pagado desc
limit 1;

select coalesce(g.name,'Sin categoría') AS Genero,
       COUNT(DISTINCT r.inventario_id) AS Conteo_de_rentas,
       COUNT(DISTINCT p.peliculas_id) AS Peliculas_segun_genero,
       ROUND(100.0 * COUNT(r.rentas_id) / NULLIF((SELECT COUNT(*) FROM peliculas),0), 2) AS Precio_total
from rentas r
join inventario i ON r.inventario_id  = i.inventario_id 
join peliculas p ON i.peliculas_id  = p.peliculas_id 
left join generos g ON p.generos_id  = g.generos_id
group by g.name;

select s.sucursales_id , s.nombre  AS branch_name, COUNT(r.rentas_id) AS num_alquileres
from rentas r
join inventario i ON r.inventario_id  = i.inventario_id 
join sucursales s ON i.sucursales_id  = s.sucursales_id 
group by s.sucursales_id , s.nombre 
order by num_alquileres DESC;

select p.peliculas_id, p.titulo, coalesce(g.name,'Sin categoría') AS Genero, p.precio_renta 
from peliculas p
left join generos g ON p.generos_id  = g.generos_id
where exists (
    select 1 from inventario i where i.peliculas_id = p.peliculas_id and i.copias_totales > 0
)
order by p.titulo;

select r.rentas_id, r.fecha_de_renta, r.hora_entrega as DIa_Entregada, r.fecha_de_devolucion , r.costo,
       p.peliculas_id, p.titulo
from rentas r
join inventario i ON r.inventario_id = i.inventario_id
join peliculas p ON i.peliculas_id = p.peliculas_id
where r.cliente_id = 1 -- cambia por el cliente deseado
order by r.fecha_de_renta DESC;

select peliculas_id, titulo, precio_renta
from peliculas p 
where precio_renta > 3.00
order by precio_renta DESC;

SELECT p.peliculas_id, p.titulo, p.ano_de_lanzamiento , p.precio_renta 
FROM peliculas p
WHERE p.ano_de_lanzamiento  >= extract(year from now())::int - 5
  AND EXISTS (SELECT 1 FROM inventario i WHERE i.peliculas_id = p.peliculas_id AND i.copias_totales > 0)
ORDER BY p.ano_de_lanzamiento DESC, p.titulo;

