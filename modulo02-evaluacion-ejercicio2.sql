USE sakila;

-- Selecciona todos los nombres de las películas sin que aparezcan duplicados
SELECT DISTINCT title 
FROM film;

-- Muestra los nombres de todas las películas que tengan una clasificación de "PG-13"
SELECT *  
FROM film 
WHERE rating = "PG-13";

-- Encuentra el título y la descripción de todas las películas que contengan la palabra "amazing" en su descripción
SELECT title, description
FROM film
WHERE description LIKE '%amazing%';

-- Encuentra el título de todas las películas que tengan una duración mayor a 120 minutos
SELECT title 
FROM film
WHERE length > 120;

-- Recupera los nombres de todos los actores
SELECT first_name, last_name
FROM actor;

-- Encuentra el nombre y apellido de los actores que tengan "Gibson" en su apellido
SELECT first_name, last_name
FROM actor WHERE last_name LIKE "Gibson";

-- Encuentra los nombres de los actores que tengan un actor_id entre 10 y 20
SELECT first_name, last_name
FROM actor WHERE actor_id BETWEEN 10 AND 20; 

