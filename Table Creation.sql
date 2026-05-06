create database Movie_Rental_Service; 
USE Movie_Rental_Service; 

-- Creating table for movie 
CREATE TABLE movies (
    movie_id INT PRIMARY KEY, -- PK
    title VARCHAR(50),
    release_year INT,
    genre VARCHAR(50),
    rental_rate DECIMAL(5,2));
    
    -- Creating table for customers 
    CREATE TABLE customers (
    customer_id INT PRIMARY KEY, -- PK
    name VARCHAR(100),
    phone VARCHAR(15),
    membership_date DATE);
    
     -- Creating table for rentals
     CREATE TABLE rentals (
    rental_id INT PRIMARY KEY, -- PK
    customer_id INT,
    movie_id INT,
    rental_date DATE,
    return_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id), -- FK
	FOREIGN KEY (movie_id) REFERENCES movies(movie_id)); -- FK

   -- Creating table for payments
   CREATE TABLE payments (
    payment_id INT PRIMARY KEY, -- PK
    rental_id INT,
    payment_date DATE,
    amount DECIMAL(8,2),
    FOREIGN KEY (rental_id) REFERENCES rentals(rental_id)); -- FK

    
    

