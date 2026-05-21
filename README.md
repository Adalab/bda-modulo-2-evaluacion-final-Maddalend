# EVALUACIÓN MÓDULO 2

La evaluación del Módulo 2 consta de dos ejercicios cuyo objetivo es evaluar las competencias adquiridas por cada alumna:

* Dominar las queries básicas: SELECT; UPDATE; DELETE; INSERT 
* Dominar las funciones groupby, where y `having``
* Dominar el uso de joins (incluyendo union y `union all``)*
* Apis 
* Python + MySQL 
* Dominar el uso de subconsultas

## EJERCICIO 1

#### Objetivo: extraer datos de películas utilizando una API, almacenarlos en un DataFrame y finalmente crear una base de datos con la estructura adecuada. 

Empezaremos instalando todas las bibliotecas necesarias:

```bash
import requests
import pandas as pd
import mysql.connector 
from mysql.connector import Error
import numpy as np
import json
```
Usamos la API de la siguiente manera
```bash
url = "https://beta.adalab.es/resources/apis/pelis/pelis.json"


datos = requests.get(url)
print(datos.status_code)
print(datos.content)

datos_films = datos.json()
print(datos_films)
```


Para ver la información en formato dataframe:





```bash
df_datos_films = pd.DataFrame(datos_films)
df_datos_films
```

Vamos a conectar python con MySQL, cada una poniendo su contraseña en "password".

```bash
import mysql.connector
from mysql.connector import Error

try:
    conexion = mysql.connector.connect(
        host = "127.0.0.1",
        user = "root",
        password = "ezezaguna"
    )
    print("conexión exitosa")
except Error as e:
    print(e)

try:
    cursor = conexion.cursor()
    query = "CREATE DATABASE IF NOT EXISTS films"
    cursor.execute(query)
    print("Query exitosa")
except Error as e:
    print(e)     
````

Creamos una tabla en MySQL desde Python


```bash
cursor.execute("use films")

query = '''CREATE TABLE peliculas (
    id INT NOT NULL,
    titulo VARCHAR(255) NOT NULL,
    año INT NOT NULL,
    duracion INT NOT NULL,
    genero VARCHAR(100) NOT NULL,
    adultos BOOLEAN NOT NULL,
    subtitulos TEXT NOT NULL,
    PRIMARY KEY (id)
);'''
cursor.execute(query)
````

E introducimos los datos de la tabla de python en la tabla creada en MySQL

```bash
query_insert = '''   INSERT INTO peliculas (id, titulo, año, duracion, genero,
                              adultos, subtitulos)
VALUES (%s, %s, %s, %s, %s, %s, %s)  '''
 
df_clean = df_datos_films.replace({np.nan: None, 'nan': None, 'Nan': None})
datos = df_datos_films.values.tolist()

cursor.executemany(query_insert, datos)
conexion.commit()
print(f"Se han insertado nuevos {cursor.rowcount} valores")
````

Pero no da error porque una columna de nuestra data es una lista, que a su vez está en una lista. Para solucionar ese error, pasamos a formato json la columna que queremos, de la siguiente manera: 

```bash
for fila in datos:
    if isinstance(fila[6], list):
        fila[6] = json.dumps(fila[6])
```        


Una vez introducido los valores, podemos empezar a hacer búsquedas desde phyton. Por ejemplo:

* Busca las peliculas cuya duración sea superior a 120 minutos

```bash
query = ''' SELECT COUNT(*) AS total_peliculas
FROM peliculas
WHERE duracion > 120;'''
````

* ¿Cuántas películas incluyen subtítulos en español?

```bash
 query2 = '''SELECT COUNT(*) AS total_peliculas
FROM peliculas
WHERE subtitulos LIKE '%"es"%';'''
````
* ¿Cuántas películas tienen contenido adulto?

```bash 
query3 = '''SELECT COUNT(*) AS total_peliculas
FROM peliculas
WHERE adultos = TRUE;'''
````

De esta forma podemos realizar todas las búsquedas que nos piden. 


## EJERCICIO 2

#### Objetivo: realizar búsquedas con MySQL de una base de datos llamada Sakila, donde tenemos información de alquiler de películas, con tablas como como film (películas), actor (actores), customer (clientes), rental (alquileres), category (categorías), entre otras. 

La primera búsqueda que se nos pide es la siguiente:

* Selecciona todos los nombres de las películas sin que aparezcan duplicados

Para ello, utilizamos en comando SELECT DISCTINCT, que realizará la búsqueda de todo lo que es diferente de la tabla que escojamos, en este caso, películas. 

```bash
SELECT DISTINCT title 
FROM film;
````

En la segunda búsqueda nos piden una búsqueda con una condición:

* Muestra los nombres de todas las películas que tengan una clasificación de "PG-13". Para ello seleccionamos la columna "title" de la tabla film.
* Para la condicion, utilizaremos el WHERE

```bash
SELECT title  
FROM film 
WHERE rating = "PG-13";
````
Tercera búsqueda:
* Encuentra el título y la descripción de todas las películas que contengan la palabra "amazing" en su descripción:

```bash
SELECT title, description
FROM film
WHERE description LIKE '%amazing%';
````

Cuarta búsqueda:
* Encuentra el título de todas las películas que tengan una duración mayor a 120 minutos

```bash
SELECT title 
FROM film
WHERE length > 120;
```
 Cuando la pregunta sea:

 * Encuentra la cantidad total de películas en cada clasificación de la tabla film y muestra la clasificación junto con el recuento 
 
 Tenemos que hacer un recuento y ordenar el resultado. Para ello utilizaremos el comando COUNT y el GROUP BY:

```bash
SELECT rating, COUNT(*) AS total_rating
FROM film
GROUP BY rating;
```
Para los ejercicios 10, 11, 12 y 13 necesitamos relacionar tablas para buscar la información que nos piden. Para ello utilizaremos el JOIN. 

Y para finalizar, el ejercicio 15 nos pide una condicion en el cual aparece un rango. Para ello utilizaremos un BETWEEN.  

* Encuentra el título de todas las películas que fueron lanzadas entre el año 2005 y 2010

```bash
SELECT title
FROM film
WHERE release_year BETWEEN 2005 and 2010;
```
