USE Movie_Rental_Service; 

-- Entries in movies table
INSERT INTO movies VALUES
(1,'Dangal',2016,'Drama',250),
(2,'RRR',2022,'Action',300),
(3,'KGF Chapter 2',2022,'Action',280),
(4,'3 Idiots',2009,'Comedy',220),
(5,'Drishyam',2015,'Thriller',260),
(6,'Bahubali',2015,'Action',350),
(7,'Pathaan',2023,'Action',320),
(8,'Jawan',2023,'Action',330),
(9,'Chhichhore',2019,'Drama',240),
(10,'War',2019,'Action',310),
(11,'Andhadhun',2018,'Thriller',270),
(12,'PK',2014,'Comedy',230),
(13,'Gadar 2',2023,'Action',340),
(14,'Tumbbad',2018,'Horror',260),
(15,'Article 15',2019,'Crime',250);
select*from movies;

-- Entries in customers Table
INSERT INTO customers VALUES
(1,'Mithhelesh Dumbhare','9876543210','2025-01-10'),
(2,'rathmesh Nirwan','9876501234','2025-02-15'),
(3,'Kavita Dumbhare','9123456780','2025-03-05'),
(4,'Neha Singh','9988776655','2025-04-20'),
(5,'Vijay Dumbhare','9090909090','2025-05-18'),
(6,'Anjali Mehta','9012345678','2025-06-22'),
(7,'Rohit Jain','9871234567','2025-07-11'),
(8,'Sneha Kapoor','9898989898','2025-08-09'),
(9,'Karan Malhotra','9001122334','2025-09-01'),
(10,'Pooja Desai','9111223344','2025-10-12');
select*from customers;

-- Entries in rentals table
INSERT INTO rentals VALUES
(1,1,1,'2026-01-02','2026-01-06'),
(2,2,2,'2026-01-05',NULL),          
(3,3,3,'2026-01-08','2026-01-12'),
(4,1,2,'2026-01-15','2026-01-20'),
(5,4,4,'2026-02-01',NULL),          
(6,5,5,'2026-02-03','2026-02-09'),
(7,2,2,'2026-02-10','2026-02-14'),
(8,6,6,'2026-02-18',NULL),          
(9,7,7,'2026-03-01','2026-03-05'),
(10,8,8,'2026-03-06','2026-03-11'),
(11,9,2,'2026-03-12',NULL),         
(12,10,3,'2026-03-15','2026-03-20'),
(13,3,1,'2026-04-01','2026-04-05'),
(14,4,2,'2026-04-07',NULL),         
(15,5,9,'2026-05-01','2026-05-06');
select*from rentals;

-- Entries in payments table
INSERT INTO payments VALUES
(1,1,'2026-01-02',250),
(2,2,NULL,NULL),          
(3,3,'2026-01-08',280),
(4,4,'2026-01-15',300),
(5,5,NULL,NULL),         
(6,6,'2026-02-03',260),
(7,7,'2026-02-10',300),
(8,8,NULL,NULL),          
(9,9,'2026-03-01',320),
(10,10,'2026-03-06',330),
(11,11,NULL,NULL),        
(12,12,'2026-03-15',280),
(13,13,'2026-04-01',250),
(14,14,NULL,NULL),       
(15,15,'2026-05-01',240);
select*from  payments;









