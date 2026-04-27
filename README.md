# 📊 Proyecto SQL - Análisis de Datos y Resolución de Consultas sobre Sakila

## 📌 Descripción del proyecto

Este proyecto consiste en la resolución de un conjunto de consultas SQL sobre la base de datos **Sakila**, con el objetivo de aplicar los conocimientos adquiridos en el módulo de bases de datos.

A lo largo del desarrollo se han utilizado diferentes técnicas para obtener información, demostrando la capacidad de análisis, comprensión de datos y uso eficiente del lenguaje SQL.


## 🗂️ Estructura del proyecto

```
├── 📂 data
│ └── sakila.sql
│ └── esquema.png
├── 📂 queries
│ └── consultas.sql
├── 📄 README.md
```

- **data/**: contiene el archivo de la base de datos y una imagen de la entidad relación de las tablas 
- **queries/**: contiene todas las consultas realizadas durante el proyecto  
- **README.md**: documentación del proyecto  


## 🧠 Objetivos

- Aplicar consultas SQL sobre una base de datos relacional  
- Analizar datos y extraer información relevante  
- Comprender la estructura y relaciones entre tablas  
- Implementar buenas prácticas en SQL  


## 🛠️ Herramientas utilizadas

- PostgreSQL  
- DBeaver  
- GitHub  


## 🧩 Base de datos utilizada

Se ha utilizado la base de datos **Sakila**, que simula un sistema de alquiler de películas.

### Tablas principales utilizadas:

- `film`
- `actor`
- `customer`
- `rental`
- `payment`
- `category`
- `film_actor`
- `film_category`
- `inventory`
- `staff`
- `store`


## 🔗 Relaciones entre tablas

El proyecto trabaja con múltiples relaciones, destacando:

- `film ↔ film_actor ↔ actor`
- `film ↔ film_category ↔ category`
- `film ↔ inventory ↔ rental`
- `customer ↔ rental ↔ payment`

Estas relaciones permiten realizar consultas complejas mediante `JOIN`.


## 🧮 Tipos de consultas realizadas

### 🔹 Consultas básicas
- `SELECT`
- `WHERE`
- `ORDER BY`

### 🔹 Agregaciones
- `COUNT`
- `SUM`
- `AVG`
- `VARIANCE`
- `STDDEV`

### 🔹 Agrupaciones
- `GROUP BY`
- `HAVING`

### 🔹 Relaciones entre tablas
- `INNER JOIN`
- `LEFT JOIN`
- `CROSS JOIN`

### 🔹 Subconsultas
Se han utilizado para:
- Comparaciones con valores agregados  
- Filtrado dinámico de resultados  

### 🔹 Vistas

Se ha creado la vista:

```sql
actor_num_peliculas
```

Permite reutilizar una consulta para analizar el número de películas por actor.

### 🔹 Tablas temporales

Se han utilizado tablas temporales para almacenar resultados intermedios:

- `cliente_rentas_temporal`
- `peliculas_alquiladas`


## 📈 Ejemplos de análisis realizados

- Películas con duración superior al promedio  
- Clientes que más dinero han gastado  
- Actores más activos  
- Alquileres por mes  
- Películas más alquiladas  
- Análisis por categorías  
- Detección de alquileres no devueltos  


## ⚠️ Consideraciones importantes

- La base de datos Sakila utiliza valores en **mayúsculas**, lo que afecta a las comparaciones  
- Algunas consultas pueden no devolver resultados debido a la naturaleza del dataset  
- Se ha utilizado `DISTINCT` para evitar duplicados en resultados  


## ✅ Buenas prácticas aplicadas

- Uso de alias (`a`, `c`, `f`, etc.)  
- Comentarios en cada consulta  
- Estructura clara de las queries  
- Uso adecuado de `JOIN`, `GROUP BY` y subconsultas  
- Validación de resultados  


## 📌 Conclusión

Este proyecto ha permitido consolidar conocimientos fundamentales de SQL, así como desarrollar habilidades de análisis de datos y comprensión de estructuras relacionales.

Se han aplicado técnicas avanzadas como subconsultas, vistas y tablas temporales, cumpliendo con todos los requisitos del proyecto.


## ✒️ Autor

- Tania Moreira Loor
- GitHub: https://github.com/TaniaMoreiraLoor
