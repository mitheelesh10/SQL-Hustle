-- 1. List all movies currently rented out (not yet returned)
SELECT m.title, r.return_date FROM movies AS m
JOIN 
rentals AS r ON m.movie_id = r.movie_id WHERE r.return_date IS NULL;

-- 2. Find the top 5 most rented movies of all time.
SELECT m.title, COUNT(*) AS total_rentals -- here we use * it fetch all recoreds inculde null as well
FROM movies AS m
JOIN rentals AS r ON m.movie_id = r.movie_id
GROUP BY m.title
ORDER BY total_rentals DESC
LIMIT 5;

-- 3. Calculate the total revenue generated from movie rentals per month. 
SELECT MONTH(payment_date) AS month, SUM(amount) AS total_revenue
FROM payments
WHERE amount IS NOT NULL
GROUP BY MONTH(payment_date)
ORDER BY month;

-- 4. Identify customers who have rented the most movies.
SELECT c.name, COUNT(r.rental_id) as total_rentals
FROM customers AS c
JOIN rentals AS r ON c.customer_id = r.customer_id
GROUP BY c.name
ORDER BY total_rentals DESC;

-- 5. Find the average rental duration for each movie.
SELECT  m.title, AVG(DATEDIFF(r.return_date, r.rental_date)) AS avg_days
FROM movies AS m
JOIN rentals AS r ON m.movie_id = r.movie_id
WHERE r.return_date IS NOT NULL
GROUP BY m.title;

-- 6. List customers with overdue rentals (rented more than 7 days ago and not returned).
SELECT c.name, r.rental_date
FROM customers c
JOIN rentals r ON c.customer_id = r.customer_id
WHERE r.return_date IS NULL
AND DATEDIFF(CURDATE(), r.rental_date) > 7;

-- 7. Calculate the number of rentals per genre.
SELECT m.genre, COUNT(r.rental_id) AS total_rentals
FROM movies AS m
JOIN rentals AS r ON m.movie_id = r.movie_id
GROUP BY m.genre;

-- 8. Find movies that have never been rented.
SELECT m.title
FROM movies AS m
LEFT JOIN rentals AS r ON m.movie_id = r.movie_id
WHERE r.rental_id IS NULL;

-- 9. Identify the most profitable movie (highest total rental revenue).
SELECT m.title, SUM(p.amount) AS total_revenue
FROM movies AS m
JOIN rentals AS r ON m.movie_id = r.movie_id
JOIN payments AS p ON r.rental_id = p.rental_id
WHERE p.amount IS NOT NULL
GROUP BY m.title
ORDER BY total_revenue DESC
LIMIT 1;

-- 10. Find the busiest day of the week for rentals.
SELECT DAYNAME(rental_date) AS day, COUNT(*) AS total_rentals
FROM rentals
GROUP BY DAYNAME(rental_date)
ORDER BY total_rentals DESC
LIMIT 1;


