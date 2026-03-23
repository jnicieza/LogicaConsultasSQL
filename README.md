📦📊 DataProject: Lógica de Consultas SQL (Shakila)

📝 Descripción del Proyecto
Este proyecto consiste en la resolución de una serie de ejercicios de consultas SQL en PostgreSQL utilizando la base de datos Sakila.
El objetivo principal es desarrollar y consolidar habilidades en SQL, abarcando desde consultas básicas hasta operaciones avanzadas como:
- joins (inner, left, cross)
- subconsultas
- agregaciones (count, sum, avg)
- vistas y tablas temporales
- lógica de filtrado y análisis

📁 Estructura del Proyecto

📦 LogicaConsultasSQL
├── 📁 sql
│ └── LogicaConsultasSQL.sql
├── 📁 docs
│ └── Shakila_postgres_bbdd
└── README.md

🗄️ Base de Datos
Nombre: Shakila
Tipo: Base de datos relacional
Motor: PostgreSQL

📌 Descripción
La base de datos Sakila simula un sistema de alquiler de películas, incluyendo:
- Clientes (customer)
- Películas (film)
- Actores (actor)
- Alquileres (rental)
- Inventario (inventory)

Categorías (category)
🎯 Objetivos del Proyecto
- Practicar consultas SQL desde nivel básico a avanzado
- Comprender relaciones entre tablas
- Aplicar lógica de negocio en consultas
- Optimizar consultas mediante buenas prácticas

🔍 Procesos Realizados

🧱 Creación y estructura
- Creación del esquema de la base de datos
- Análisis de relaciones entre tablas
- Identificación de claves primarias y foráneas

🔎 Consultas básicas
- Selección de datos (select)
- Filtrado (where)
- Ordenación (order by)
- Uso de limit

📊 Agregaciones
- Conteos (count)
- Sumas (sum)
- Promedios (avg)

🔗 Joins
- inner join → relaciones directas
- left join → inclusión de valores nulos
- cross join → combinaciones cartesianas

🧠 Consultas avanzadas
- Subconsultas
- Uso de exists / not exists
- group by y having
- count(distinct ...)

🗂️ Objetos SQL
- Creación de vistas (view)
- Uso de tablas temporales (temporary table)

📌 Ejercicios Destacados
Algunos de los ejercicios más relevantes realizados:
- Conteo de películas por categoría
- Clientes con mayor número de alquileres
- Actores que han participado en categorías específicas
- Actores sin participación en películas
- Películas alquiladas por más de X días
- Comparaciones con subconsultas (duración, fechas, medias)
- Consultas complejas con múltiples joins
- Análisis de alquileres por cliente y categoría

💡 Conceptos Clave Aprendidos
-Diferencia entre count(*) y count(columna)
-Importancia de distinct para evitar duplicados
-Uso correcto de having vs where
-Manejo de valores null
-Sensibilidad a mayúsculas/minúsculas en textos
-Diseño lógico de consultas complejas

⚠️ Problemas Encontrados
- Sensibilidad a mayúsculas en los títulos de películas
- Duplicados en joins múltiples
- Subconsultas que devuelven null
-Dificultad para estructurar joins complejos

🧠 Soluciones Aplicadas
-Uso de distinct para evitar duplicados
-Validación de subconsultas antes de integrarlas
-Descomposición de problemas en pasos más simples

🚀 Ejemplo de Consulta
select 
    c.first_name,
    c.last_name,
    count(distinct i.film_id) as total_peliculas
from customer c
join rental r
on c.customer_id = r.customer_id
join inventory i
on r.inventory_id = i.inventory_id
group by c.customer_id, c.first_name, c.last_name
having count(distinct i.film_id) >= 7
order by c.last_name asc;

⚙️ Requisitos
-PostgreSQL
-Base de datos Sakila cargada.
-Cliente SQL (DBeaver)

📈 Conclusión
Este proyecto ha permitido:
- Consolidar conocimientos en SQL
- Comprender estructuras de bases de datos relacionales
- Resolver problemas reales mediante consultas complejas

Desarrollar pensamiento lógico aplicado a datos

🤝 Contribuciones
Proyecto académico. Se pueden realizar mejoras como:
Optimización de consultas

Implementación de CTE (with)

📄 Licencia
Uso académico.

✍️ Autor

Javier Nicieza
https://github.com/jnicieza
