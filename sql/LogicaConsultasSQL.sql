/*DataProject: LogicaConsultasSQL

1- Crea el esquema de la BBDD.*/

-- Se ha creado el esquema y se adjunta en el archivo "Esquema_Shakila_DDBB.png"

--2-Muestra los nombres de todas las películas con una clasificación por edades de ‘Rʼ.

select "title" as "Película", "rating" as "Clasificación"
from "film"
;

--3.Encuentra los nombres de los actores que tengan un “actor_idˮ entre 30 y 40.

select "actor_id" as "Id", CONCAT("first_name",' ',"last_name") as "Actor"
from "actor"
where "actor_id" >30 and "actor_id" <40
;

--4.Obtén las películas cuyo idioma coincide con el idioma original.

select "title" as "Película" 
from "film"
where "original_language_id"="language_id"
;
-- No se obtiene ningún resultado ya que la columna "original_language_id" no está informada en ningún registro

--5.Ordena las películas por duración de forma ascendente.

select "title" as "Película", "length" as "Duración"
from "film"
order by "length"
;


--6.Enuentra el nombre y apellido de los actores que tengan ‘Allenʼ en su apellido.

select CONCAT("first_name",' ',"last_name") as "Actor"
from "actor"
where "last_name" like 'ALLEN' --los datos están en mayúsculas
;

--7.Encuentra la cantidad total de películas en cada clasificación de la tabla “filmˮ y muestra la clasificación junto con el recuento.

select count("film_id") as "Total Películas","rating" as "Clasificación"
from "film"
group by "rating"
;

--8.Encuentra el título de todas las películas que son ‘PG-13ʼ o tienen una duración mayor a 3 horas en la tabla film.

select "title" as "Película"
from "film"
where "rating"='PG-13' or "length" > 180
;

--9.Encuentra la variabilidad de lo que costaría reemplazar las películas.

select ROUND(VARIANCE(replacement_cost),2) as "Variabilidad coste reemplazo"
from film f
;

--10.Encuentra la mayor y menor duración de una película de nuestra BBDD.

select
	MAX(f.length) as "Duración máxima",
	MIN(f.length) as "Duración mínima"
from film f
;

--11.Encuentra lo que costó el antepenúltimo alquiler ordenado por día.

select p.amount as "Precio", p.payment_date as "Fecha Alquiler"
from payment p 
order by p.payment_date desc
offset 2
limit 1
;

--12.Encuentra el título de las películas en la tabla “filmˮ que no sean ni ‘NC-17ʼ ni ‘Gʼ en cuanto a su clasificación.

select f.title as "Película", f.rating as "Clasificación"
from film f 
where f.rating <> 'NC-17' and f.rating <>'G'
;


--13.Encuentra el promedio de duración de las películas para cada clasificación de la tabla film y muestra la clasificación junto con el
--promedio de duración.

select f.rating as "Clasificación", AVG(f.length) as "Promedio duración"
from film f 
group by f.rating 
;


--14.Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.

select f.title as "Película", f.length as "Duración"
from film f
where f.length > 180
;

--15.¿Cuánto dinero ha generado en total la empresa?

select ROUND(SUM(p.amount),0) as "Total Ingresos"
from payment p
;

--16.Muestra los 10 clientes con mayor valor de id.

select CONCAT(c.first_name, ' ',c.last_name) as "Cliente", c.customer_id as "Identificador"
from customer c 
order by c.customer_id desc
limit 10
;

--17.Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igby'

select CONCAT(a.first_name, ' ',a.last_name) as "Reparto de Egg Igby"
from actor a --relacionamos las tablas
	inner join film_actor fa
	on a.actor_id = fa.actor_id
where fa.film_id IN
	(select f.film_id
	from film f
	where f.title = 'EGG IGBY')  --importante los titulos están en mayusculas
;

--18.Selecciona todos los nombres de las películas únicos.

select f.title as "Película"
from film f 
group by f.film_id
order by f.title
;

--19.Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla “filmˮ.

select f.title as "Película"
from film f --relacionamos las tablas
	inner join film_category fc
	on f.film_id =fc.film_id
where fc.category_id in(
	select c.category_id  --subconsulta
	from category c
	where c.name ='Comedy') and f.length > 180
;

--20.Encuentra las categorías de películas que tienen un promedio de duración superior a 110 minutos y muestra el nombre de la categoría 
--junto con el promedio de duración.

select *
from(
select c.name as "Categoría", ROUND(AVG(f.length) ,2) as "Duración Promedio"  --subsonsulta
		from film_category fc --relacionamos las tablas
		inner join category c on fc.category_id =c.category_id 
		inner join film f on fc.film_id= f.film_id
group by c.name
order by "Duración Promedio")
where "Duración Promedio" >110
;

--21.¿Cuál es la media de duración del alquiler de las películas?

select AVG(r.return_date -r.rental_date ) as "Duración promedio alquiler"
from rental r 
where r.rental_date is not null and r.return_date is not null 
;

--22.Crea una columna con el nombre y apellidos de todos los actores y actrices.

select CONCAT(a.first_name, ' ', a.last_name ) as "Actores"
from actor a
order by a.first_name 
;

--23.Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente.

select COUNT(r.rental_id ) as "Número de alquileres", r.rental_date::date as "Día de alquiler"
from rental r 
group by "Día de alquiler" 
order by "Número de alquileres" 
;

--24.Encuentra las películas con una duración superior al promedio.

select f.title as "Películas", f.length "Duración superior al promedio"
from film f 
where f.length >
	(select AVG(f.length)
	from film f)
order by f.length
;

--25.Averigua el número de alquileres registrados por mes.

select COUNT(r.rental_id) as "Número de alquileres", date_trunc('month',r.rental_date) as "Mes alquiler"
from rental r 
group by "Mes alquiler"
;

--26. Encuentra el promedio, la desviación estándar y varianza del total pagado

select ROUND(AVG(p.amount),2) as "Promedio", ROUND(STDDEV(p.amount),2) as "Desviación Estándar", ROUND(VARIANCE (p.amount),2) as "Varianza"
from payment p 
;

--27. ¿Qué películas se alquilan por encima del precio medio?


select f.title as "Película"
from film f --relacionamos las tablas
	inner join inventory i
	on f.film_id = i.film_id
	inner join rental r
	on i.inventory_id = r.inventory_id
	inner join payment p
	on	r.rental_id = p.rental_id 
where p.amount >(
select ROUND(AVG(p.amount),2) as "Precio medio"
from payment  p)
;

--28. Muestra el id de los actores que hayan participado en más de 40 películas

select *
from film_actor fa --relacionamos las tablas
	inner join film
	on fa.film_id = film.film_id
where(
select COUNT(fa.actor_id)>50
from film_actor fa) 
;

--29. Obtener todas las películas y, si están disponibles en el inventario, mostrar la cantidad disponible.

select  
    f.title, COUNT(i.inventory_id) AS cantidad_disponible
from film f --relacionamos las tablas
	left join inventory i  --importante usar left join
    on f.film_id = i.film_id
group by f.title
;

--30. Obtener los actores y el número de películas en las que ha actuado.

select  
    a.actor_id, a.first_name, a.last_name, COUNT(fa.film_id) AS numero_peliculas
from actor a
	inner join film_actor fa --relacionamos las tablas
    on a.actor_id = fa.actor_id
group by a.actor_id, a.first_name, a.last_name
;

--31. Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen actores asociados.

select f.title, a.first_name, a.last_name
from film f --relacionamos las tablas
	left join film_actor fa  --importante usar left
    on f.film_id = fa.film_id
left join actor a
    on fa.actor_id = a.actor_id
;

--32. Obtener todos los actores y mostrar las películas en las que han actuado, incluso si algunos actores no han actuado en ninguna película.

select a.first_name, a.last_name, f.title
from actor a --relacionamos las tablas
	left join film_actor fa --importante usar left
    on a.actor_id = fa.actor_id
	left join film f --importante usar left
    on fa.film_id = f.film_id
;

--33. Obtener todas las películas que tenemos y todos los registros de alquiler.

select f.title, r.rental_id, r.rental_date
from film f
	full outer join inventory i
    on f.film_id = i.film_id
	full outer join rental r
    on i.inventory_id = r.inventory_id
;

--34. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros

select c.customer_id as "id cliente", c.first_name as "nombre", c.last_name as "apellido", sum(p.amount) as total_gastado
from customer c --relacionamos las tablas
	inner join payment p 
    on c.customer_id = p.customer_id
group by 
    c.customer_id, c.first_name, c.last_name  --agrupamos
order by total_gastado desc --ordenamos
limit 5
;

--35.  Selecciona todos los actores cuyo primer nombre es 'Johnny'.

select *
from actor
where first_name = 'JOHNNY'  --Los nombres están en mayusculas
;

--36.Renombra la columna “first_nameˮ como Nombre y “last_nameˮ como Apellido.

alter table actor
rename column first_name to nombre
;

alter table actor
rename column last_name to apellido
;

--37. Encuentra el ID del actor más bajo y más alto en la tabla actor.

select min(actor_id) as id_minimo, max(actor_id) as id_maximo
from actor
;

--38. Cuenta cuántos actores hay en la tabla “actorˮ.

select count(*) as total_actores
from actor
;

--39. Selecciona todos los actores y ordénalos por apellido en orden ascendente

select *
from actor
order by apellido asc
;

--40. Selecciona las primeras 5 películas de la tabla “filmˮ

select *
from film
limit 5
;

--41. Agrupa los actores por su nombre y cuenta cuántos actores tienen el mismo nombre. ¿Cuál es el nombre más repetido?

select nombre, count(*) as total
from actor
group by nombre
order by total desc
;

--42. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.

select r.rental_id, r.rental_date as fecha_alquiler, c.first_name as nombre, c.last_name as apellido
from rental r --relacionamos las tablas
	join customer c
	on r.customer_id = c.customer_id
;

--43. Muestra todos los clientes y sus alquileres si existen, incluyendo aquellos que no tienen alquileres

select c.customer_id as id_cliente, c.first_name as nombre, c.last_name as apeliido, r.rental_id as id_alquiler, r.rental_date as fecha_alquiler
from customer c
	left join rental r --relacionamos las tablas
	on c.customer_id = r.customer_id
;

--44. Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor esta consulta? ¿Por qué? Deja después de la consulta la contestación

select f.title as "título", c.name as "categoría"
from film f
cross join category c
;
-- No tiene mucho sentido, no aporta nada ya que combina todos los títulos con todas las categorías dando resultados absurdos.

--45.  Encuentra los actores que han participado en películas de la categoría 'Action'

select distinct a.nombre, a.apellido, c.name as "categoría"
from actor a  --relacionamos las tablas
	join film_actor fa
	on a.actor_id = fa.actor_id
	join film_category fc
	on fa.film_id = fc.film_id
	join category c
	on fc.category_id = c.category_id
where c.name = 'Action'
;

--46. Encuentra todos los actores que no han participado en películas.

select a.nombre, a.apellido
from actor a --relacionamos las tablas
	left join film_actor fa --importante usar el left en este caso
	on a.actor_id = fa.actor_id
where fa.film_id is null
;

--47.  Selecciona el nombre de los actores y la cantidad de películas en las que han participado

select a.nombre, a.apellido, count(fa.film_id) as total_peliculas
from actor a  --relacionamos las tablas
	join film_actor fa
	on a.actor_id = fa.actor_id
group by a.actor_id, a.nombre, a.apellido
;

--48. Crea una vista llamada “actor_num_peliculasˮ que muestre los nombres de los actores y el número de películas en las que han participado

create view actor_num_peliculas as --creamos la vista
select a.nombre, a.apellido, count(fa.film_id) as total_peliculas
from actor a --relacionamos las tablas
	left join film_actor fa --importante usar el left en este caso
	on a.actor_id = fa.actor_id
group by a.actor_id, a.nombre, a.apellido
;

--podemos invocarla
select * from actor_num_peliculas
;

--49. Calcula el número total de alquileres realizados por cada cliente.

select c.first_name as nombre, c.last_name as apellido, count(r.rental_id) as total_alquileres --usamos rental_id para que no cuente los no alquilados
from customer c --relacionamos las tablas
	left join rental r
	on c.customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name
;

--50. Calcula la duración total de las películas en la categoría 'Action'.

select 
    sum(f.length) as duracion_total --sumamos la duración de las películas
from film f --relacionamos las tablas
	join film_category fc
	on f.film_id = fc.film_id
	join category c
	on fc.category_id = c.category_id
where c.name = 'Action'  --filtramos
;

--51. Crea una tabla temporal llamada “cliente_rentas_temporalˮ para almacenar el total de alquileres por cliente

create temporary table cliente_rentas_temporal as
select c.customer_id as id_cliente, c.first_name as nombre, c.last_name as apellido, count(r.rental_id) as total_alquileres
from customer c --relacionamos las tablas
	left join rental r --importante usar el left en este caso
	on c.customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name --agrupamos
;

-- Para invocarla
select *
from cliente_rentas_temporal
;

--52. Crea una tabla temporal llamada “peliculas_alquiladasˮ que almacene las películas que han sido alquiladas al menos 10 veces

create temporary table peliculas_alquiladas as  --creamos la tabla temporal
select f.film_id, f.title as "título", count(r.rental_id) as total_alquileres
from film f --relacionamos las tablas
	join inventory i
	on f.film_id = i.film_id
	join rental r
	on i.inventory_id = r.inventory_id
group by f.film_id, f.title
having count(r.rental_id) >= 10 --filtramos despues de agrupar
;

--podemos invocar la tablar temporal
select *
from peliculas_alquiladas
;

--53. Encuentra el título de las películas que han sido alquiladas por el cliente con el nombre ‘Tammy Sandersʼ y que aún no se han devuelto. Ordena los resultados alfabéticamente por título de película

select f.title as "título"
from customer c --relacionamos las tablas
	join rental r
	on c.customer_id = r.customer_id
	join inventory i
	on r.inventory_id = i.inventory_id
	join film f
	on i.film_id = f.film_id
where c.first_name = 'TAMMY' --los datos están en mayúsculas
and c.last_name = 'SANDERS'  --los datos están en mayúsculas
and r.return_date is null   --para identificar los que no se ha devuelto
order by f.title asc
;

--54. Encuentra los nombres de los actores que han actuado en al menos una película que pertenece a la categoría ‘Sci-Fiʼ. Ordena los resultados alfabéticamente por apellido

select distinct a.nombre, a.apellido --evitamos duplicados con distintc
from actor a --relacionamos las tablas
	join film_actor fa
	on a.actor_id = fa.actor_id
	join film_category fc
	on fa.film_id = fc.film_id
	join category c
	on fc.category_id = c.category_id
where c.name = 'Sci-Fi' --filtamos con la categoría y ordenamos
order by a.apellido asc
;

--55.  Encuentra el nombre y apellido de los actores que han actuado en películas que se alquilaron después de que la película ‘Spartacus Cheaperʼ se alquilara por primera vez. Ordena los resultados alfabéticamente por apellido.

select distinct a.nombre, a.apellido
from actor a --relacionamos las tablas
	join film_actor fa
	on a.actor_id = fa.actor_id
	join inventory i
	on fa.film_id = i.film_id
	join rental r
	on i.inventory_id = r.inventory_id
	where r.rental_date > (
    select min(r2.rental_date) --hacemos la subconsulta de la primera vez que se alquilo
    from film f2 --relacionamos las tablas en esta subconsulta
    	join inventory i2
    	on f2.film_id = i2.film_id
    	join rental r2
    	on i2.inventory_id = r2.inventory_id
    where f2.title = 'SPARTACUS CHEAPER' and r2.rental_date is not null) --los datos están en mayúsculas
    order by a.apellido asc
;


--56. Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Musicʼ


select a.nombre, a.apellido
from actor a
where not exists (
    select 1
    from film_actor fa --relacionamos las tablas
    	join film_category fc
    	on fa.film_id = fc.film_id
    	join category c
    	on fc.category_id = c.category_id
    where fa.actor_id = a.actor_id and c.name = 'Music')
;

--57. Encuentra el título de todas las películas que fueron alquiladas por más de 8 días

select distinct f.title as "título" --evitamos con los duplicados con distinct
from rental r	--relacionamos las tablas
	join inventory i
	on r.inventory_id = i.inventory_id
	join film f
	on i.film_id = f.film_id
where r.return_date - r.rental_date > interval '8 days' --operamos con las fechas
;


--58. Encuentra el título de todas las películas que son de la misma categoría que ‘Animationʼ

select f.title as "título"
from film f --relacionamos las tablas
	join film_category fc
	on f.film_id = fc.film_id
where fc.category_id = (  --hacemos la subconsulta del id de Animation
    select c.category_id
    from category c
    where c.name = 'Animation')
;

--59. Encuentra los nombres de las películas que tienen la misma duración que la película con el título ‘Dancing Feverʼ. Ordena los resultados alfabéticamente por título de película

select title as "título"
from film
where length = ( -- consultamos la duración de referencia
    select length
    from film
    where title = 'DANCING FEVER')  --los datos están en mayúsculas
order by title asc
;


--60.  Encuentra los nombres de los clientes que han alquilado al menos 7 películas distintas. Ordena los resultados alfabéticamente por apellido

select c.first_name as nombre, c.last_name as apellido, count(distinct i.film_id) as total_peliculas
from customer c --relacionamos las tablas
	join rental r
	on c.customer_id = r.customer_id
	join inventory i
	on r.inventory_id = i.inventory_id
group by c.customer_id, c.first_name, c.last_name
having count(distinct i.film_id) >= 7  --fitra despues de contar, importante distinct ya que un cliente puede alquilar la misma peli varias veces y se piden películas disitntas
order by c.last_name asc
;

--61. Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría junto con el recuento de alquileres

select 
    c.name as "categoría", count(r.rental_id) as total_alquileres
from rental r --relacionamos las tablas
	join inventory i
	on r.inventory_id = i.inventory_id
	join film_category fc
	on i.film_id = fc.film_id
	join category c
	on fc.category_id = c.category_id
group by c.name
order by total_alquileres desc
;


--62.  Encuentra el número de películas por categoría estrenadas en 2006.

select 
    c.name as "categoría", count(f.film_id) as total_peliculas --contamos películas
from film f --relacionamos las tablas
	join film_category fc
	on f.film_id = fc.film_id
	join category c
	on fc.category_id = c.category_id
where f.release_year = 2006  --filtramos por año
group by c.name  --agrupamos por categorías
order by total_peliculas desc
;

--63. Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos

select 
    s.staff_id as id_empleado, s.first_name as nombre, s.last_name as apellido, st.store_id as id_tienda
from staff s
cross join store st
;

--64. Encuentra la cantidad total de películas alquiladas por cada cliente y muestra el ID del cliente, su nombre y apellido junto con la cantidad de películas alquiladas

select c.customer_id as id_cliente, c.first_name as nombre, c.last_name as apellido, count(r.rental_id) as total_alquileres
from customer c --relacionamos las tablas
	left join rental r --importante usar left join
	on c.customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name
order by total_alquileres desc
;

