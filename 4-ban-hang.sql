INSERT INTO orders (customer_id, product, quantity, price, order_date)
VALUES (
    (SELECT id FROM customers WHERE name = 'Bình'),
    'Laptop',
    1,
    1500.00,
    '2025-10-10'
);

UPDATE orders
SET quantity = 3
WHERE product = 'Laptop'
  AND customer_id = (SELECT id FROM customers WHERE name = 'An')
  AND order_date = '2025-10-01';

DELETE FROM orders
WHERE quantity = 0;

SELECT 
    c.name AS customer_name,
    o.product,
    (o.quantity * o.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY total_amount DESC;

SELECT 
    c.name AS customer_name,
    SUM(o.quantity * o.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
GROUP BY c.name
HAVING SUM(o.quantity * o.price) > 2000
ORDER BY total_amount DESC;

SELECT DISTINCT c.name, c.city
FROM orders o
JOIN customers c ON o.customer_id = c.id
WHERE c.city = 'Hà Nội'
  AND o.product ILIKE '%Laptop%';

SELECT 
    c.name AS customer_name,
    SUM(o.quantity * o.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
GROUP BY c.name
ORDER BY total_amount DESC
LIMIT 3;

