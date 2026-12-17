INSERT INTO customers
(customer_id, customer_name, email, city, join_date)
VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'Chennai', '2025-01-10'),
(2, 'Priya', 'priya@gmail.com', 'Coimbatore', '2025-01-15'),
(3, 'Karthik', 'karthik@gmail.com', 'Madurai', '2025-02-01'),
(4, 'Divya', 'divya@gmail.com', 'Chennai', '2025-02-12'),
(5, 'Rahul', 'rahul@gmail.com', 'Salem', '2025-03-05'),
(6, 'Meena', 'meena@gmail.com', 'Trichy', '2025-03-18'),
(7, 'Vijay', 'vijay@gmail.com', 'Erode', '2025-04-02'),
(8, 'Sneha', 'sneha@gmail.com', 'Chennai', '2025-04-20'),
(9, 'Ajay', 'ajay@gmail.com', 'Tirunelveli', '2025-05-10'),
(10, 'Kavya', 'kavya@gmail.com', 'Coimbatore', '2025-05-25');

INSERT INTO products
(product_id, product_name, category, price, stock_quantity)
VALUES
(1, 'Laptop', 'Electronics', 55000, 10),
(2, 'Smartphone', 'Electronics', 25000, 15),
(3, 'Headphones', 'Electronics', 1500, 30),
(4, 'T-Shirt', 'Fashion', 799, 50),
(5, 'Jeans', 'Fashion', 1499, 25),
(6, 'Backpack', 'Accessories', 999, 20),
(7, 'Wrist Watch', 'Accessories', 2200, 12),
(8, 'Coffee Maker', 'Home', 3500, 8),
(9, 'Novel', 'Books', 450, 40),
(10, 'Table Lamp', 'Home', 1200, 18);


INSERT INTO orders
(order_id, customer_id, order_date, order_status)
VALUES
(1, 1, '2025-06-01', 'Delivered'),
(2, 2, '2025-06-02', 'Delivered'),
(3, 3, '2025-06-03', 'Pending'),
(4, 4, '2025-06-04', 'Delivered'),
(5, 5, '2025-06-05', 'Cancelled'),
(6, 6, '2025-06-06', 'Delivered'),
(7, 7, '2025-06-07', 'Pending'),
(8, 8, '2025-06-08', 'Delivered'),
(9, 9, '2025-06-09', 'Delivered'),
(10, 10, '2025-06-10', 'Pending'),
(11, 1, '2025-06-11', 'Delivered'),
(12, 3, '2025-06-12', 'Delivered'),
(13, 5, '2025-06-13', 'Pending'),
(14, 7, '2025-06-14', 'Delivered'),
(15, 9, '2025-06-15', 'Delivered');



INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 1, 55000),
(2, 1, 3, 2, 1500),
(3, 2, 2, 1, 25000),
(4, 2, 4, 2, 799),
(5, 3, 5, 1, 1499),
(6, 4, 6, 1, 999),
(7, 4, 9, 2, 450),
(8, 5, 7, 1, 2200),
(9, 6, 8, 1, 3500),
(10, 7, 10, 2, 1200),
(11, 8, 3, 1, 1500),
(12, 8, 5, 1, 1499),
(13, 9, 1, 1, 55000),
(14, 10, 2, 1, 25000),
(15, 11, 4, 3, 799),
(16, 12, 6, 2, 999),
(17, 13, 9, 3, 450),
(18, 14, 7, 1, 2200),
(19, 15, 10, 1, 1200),
(20, 15, 8, 1, 3500);