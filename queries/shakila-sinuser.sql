/*2. Muestra los nombres de todas las películas con una clasificación por edades de ‘R’.*/
select "title"
from film as f
where "rating" = 'R';

/*3. Encuentra los nombres de los actores que tengan un “actor_id” entre 30 y 40.*/
select "actor_id", concat("first_name", ' ',"last_name")
from actor as a
where "actor_id" between 30 and 40;

--4. Obtén las películas cuyo idioma coincide con el idioma original.--
select "title" 
from film as f 
where "language_id" = "original_language_id" ;

--5. Ordena las películas por duración de forma ascendente.--
select "title", "length"
from film as f
order by "length" asc;

--6. Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su apellido.--
select concat("first_name", ' ', "last_name") as nombre_completo
from actor as a
where "last_name" = 'ALLEN';

--7. Encuentra la cantidad total de películas en cada clasificación de la tabla “film” y muestra la clasificación junto con el recuento.--
select "rating",  count(*) as recuento_peliculas
from film as f
group by "rating";

--8. Encuentra el título de todas las películas que son ‘PG-13’ o tienen una duración mayor a 3 horas en la tabla film.--
select "title"
from film as f
where "rating" = 'PG-13'
or "length" > 180;

--9. Encuentra la variabilidad de lo que costaría reemplazar las películas.--
select variance("replacement_cost") as Variabilidad
from film as f;

--10. Encuentra la mayor y menor duración de una película de nuestra BBDD.--
select MAX("length") as maxima_duracion, MIN("length") as minima_duracion
from film as f;

--11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.--
select "amount"
from rental as r
join payment as p
on r."rental_id" = p."rental_id" 
order by r."rental_date" desc
limit 1
offset 2;

--12. Encuentra el título de las películas en la tabla “film” que no sean ni ‘NC17’ ni ‘G’ en cuanto a su clasificación.--
select "title", "rating"
from film as f 
where "rating" not in ('NC-17', 'G') ;

/*13. Encuentra el promedio de duración de las películas para cada clasificación de la tabla film y muestra la clasificación junto con el
promedio de duración.*/
select "rating", round(AVG("length"), 2) as promedio_duracion 
from film as f 
group by "rating";

--14. Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.--
select "title", "length"
from film as f
where "length" > 180;

--15. ¿Cuánto dinero ha generado en total la empresa?--
select SUM("amount") as total_generado
from payment p ;

--16. Muestra los 10 clientes con mayor valor de id.--
select "customer_id"
from customer as c 
order by "customer_id" desc 
limit 10;

--17. Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igby’.--
select  concat(a."first_name", ' ', a."last_name") as nombre_completo, f."title"
from film as f
join film_actor as fa on f."film_id" = fa."film_id" 
join actor as a on fa."actor_id" = a."actor_id" 
where "title" = 'EGG IGBY';

--18. Selecciona todos los nombres de las películas únicos--
select distinct "title"
from film as f; 

--19. Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla “film”.--
select f."title", f."length", c."name"
from film as f
join film_category as fc 
	on f."film_id" = fc."film_id"
join category as c 
	on fc."category_id" = c."category_id" 
where c."name" = 'Comedy' 
	and f."length" > 180 ;

/*20. Encuentra las categorías de películas que tienen un promedio de duración superior a 110 minutos y muestra el nombre de la categoría
junto con el promedio de duración.*/
select c."name", round(AVG(f."length"), 2) as promedio_duracion 
from film as f
join film_category as fc on f."film_id" = fc."film_id"
join category as c on fc."category_id" = c."category_id" 
group by c."name"
having AVG(f."length") > 110;

--21. ¿Cuál es la media de duración del alquiler de las películas?--
select AVG("return_date" - "rental_date")
from rental as r
where "return_date" is not null ; 

--22. Crea una columna con el nombre y apellidos de todos los actores y actrices.--
select concat("first_name", ' ', "last_name") as nombre_completo
from actor as a
order by nombre_completo; 

--23. Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente.--
select date("rental_date") as dia, count(*) as total_alquileres
from rental as r
group by date("rental_date")
order by total_alquileres desc;

--24. Encuentra las películas con una duración superior al promedio.--
select "title", "length" 
from film as f
where "length" > (
	select AVG("length")
	from film
);

--25. Averigua el número de alquileres registrados por mes.--
select extract(month from "rental_date") as mes,
	count(*) as total_alquileres
from rental as r
group by extract(month from "rental_date") 
order by mes;

--26. Encuentra el promedio, la desviación estándar y varianza del total pagado.--
select AVG("amount") as promedio_pagado,
	variance("amount") as variabilidad_total,
	stddev("amount") as desviacion_estandar
from payment as p;

--27. ¿Qué películas se alquilan por encima del precio medio?--
select "title", "rental_rate"
from film as f 
where "rental_rate" > (
	select AVG("rental_rate")
	from film as f2
);

--28. Muestra el id de los actores que hayan participado en más de 40 películas.--
select "actor_id" 
from film_actor as fa
group by "actor_id"
having count(*) > 40; 

--29. Obtener todas las películas y, si están disponibles en el inventario, mostrar la cantidad disponible.--
select f."title",
	count(i."inventory_id") as cantidad_disponible
from film as f 
left join inventory as i
	on f."film_id" = i."film_id"
group by f."film_id", f."title"
order by f."title";

--30. Obtener los actores y el número de películas en las que ha actuado.--
select a."actor_id",
       concat(a."first_name", ' ', a."last_name") as nombre_completo,
       count(fa."film_id") as total_peliculas
from actor as a
left join film_actor as fa
    on a."actor_id" = fa."actor_id"
group by a."actor_id", a."first_name", a."last_name"
order by total_peliculas desc;

--31. Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen actores asociados.--
select f."title",
       concat(a."first_name", ' ', a."last_name") as nombre_completo
from film as f
left join film_actor as fa
	on f."film_id" = fa."film_id"
left join actor as a 
	on fa."actor_id" = a."actor_id"
order by f."title";

--32. Obtener todos los actores y mostrar las películas en las que han actuado, incluso si algunos actores no han actuado en ninguna película.--
select concat(a."first_name", ' ', a."last_name") as nombre_completo,
       f."title"
from actor as a
left join film_actor as fa
    on a."actor_id" = fa."actor_id"
left join film as f
    on fa."film_id" = f."film_id"
order by a."last_name";

--33. Obtener todas las películas que tenemos y todos los registros de alquiler.--
select f."title",
       r."rental_id", r."rental_date", r."return_date"
from film as f
left join inventory as i
    on f."film_id" = i."film_id"
left join rental as r
    on i."inventory_id" = r."inventory_id"
order by f."title";

--34. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.--
select c."customer_id",
       concat(c."first_name", ' ', c."last_name") as nombre_completo,
       sum(p."amount") as total_gastado
from customer as c
join payment as p
    on c."customer_id" = p."customer_id"
group by c."customer_id", c."first_name", c."last_name"
order by total_gastado desc
limit 5; 

--35. Selecciona todos los actores cuyo primer nombre es 'Johnny'.--
select concat("first_name", ' ', "last_name") as nombre_completo
from actor as a
where "first_name" = 'JOHNNY'; 

--36. Renombra la columna “first_name” como Nombre y “last_name” como Apellido.--
select "first_name" as Nombre,
	"last_name" as Apellido
from actor as a; 

--37. Encuentra el ID del actor más bajo y más alto en la tabla actor.--
select MIN("actor_id") as id_minimo,
	MAX("actor_id") as id_maximo
from actor as a;

--38. Cuenta cuántos actores hay en la tabla “actor”--
select count(*) as total_actores
from actor as a;

--39. Selecciona todos los actores y ordénalos por apellido en orden ascendente.--
select *
from actor as a
order by "last_name" asc;

--40. Selecciona las primeras 5 películas de la tabla “film”.--
select *
from film as f
limit 5; 

--41. Agrupa los actores por su nombre y cuenta cuántos actores tienen el mismo nombre. ¿Cuál es el nombre más repetido?--
select "first_name",
	count(*) as total_actores
from actor as a
group by "first_name"
order by total_actores desc;
/*NOTA: Los nombres mas repetidos son (Kenneth, Penelope y Julia), lo deje sin limit porque me muestra 3 nombres que tienen el mismo resultado y limitarlo
a solo 1 se estaria perdiendo informacion*/

--42. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.--
select r."rental_id",
       r."rental_date",
       concat(c."first_name", ' ', c."last_name") as nombre_completo
from rental as r
join customer as c
    on r."customer_id" = c."customer_id"
order by r."rental_id";

--43. Muestra todos los clientes y sus alquileres si existen, incluyendo aquellos que no tienen alquileres.--
select c."customer_id",
       concat(c."first_name", ' ', c."last_name") as nombre_completo,
       r."rental_id",
       r."rental_date"
from customer as c
left join rental as r
    on c."customer_id" = r."customer_id"
order by c."customer_id";
/*NOTA: en esta BBDD todos los clientes tienen alquileres, por lo que (43. LEFT JOIN y 42. JOIN) devuelven casi el mismo resultado.*/

--44. Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor esta consulta? ¿Por qué? Deja después de la consulta la contestación.--
select f."title",
       c."name"
from film as f
cross join category as c;
/*NOTA: No aporta ningun valor practico, ya que genera todas las combinaciones posibles entre peliculas y categorias, sin tener en cuenta la 
relacion real entre ellas.
¿Porque no aporta valor? Porque el resultado contiene muchas filas irrelevantes y no refleja la realidad de la base de datos. Para obtener
informacion util, se deberia utilizar un JOIN con la tabla intermedia film_category.*/

--45. Encuentra los actores que han participado en películas de la categoría 'Action'.--
select distinct concat(a."first_name", ' ', a."last_name") as nombre_completo,
	a."actor_id",
	c."name"
from actor as a
join film_actor as fa
    on a."actor_id" = fa."actor_id"
join film_category as fc
    on fa."film_id" = fc."film_id"
join category as c
    on fc."category_id" = c."category_id"
where c."name" = 'Action';

--46. Encuentra todos los actores que no han participado en películas.--
select a."actor_id",
       concat(a."first_name", ' ', a."last_name") as nombre_completo
from actor as a
left join film_actor as fa
    on a."actor_id" = fa."actor_id"
where fa."film_id" is null;

--47. Selecciona el nombre de los actores y la cantidad de películas en las que han participado.--
select concat(a."first_name", ' ', a."last_name") as nombre_completo,
       count(fa."film_id") as total_peliculas
from actor as a
left join film_actor as fa
    on a."actor_id" = fa."actor_id"
group by a."actor_id", a."first_name", a."last_name"
order by total_peliculas desc;

--48. Crea una vista llamada “actor_num_peliculas” que muestre los nombres de los actores y el número de películas en las que han participado.--
create view actor_num_peliculas as 
select a."actor_id",
       concat(a."first_name", ' ', a."last_name") as nombre_completo,
       count(fa."film_id") as total_peliculas
from actor as a
left join film_actor as fa
    on a."actor_id" = fa."actor_id"
group by a."actor_id", a."first_name", a."last_name";
----------------------------------------------------------------
select *
from actor_num_peliculas as anp
order by total_peliculas desc;

--49. Calcula el número total de alquileres realizados por cada cliente.--
select c."customer_id",
       concat(c."first_name", ' ', c."last_name") as nombre_completo,
       count(r."rental_id") as total_alquileres
from customer as c
left join rental as r
    on c."customer_id" = r."customer_id"
group by c."customer_id", c."first_name", c."last_name"
order by total_alquileres desc;

--50. Calcula la duración total de las películas en la categoría 'Action'.--
select sum(f."length") as duracion_total_action
from film as f
join film_category as fc
    on f."film_id" = fc."film_id"
join category as c
    on fc."category_id" = c."category_id"
where c."name" = 'Action';

--51. Crea una tabla temporal llamada “cliente_rentas_temporal” para almacenar el total de alquileres por cliente.--
create temporary table cliente_rentas_temporal as
select c."customer_id",
       concat(c."first_name", ' ', c."last_name") as nombre_completo,
       count(r."rental_id") as total_alquileres
from customer as c
left join rental as r
    on c."customer_id" = r."customer_id"
group by c."customer_id", c."first_name", c."last_name"; 
-------------------------------------------------------------------------------------
select *
from cliente_rentas_temporal
order by total_alquileres desc;

--52. Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las películas que han sido alquiladas al menos 10 veces.--
create temporary table peliculas_alquiladas as
select f."film_id",
       f."title",
       count(r."rental_id") as total_alquileres
from film as f
join inventory as i
    on f."film_id" = i."film_id"
join rental as r
    on i."inventory_id" = r."inventory_id"
group by f."film_id", f."title"
having count(r."rental_id") >= 10;
-------------------------------------------------------------------------------------
select *
from peliculas_alquiladas
order by total_alquileres desc, "title";

/*53. Encuentra el título de las películas que han sido alquiladas por el cliente con el nombre ‘Tammy Sanders’ y que aún no se han devuelto. 
Ordena los resultados alfabéticamente por título de película.*/
select f."title", concat(c."first_name", ' ', c."last_name") as nombre_completo
from customer as c
join rental as r
    on c."customer_id" = r."customer_id"
join inventory as i
    on r."inventory_id" = i."inventory_id"
join film as f
    on i."film_id" = f."film_id"
where c."first_name" = 'TAMMY'
  and c."last_name" = 'SANDERS'
  and r."return_date" is null
order by f."title";

/*54. Encuentra los nombres de los actores que han actuado en al menos una película que pertenece a la categoría ‘Sci-Fi’. 
Ordena los resultados alfabéticamente por apellido.*/
select distinct a."first_name",
       a."last_name"
from actor as a
join film_actor as fa
    on a."actor_id" = fa."actor_id"
join film_category as fc
    on fa."film_id" = fc."film_id"
join category as c
    on fc."category_id" = c."category_id"
where c."name" = 'Sci-Fi'
order by a."last_name", a."first_name";

/*55. Encuentra el nombre y apellido de los actores que han actuado en películas que se alquilaron después de que la película ‘Spartacus Cheaper’ 
se alquilara por primera vez. Ordena los resultados alfabéticamente por apellido.*/
select distinct a."first_name",
       a."last_name"
from actor as a
join film_actor as fa
    on a."actor_id" = fa."actor_id"
join film as f
    on fa."film_id" = f."film_id"
join inventory as i
    on f."film_id" = i."film_id"
join rental as r
    on i."inventory_id" = r."inventory_id"
where r."rental_date" > (
    select min(r2."rental_date")
    from film as f2
    join inventory as i2
        on f2."film_id" = i2."film_id"
    join rental as r2
        on i2."inventory_id" = r2."inventory_id"
    where f2."title" = 'SPARTACUS CHEAPER'
)
order by a."last_name", a."first_name";

--56. Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Music’.--
select a."first_name",
       a."last_name"
from actor as a
where a."actor_id" not in (
    select distinct a2."actor_id"
    from actor as a2
    join film_actor as fa
        on a2."actor_id" = fa."actor_id"
    join film_category as fc
        on fa."film_id" = fc."film_id"
    join category as c
        on fc."category_id" = c."category_id"
    where c."name" = 'Music'
)
order by a."last_name", a."first_name";

--57. Encuentra el título de todas las películas que fueron alquiladas por más de 8 días.--
select distinct f."title"
from film as f
join inventory as i
    on f."film_id" = i."film_id"
join rental as r
    on i."inventory_id" = r."inventory_id"
where r."return_date" is not null
  and r."return_date" - r."rental_date" > interval '8 days'
order by f."title";

--58. Encuentra el título de todas las películas que son de la misma categoría que ‘Animation’.--
select f."title", c."name" 
from film as f
join film_category as fc
    on f."film_id" = fc."film_id"
join category as c
    on fc."category_id" = c."category_id"
where c."name" = 'Animation'
order by f."title";

/*59. Encuentra los nombres de las películas que tienen la misma duración que la película con el título ‘Dancing Fever’. Ordena los resultados
alfabéticamente por título de película.*/
select f."title"
from film as f
where f."length" = (
    select f2."length"
    from film as f2
    where f2."title" = 'DANCING FEVER'
)
order by f."title";

--60. Encuentra los nombres de los clientes que han alquilado al menos 7 películas distintas. Ordena los resultados alfabéticamente por apellido.--
select c."first_name",
       c."last_name"
from customer as c
join rental as r
    on c."customer_id" = r."customer_id"
join inventory as i
    on r."inventory_id" = i."inventory_id"
join film as f
    on i."film_id" = f."film_id"
group by c."customer_id", c."first_name", c."last_name"
having count(distinct f."film_id") >= 7
order by c."last_name", c."first_name";

--61. Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría junto con el recuento de alquileres.--
select c."name",
       count(r."rental_id") as total_alquileres
from category as c
join film_category as fc
    on c."category_id" = fc."category_id"
join film as f
    on fc."film_id" = f."film_id"
join inventory as i
    on f."film_id" = i."film_id"
join rental as r
    on i."inventory_id" = r."inventory_id"
group by c."name"
order by total_alquileres desc;

--62. Encuentra el número de películas por categoría estrenadas en 2006.--
select c."name",
       count(f."film_id") as total_peliculas
from category as c
join film_category as fc
    on c."category_id" = fc."category_id"
join film as f
    on fc."film_id" = f."film_id"
where f."release_year" = 2006
group by c."name"
order by total_peliculas desc;

--63. Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos.--
select s."staff_id",
       concat(s."first_name", ' ', s."last_name") as nombre_completo,
       st."store_id"
from staff as s
cross join store as st
order by s."staff_id", st."store_id";

/*64. Encuentra la cantidad total de películas alquiladas por cada cliente y muestra el ID del cliente, su nombre y apellido junto con la cantidad
de películas alquiladas.*/
select c."customer_id",
       concat(c."first_name", ' ',c."last_name"),
       count(r."rental_id") as total_peliculas_alquiladas
from customer as c
left join rental as r
    on c."customer_id" = r."customer_id"
group by c."customer_id", c."first_name", c."last_name"
order by total_peliculas_alquiladas desc;


