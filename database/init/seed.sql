
INSERT INTO customers
(customer_id, customer_name, email, city)
VALUES
(1, 'Arun Kumar', 'arun@example.com', 'Chennai'),
(2, 'Priya Sharma', 'priya@example.com', 'Hyderabad'),
(3, 'Rahul Raj', 'rahul@example.com', 'Bangalore');

INSERT INTO products
(product_id, product_name, category, price)
VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Headphones', 'Electronics', 2500),
(103, 'Office Chair', 'Furniture', 7500);

INSERT INTO orders
(order_id, customer_id, order_date, order_status, total_amount)
VALUES
(1001, 1, '2026-12-20 10:00:00', 'DELIVERED', 57500),
(1002, 2, '2026-12-21 11:30:00', 'SHIPPED', 2500),
(1003, 3, '2026-12-22 14:00:00', 'PLACED', 7500);

INSERT INTO order_items
(item_id, order_id, product_id, quantity, unit_price)
VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 102, 1, 2500),
(3, 1002, 102, 1, 2500),
(4, 1003, 103, 1, 7500);
