
CREATE DATABASE shopping_management;

USE shopping_management;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    supplier VARCHAR(100),
    created_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    age INT CHECK (age >= 18),
    registration_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_amount DECIMAL(10,2) NOT NULL,
    payment_mode VARCHAR(30) DEFAULT 'Cash',
    sale_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SHOW DATABASES;

USE shopping_management;

SHOW TABLES;

DESCRIBE products;
DESCRIBE customers;
DESCRIBE sales;

INSERT INTO products VALUES
(101, 'Samsung Phone', 'Electronics', 25000, 15, 'Samsung Tech', '2025-01-10'),
(102, 'Smart Watch', 'Electronics', 5000, 8, 'Tech World', '2025-01-12'),
(103, 'Laptop', 'Electronics', 55000, 5, 'Dell Technologies', '2025-01-15'),
(104, 'Headphones', 'Electronics', 2000, 20, 'Sony Tech', '2025-01-18'),
(105, 'Bluetooth Speaker', 'Electronics', 3000, 12, 'JBL Tech', '2025-02-01'),
(106, 'Office Chair', 'Furniture', 7500, 10, 'Comfort Furniture', '2025-02-05'),
(107, 'Study Table', 'Furniture', 12000, 7, 'Wood Tech', '2025-02-10'),
(108, 'Bookshelf', 'Furniture', 9000, 15, 'Home Style', '2025-02-15'),
(109, 'T Shirt', 'Clothing', 800, 30, 'Fashion Hub', '2025-03-01'),
(110, 'Jeans', 'Clothing', 1500, 25, 'Denim World', '2025-03-05'),
(111, 'Shoes', 'Clothing', 2500, 18, 'Sports Tech', '2025-03-10'),
(112, 'Backpack', 'Accessories', 1800, 9, 'Bag House', '2025-03-15'),
(113, 'Water Bottle', 'Accessories', 500, 40, 'Steel Tech', '2025-04-01'),
(114, 'Keyboard', 'Electronics', 1500, 6, 'Logitech Tech', '2025-04-05'),
(115, 'Printer', 'Electronics', 8000, 4, 'HP Technologies', '2025-04-10');

INSERT INTO customers VALUES
(201, 'Ananya', 'ananya@gmail.com', 'Bangalore', 22, '2025-01-01'),
(202, 'Rahul', 'rahul@gmail.com', 'Chennai', 25, '2025-01-05'),
(203, 'Priya', 'priya@gmail.com', 'Mysore', 28, '2025-01-10'),
(204, 'Arun', 'arun@gmail.com', 'Hyderabad', 24, '2025-01-15'),
(205, 'Sneha', 'sneha@gmail.com', 'Bangalore', 26, '2025-02-01'),
(206, 'Kiran', 'kiran@gmail.com', 'Chennai', 30, '2025-02-05'),
(207, 'Divya', 'divya@gmail.com', 'Mysore', 23, '2025-02-10'),
(208, 'Manoj', 'manoj@gmail.com', 'Mumbai', 29, '2025-02-15'),
(209, 'Keerthi', 'keerthi@gmail.com', 'Hyderabad', 21, '2025-03-01'),
(210, 'Vijay', 'vijay@gmail.com', 'Bangalore', 27, '2025-03-05'),
(211, 'Akhila', 'akhila@gmail.com', 'Chennai', 25, '2025-03-10'),
(212, 'Ramesh', 'ramesh@gmail.com', 'Mumbai', 32, '2025-03-15'),
(213, 'Kavya', 'kavya@gmail.com', 'Mysore', 22, '2025-04-01'),
(214, 'Sanjay', 'sanjay@gmail.com', 'Hyderabad', 31, '2025-04-05'),
(215, 'Meena', 'meena@gmail.com', 'Bangalore', 24, '2025-04-10');

INSERT INTO sales VALUES
(301, 201, 101, 1, 25000, 'UPI', '2024-12-20'),
(302, 202, 102, 2, 10000, 'Card', '2025-01-10'),
(303, 203, 103, 1, 55000, 'UPI', '2025-01-15'),
(304, 204, 104, 2, 4000, 'Cash', '2025-01-20'),
(305, 205, 105, 1, 3000, 'UPI', '2025-02-01'),
(306, 206, 106, 1, 7500, 'Card', '2025-02-05'),
(307, 207, 107, 1, 12000, 'UPI', '2025-02-10'),
(308, 208, 108, 2, 18000, 'Cash', '2025-02-15'),
(309, 209, 109, 3, 2400, 'UPI', '2025-03-01'),
(310, 210, 110, 2, 3000, 'Card', '2025-03-05'),
(311, 211, 111, 1, 2500, 'Cash', '2025-03-10'),
(312, 212, 112, 2, 3600, 'UPI', '2025-03-15'),
(313, 213, 113, 3, 1500, 'Card', '2025-04-01'),
(314, 214, 114, 2, 3000, 'UPI', '2025-04-05'),
(315, 201, 102, 1, 5000, 'Cash', '2025-04-10'),
(316, 202, 104, 3, 6000, 'UPI', '2025-04-15'),
(317, 203, 101, 1, 25000, 'Card', '2025-05-01'),
(318, 204, 105, 2, 6000, 'UPI', '2025-05-05'),
(319, 205, 103, 1, 55000, 'Card', '2025-05-10'),
(320, 206, 106, 2, 15000, 'Cash', '2025-05-15'),
(321, 207, 107, 1, 12000, 'UPI', '2025-06-01'),
(322, 208, 108, 1, 9000, 'Card', '2025-06-05'),
(323, 209, 109, 2, 1600, 'Cash', '2025-06-10'),
(324, 210, 110, 1, 1500, 'UPI', '2025-06-15'),
(325, 211, 111, 2, 5000, 'Card', '2025-06-20');

INSERT INTO products (product_id, product_name, category, price, stock_quantity, supplier)
VALUES (116, 'USB Cable', 'Electronics', 400, 50, 'Tech World');

SELECT * FROM products;
SELECT * FROM customers;
SELECT * FROM sales;

SELECT * FROM products;

SELECT product_name, price FROM products;

SELECT DISTINCT category FROM products;

SELECT * FROM products
WHERE price > 5000;

SELECT * FROM products
WHERE price < 2000;

SELECT * FROM products
WHERE category = 'Electronics';

SELECT * FROM products
WHERE stock_quantity < 10;

SELECT * FROM products
WHERE category = 'Electronics' AND price > 10000;

SELECT * FROM products
WHERE category = 'Electronics' OR category = 'Furniture';

SELECT * FROM products
WHERE NOT category = 'Clothing';

SELECT * FROM products
WHERE product_name LIKE 'S%';

SELECT * FROM products
WHERE product_name LIKE '%e';

SELECT * FROM products
WHERE product_name LIKE '%Phone%';

SELECT * FROM customers
WHERE customer_name LIKE 'A%';

SELECT * FROM customers
WHERE city IN ('Bangalore', 'Chennai', 'Mysore');

SELECT * FROM products
WHERE price BETWEEN 1000 AND 10000;

SELECT * FROM customers
WHERE age BETWEEN 20 AND 30;

SELECT * FROM products
WHERE supplier LIKE '%Tech%';

SELECT * FROM products
ORDER BY price ASC;

SELECT * FROM products
ORDER BY price DESC;

SELECT * FROM products
ORDER BY price DESC
LIMIT 5;

SELECT * FROM products
ORDER BY price ASC
LIMIT 5;

SELECT * FROM customers
ORDER BY customer_name ASC;

SELECT * FROM sales
ORDER BY sale_date DESC
LIMIT 10;

SELECT * FROM products
ORDER BY stock_quantity ASC;

UPDATE products
SET price = 27000
WHERE product_id = 101;

UPDATE products
SET price = price * 1.10
WHERE category = 'Electronics';

UPDATE products
SET stock_quantity = 20
WHERE product_id = 102;

UPDATE customers
SET city = 'Bangalore'
WHERE customer_id = 204;

UPDATE customers
SET email = 'newemail@gmail.com'
WHERE customer_id = 205;

UPDATE sales
SET payment_mode = 'UPI'
WHERE sale_id = 302;

SELECT * FROM sales
WHERE customer_id = 215;

DELETE FROM sales
WHERE customer_id = 215;

DELETE FROM customers
WHERE customer_id = 215;

SELECT * FROM sales
WHERE product_id = 115;

DELETE FROM sales
WHERE product_id = 115;

DELETE FROM products
WHERE product_id = 115;

DELETE FROM sales
WHERE sale_date < '2025-01-01';

ALTER TABLE products
ADD discount_percentage DECIMAL(5,2) DEFAULT 0;

ALTER TABLE customers
ADD mobile_number VARCHAR(15);

ALTER TABLE products
MODIFY supplier VARCHAR(150);

ALTER TABLE products
RENAME COLUMN created_date TO product_added_date;

ALTER TABLE products
ADD product_status VARCHAR(20) DEFAULT 'Available';

ALTER TABLE products
ADD remarks VARCHAR(100);

ALTER TABLE products
DROP COLUMN remarks;

DESCRIBE products;
DESCRIBE customers;
DESCRIBE sales;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_sales
FROM sales;

SELECT SUM(total_amount) AS total_revenue
FROM sales;

SELECT AVG(price) AS average_product_price
FROM products;

SELECT MAX(price) AS highest_product_price
FROM products;

SELECT MIN(price) AS lowest_product_price
FROM products;

SELECT MAX(total_amount) AS highest_sales_amount
FROM sales;

SELECT SUM(quantity) AS total_quantity_sold
FROM sales;

SELECT AVG(total_amount) AS average_sales_value
FROM sales;

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category;

SELECT category, SUM(stock_quantity) AS total_stock
FROM products
GROUP BY category;

SELECT products.category, SUM(sales.total_amount) AS total_revenue
FROM products
INNER JOIN sales
ON products.product_id = sales.product_id
GROUP BY products.category;

SELECT payment_mode, COUNT(*) AS total_transactions
FROM sales
GROUP BY payment_mode;

SELECT products.product_name, SUM(sales.quantity) AS total_quantity_sold
FROM products
INNER JOIN sales
ON products.product_id = sales.product_id
GROUP BY products.product_id, products.product_name;

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category
HAVING COUNT(*) > 3;

SELECT products.product_name, SUM(sales.quantity) AS total_quantity_sold
FROM products
INNER JOIN sales
ON products.product_id = sales.product_id
GROUP BY products.product_id, products.product_name
HAVING SUM(sales.quantity) > 5;

SELECT payment_mode, COUNT(*) AS total_transactions
FROM sales
GROUP BY payment_mode
HAVING COUNT(*) > 5;

SELECT customers.customer_name, sales.sale_id, sales.quantity, sales.total_amount, sales.payment_mode, sales.sale_date
FROM customers
INNER JOIN sales
ON customers.customer_id = sales.customer_id;

SELECT products.product_name, sales.quantity
FROM products
INNER JOIN sales
ON products.product_id = sales.product_id;

SELECT customers.customer_name, products.product_name, sales.total_amount
FROM sales
INNER JOIN customers
ON sales.customer_id = customers.customer_id
INNER JOIN products
ON sales.product_id = products.product_id;

SELECT customers.customer_name, products.product_name
FROM sales
INNER JOIN customers
ON sales.customer_id = customers.customer_id
INNER JOIN products
ON sales.product_id = products.product_id;

SELECT customers.customer_name, sales.sale_id, sales.total_amount
FROM customers
LEFT JOIN sales
ON customers.customer_id = sales.customer_id;

SELECT products.product_name, sales.sale_id, sales.quantity
FROM products
LEFT JOIN sales
ON products.product_id = sales.product_id;

SELECT sales.sale_id, customers.customer_name, sales.total_amount
FROM sales
RIGHT JOIN customers
ON sales.customer_id = customers.customer_id;

SELECT customers.customer_name, products.product_name, products.category, sales.quantity, sales.payment_mode, sales.total_amount
FROM sales
INNER JOIN customers
ON sales.customer_id = customers.customer_id
INNER JOIN products
ON sales.product_id = products.product_id;

SELECT * FROM products;

SELECT * FROM products
WHERE stock_quantity < 10;

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

SELECT * FROM products
ORDER BY price DESC
LIMIT 1;

SELECT * FROM products
ORDER BY price ASC
LIMIT 1;

SELECT * FROM customers;

SELECT sales.sale_id, customers.customer_name, products.product_name, sales.quantity, sales.total_amount, sales.payment_mode, sales.sale_date
FROM sales
INNER JOIN customers
ON sales.customer_id = customers.customer_id
INNER JOIN products
ON sales.product_id = products.product_id;

SELECT SUM(total_amount) AS total_revenue
FROM sales;

SELECT payment_mode, SUM(total_amount) AS total_revenue
FROM sales
GROUP BY payment_mode;

SELECT products.product_name, SUM(sales.quantity) AS total_quantity_sold
FROM products
INNER JOIN sales
ON products.product_id = sales.product_id
GROUP BY products.product_id, products.product_name
ORDER BY total_quantity_sold DESC;

SELECT customers.customer_name, SUM(sales.total_amount) AS total_purchase_amount
FROM customers
INNER JOIN sales
ON customers.customer_id = sales.customer_id
GROUP BY customers.customer_id, customers.customer_name;

SELECT products.product_name, SUM(sales.total_amount) AS total_revenue
FROM products
INNER JOIN sales
ON products.product_id = sales.product_id
GROUP BY products.product_id, products.product_name
ORDER BY total_revenue DESC
LIMIT 1;

SELECT customers.customer_name, sales.sale_id, sales.total_amount
FROM customers
INNER JOIN sales
ON customers.customer_id = sales.customer_id
ORDER BY sales.total_amount DESC
LIMIT 1;

SELECT products.product_name
FROM products
LEFT JOIN sales
ON products.product_id = sales.product_id
WHERE sales.sale_id IS NULL;

SELECT customers.customer_name
FROM customers
LEFT JOIN sales
ON customers.customer_id = sales.customer_id
WHERE sales.sale_id IS NULL;

SELECT products.category, SUM(sales.total_amount) AS total_revenue
FROM products
INNER JOIN sales
ON products.product_id = sales.product_id
GROUP BY products.category
ORDER BY total_revenue DESC
LIMIT 1;

SELECT * FROM products
WHERE stock_quantity < 5;

SELECT payment_mode, SUM(total_amount) AS total_revenue
FROM sales
GROUP BY payment_mode;

SELECT products.product_name, SUM(sales.quantity) AS total_quantity_sold
FROM products
INNER JOIN sales
ON products.product_id = sales.product_id
GROUP BY products.product_id, products.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

SELECT customers.customer_name, COUNT(DISTINCT sales.product_id) AS different_products_purchased
FROM customers
INNER JOIN sales
ON customers.customer_id = sales.customer_id
GROUP BY customers.customer_id, customers.customer_name
HAVING COUNT(DISTINCT sales.product_id) > 1;

SELECT MONTH(sale_date) AS sale_month, YEAR(sale_date) AS sale_year,
SUM(total_amount) AS monthly_revenue,
COUNT(*) AS total_transactions
FROM sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sale_year, sale_month;
