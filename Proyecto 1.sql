*/ Proyecto: base de datos real de una empresa de alquiler de películas 🎬 */
-- No pude crear con el comando porque ya existe en MYSQL sino existiera podria crearl
CREATE DATABASE sakila;
USE sakila;
SHOW tables;

*/ Primero 10 clientes de mi tabla registrados */

SELECT last_name FROM customer LIMIT 10;
SELECT * FROM customer LIMIT 10;

*/ Ver solo nombre y el email de la cada customer */
SELECT first_name, last_name, email FROM customer LIMIT 10;

*/ Clientes Activos */

SELECT * FROM customer WHERE active = 1;

*/ Ver peliculas largas (+120 min) */
SELECT title, length FROM film WHERE length > 120 ORDER BY length DESC;

*/Buscar películas que tengan "LOVE"*/

SHOW TABLES;
SELECT * FROM customer LIMIT 5;

------------------------------------------------------------------

*/ Pasamos a la parte de combinar información de diversas tablas con el JOIN*/
*/Si queremos ver qué clientes alquilaron películas y cuánto pagaron, usamos JOIN:
*/ Tabla Costumer (tengo el id costumer ) + Tala Rental ( tengo el id constumer) + Tala Payment ( tengo el id del costumer)
SELECT c.first_name, c.last_name, r.rental_date, p.amount FROM customer c 
JOIN rental r ON r.customer_id = c.customer_id
JOIN payment p ON r.rental_id = p.rental_id;

*/Quienes gastan mas dinero de los clientes*/
SELECT c.first_name, c.last_name, SUM(p.amount) AS total_spent FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 10;

*/ Queremos ver cuánto se vendió por ciudad */ 
SELECT a.city_id, SUM(p.amount) AS total_sales FROM customer c 
JOIN address a ON a.address_id = c.address_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY a.city_id
ORDER BY total_sales DESC;

*/ Queremos ver las pedidas mas rentadas */
SELECT f.title, COUNT(r.rental_id) AS times_rented
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id
ORDER BY times_rented DESC
LIMIT 10;




