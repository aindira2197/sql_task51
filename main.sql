CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    country VARCHAR(255) NOT NULL,
    city VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20) NOT NULL
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE order_items (
    id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (id, name, email, country, city, address, phone_number)
VALUES
(1, 'John Doe', 'john.doe@example.com', 'USA', 'New York', '123 Main St', '123-456-7890'),
(2, 'Jane Doe', 'jane.doe@example.com', 'Canada', 'Toronto', '456 Elm St', '987-654-3210'),
(3, 'Bob Smith', 'bob.smith@example.com', 'Mexico', 'Mexico City', '789 Oak St', '555-123-4567');

INSERT INTO orders (id, customer_id, order_date, total)
VALUES
(1, 1, '2022-01-01', 100.00),
(2, 1, '2022-01-15', 200.00),
(3, 2, '2022-02-01', 50.00),
(4, 3, '2022-03-01', 150.00);

INSERT INTO products (id, name, price, description)
VALUES
(1, 'Product A', 10.00, 'This is product A'),
(2, 'Product B', 20.00, 'This is product B'),
(3, 'Product C', 30.00, 'This is product C');

INSERT INTO order_items (id, order_id, product_id, quantity)
VALUES
(1, 1, 1, 2),
(2, 1, 2, 1),
(3, 2, 3, 3),
(4, 3, 1, 1),
(5, 4, 2, 2);

EXPLAIN SELECT c.name, o.order_date, p.name, oi.quantity
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE c.country = 'USA' AND o.total > 100.00 AND p.price > 15.00;

EXPLAIN SELECT c.name, SUM(oi.quantity) AS total_quantity
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY c.name
HAVING SUM(oi.quantity) > 5;

EXPLAIN SELECT p.name, AVG(oi.quantity) AS average_quantity
FROM products p
JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.name
ORDER BY AVG(oi.quantity) DESC;

EXPLAIN SELECT c.country, COUNT(o.id) AS number_of_orders
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.country
HAVING COUNT(o.id) > 2;