CREATE DATABASE shop;
\c shop

CREATE TABLE orders ( order_id INT PRIMARY KEY, customer VARCHAR(50) );

CREATE TABLE order_items ( id SERIAL PRIMARY KEY, order_id INT REFERENCES orders(order_id), product VARCHAR(50), price NUMERIC(10,2), quantity INT );

INSERT INTO orders (order_id, customer) SELECT g, 'Customer_' || g FROM generate_series(1, 100) g;

INSERT INTO order_items (order_id, product, price, quantity) SELECT o.order_id, 'Product_' || i, (10 + (o.order_id % 90))::numeric, 1 + (i % 3) FROM orders o CROSS JOIN generate_series(1::int, 2::int) AS i;