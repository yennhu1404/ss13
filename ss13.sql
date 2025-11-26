-- bài 1 
SELECT active, COUNT(*) AS so_luong
FROM customer
GROUP BY active;

SELECT 
    SUM(CASE WHEN active = 1 THEN 1 ELSE 0 END) AS so_khach_hoat_dong,
    SUM(CASE WHEN active = 0 THEN 1 ELSE 0 END) AS so_khach_khong_hoat_dong
FROM customer;

-- bài 2
 SELECT 
    title,
    UPPER(title) AS title_uppercase,
    LENGTH(title) AS title_length
FROM film;

SELECT 
    title,
    UPPER(title) AS title_uppercase,
    LENGTH(title) AS title_length
FROM film
LIMIT 10;


-- bài 3

SELECT 
    YEAR(payment_date) AS year,
    SUM(amount) AS total_payment
FROM payment
GROUP BY YEAR(payment_date)
ORDER BY year;

SELECT
    film_id,
    title,
    description,
    LENGTH(description) AS description_length,
    CASE
        WHEN LENGTH(description) < 50 THEN 'Ngắn'
        WHEN LENGTH(description) BETWEEN 50 AND 100 THEN 'Trung bình'
        ELSE 'Dài'
    END AS do_dai_mo_ta
FROM film;

-- bài 5

SELECT 
    MIN(rental_date) AS earliest_rental,
    MAX(rental_date) AS latest_rental
FROM rental;

-- bài 6
SELECT 
    customer_id,
    AVG(amount) AS average_payment
FROM payment
GROUP BY customer_id
ORDER BY customer_id;

-- bài 7
SELECT 
    CONCAT(LEFT(last_name, 3), ' ', UPPER(first_name)) AS formatted_name
FROM actor;

-- bài 8
SELECT 
    CASE 
        WHEN MONTH(payment_date) BETWEEN 1 AND 3 THEN 'Xuân'
        WHEN MONTH(payment_date) BETWEEN 4 AND 6 THEN 'Hạ'
        WHEN MONTH(payment_date) BETWEEN 7 AND 9 THEN 'Thu'
        WHEN MONTH(payment_date) BETWEEN 10 AND 12 THEN 'Đông'
    END AS season,
    COUNT(*) AS total_transactions
FROM payment
GROUP BY season
ORDER BY season;

-- bài 9
CREATE VIEW customer_payment_view AS
SELECT 
    customer_id,
    SUM(amount) AS total_amount,
    CASE
        WHEN SUM(amount) < 50 THEN 'Ít'
        WHEN SUM(amount) BETWEEN 50 AND 100 THEN 'Trung bình'
        ELSE 'Nhiều'
    END AS category
FROM payment
GROUP BY customer_id;

SELECT * FROM customer_payment_view;

DROP VIEW customer_payment_view;

