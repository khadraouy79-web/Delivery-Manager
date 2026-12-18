USE delivery_service;

-- =====================================
-- DATA MANIPULATION
-- =====================================

-- Update a delivery amount
UPDATE deliveries
SET amount = 4000
WHERE id = 31;

-- Delete a delivery
DELETE FROM deliveries
WHERE id = 35;

-- Assign deliveries to courier 6
UPDATE deliveries
SET courier_id = 6
WHERE id IN (10, 20, 30);


-- =====================================
-- SEARCH AND FILTERING
-- =====================================

-- Display all couriers
SELECT * FROM couriers;

-- Display all deliveries
SELECT * FROM deliveries;

-- Display pending deliveries
SELECT * FROM deliveries
WHERE status = 'pending';

-- Display completed deliveries
SELECT * FROM deliveries
WHERE status = 'delivered';

-- Display deliveries above 500 DH
SELECT * FROM deliveries
WHERE amount > 500;

-- Display completed deliveries between two dates
SELECT * FROM deliveries
WHERE status = 'delivered'
AND delivery_date BETWEEN '2026-09-01' AND '2026-11-30';

-- Display deliveries by courier
SELECT * FROM deliveries
WHERE courier_id = 6;

-- Search deliveries by description
SELECT * FROM deliveries
WHERE description LIKE '%gaming%';

-- Sort deliveries by amount
SELECT * FROM deliveries
ORDER BY amount DESC;

-- Sort deliveries by date
SELECT * FROM deliveries
ORDER BY delivery_date ASC;ASSROOM
ASSIGNMENTS
ACTIVITÉS DE CLASSE
ABSENCES
CURSUS
COMMITMENT
SETTINGS


-- Display the top 5 highest amounts
SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 5;

-- Display the last 10 registered deliveries
SELECT * FROM deliveries
ORDER BY id DESC
LIMIT 10;


-- =====================================
-- STATISTICS
-- =====================================

-- Calculate total amount
SELECT SUM(amount) AS total_amount
FROM deliveries;

-- Calculate delivered amount
SELECT SUM(amount) AS delivered_amount
FROM deliveries
WHERE status = 'delivered';

-- Calculate pending amount
SELECT SUM(amount) AS pending_amount
FROM deliveries
WHERE status = 'pending';

-- Count all deliveries
SELECT COUNT(*) AS total_deliveries
FROM deliveries;

-- Calculate average amount
SELECT ROUND(AVG(amount), 2) AS average_amount
FROM deliveries;

-- Find the delivery with the highest amount
SELECT * FROM deliveries
WHERE amount = (
    SELECT MAX(amount)
    FROM deliveries
);

-- Find the delivery with the lowest amount
SELECT * FROM deliveries
WHERE amount = (
    SELECT MIN(amount)
    FROM deliveries
);

-- Calculate monthly delivered amount
SELECT SUM(amount) AS monthly_amount
FROM deliveries
WHERE status = 'delivered'
AND MONTH(delivery_date) = 11
AND YEAR(delivery_date) = 2026;

-- Count monthly delivered orders
SELECT COUNT(*) AS monthly_deliveries
FROM deliveries
WHERE status = 'delivered'
AND MONTH(delivery_date) = 11
AND YEAR(delivery_date) = 2026;


-- =====================================
-- JOINS AND GROUPING
-- =====================================

-- Display deliveries with courier names
SELECT deliveries.order_reference,
       deliveries.description,
       couriers.name
FROM deliveries
INNER JOIN couriers
ON deliveries.courier_id = couriers.id;

-- Display deliveries assigned to Youssef Karim
SELECT deliveries.order_reference,
       deliveries.description,
       couriers.name
FROM deliveries
INNER JOIN couriers
ON deliveries.courier_id = couriers.id
WHERE couriers.name = 'Youssef Karim';

-- Count deliveries per courier
SELECT couriers.name,
       COUNT(*) AS total_deliveries
FROM deliveries
INNER JOIN couriers
ON deliveries.courier_id = couriers.id
GROUP BY couriers.id, couriers.name;

-- Calculate total amount per courier
SELECT couriers.name,
       SUM(deliveries.amount) AS total_amount
FROM deliveries
INNER JOIN couriers
ON deliveries.courier_id = couriers.id
GROUP BY couriers.id, couriers.name
ORDER BY total_amount DESC;

-- Count deliveries by status
SELECT status, COUNT(*) AS total
FROM deliveries
GROUP BY status;