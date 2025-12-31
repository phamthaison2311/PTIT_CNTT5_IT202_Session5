DROP DATABASE IF EXISTS b1_b6_ss5;
CREATE DATABASE b1_b6_ss5;
USE b1_b6_ss5;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT,
	status ENUM('ACTIVE', 'INACTIVE')
);

INSERT INTO products (product_name, category, price, stock, status) VALUES
('Laptop Dell',        'Electronics', 2500000, 10, 'ACTIVE'),
('Laptop HP',          'Electronics', 2800000, 8,  'ACTIVE'),
('Laptop Asus',        'Electronics', 3000000, 5,  'ACTIVE'),
('Monitor LG',         'Electronics', 1800000, 20, 'ACTIVE'),
('Monitor Samsung',   'Electronics', 2200000, 15, 'ACTIVE'),
('Tablet Samsung',    'Electronics', 2900000, 12, 'ACTIVE'),
('Tablet Lenovo',     'Electronics', 2000000, 9,  'ACTIVE'),
('Webcam HD',         'Electronics', 1300000, 25, 'ACTIVE'),
('Printer Canon',     'Electronics', 2400000, 0,  'INACTIVE'),
('Printer HP',        'Electronics', 2600000, 0,  'INACTIVE'),
('Mouse Logitech',     'Accessories', 1500000, 100, 'ACTIVE'),
('Mouse Wireless',     'Accessories', 1200000, 80,  'ACTIVE'),
('Keyboard Mechanical','Accessories', 1700000, 60,  'ACTIVE'),
('Keyboard Gaming',   'Accessories', 1900000, 40,  'ACTIVE'),
('Headphone Sony',    'Accessories', 1600000, 30,  'ACTIVE'),
('Headphone JBL',     'Accessories', 1400000, 0,   'INACTIVE'),
('Speaker Bluetooth', 'Accessories', 1800000, 35,  'ACTIVE'),
('Speaker Mini',      'Accessories', 1100000, 50,  'ACTIVE'),
('USB Cable Type-C',  'Accessories', 1000000, 200, 'ACTIVE'),
('USB Hub',           'Accessories', 1300000, 90,  'ACTIVE'),
('SSD 256GB',          'Storage',     2100000, 45, 'ACTIVE'),
('SSD 512GB',          'Storage',     2900000, 30, 'ACTIVE'),
('HDD 1TB',            'Storage',     1900000, 25, 'ACTIVE'),
('RAM 8GB',            'Hardware',    1500000, 70, 'ACTIVE'),
('RAM 16GB',           'Hardware',    2800000, 40, 'ACTIVE'),
('Router Wifi',        'Networking',  1700000, 22, 'ACTIVE'),
('Switch Network',     'Networking',  2300000, 18, 'ACTIVE'),
('Camera IP',          'Security',    2600000, 14, 'ACTIVE'),
('Microphone USB',     'Accessories', 1200000, 55, 'ACTIVE'),
('Webcam Pro',         'Electronics', 2000000, 16, 'ACTIVE');
-- bài 1
-- lấy toàn bộ sản phẩm đang có trong hệ thống
select * from products;
-- lấy danh sách sản phẩm đang bán
select * from products
where status = 'active';
-- Lấy các sản phẩm có giá lớn hơn 1.000.000
select * from products
where price > 1000000;
-- Hiển thị danh sách sản phẩm đang bán, sắp xếp theo giá tăng dần
select * from products
where status = 'active'
order by price asc;



-- bài 2
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255),
    city VARCHAR(255),
    status ENUM('active', 'inactive')
);
INSERT INTO customers (full_name, email, city, status)
VALUES
('Trần Thị Bình', 'binh.tran@gmail.com', 'TP.HCM', 'active'),
('Lê Minh Châu', 'chau.le@gmail.com', 'Đà Nẵng', 'inactive'),
('Phạm Quốc Huy', 'huy.pham@gmail.com', 'Cần Thơ', 'active'),
('Nguyễn Thị Lan', 'lan.nguyen@gmail.com', 'Hà Nội', 'active');
-- lấy danh sách tất cả khách hàng
select * from customers;
-- lấy khách hàng ở TP.HCM
select * from customers
where city = 'TP.HCM';
-- lấy khách hàng đang hoạt động và ở Hà Nội
select * from customers
where city = 'Hà Nội'
and status = 'active';
-- Sắp xếp danh sách khách hàng theo tên (A → Z)
select * from customers
order by full_name asc;


-- bài 3
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    total_amount DECIMAL(10,2),
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled')
);
INSERT INTO orders (customer_id, total_amount, order_date, status)
VALUES
(4, 4500000.00, '2025-01-09', 'completed'),
(2, 9900000.00, '2025-01-10', 'completed'),
(5, 3200000.00, '2025-01-11', 'pending'),
(3, 15000000.00,'2025-01-12', 'completed'),
(1, 2100000.00, '2025-01-13', 'cancelled'),
(6, 6700000.00, '2025-01-14', 'completed');
-- Lấy danh sách đơn hàng đã hoàn thành
select * from orders
where status = 'completed';
-- Lấy các đơn hàng có tổng tiền > 5.000.000
select * from orders
where total_amount > 5000000;
-- Hiển thị 5 đơn hàng mới nhất
SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 5;
-- Hiển thị các đơn hàng đã hoàn thành, sắp xếp theo tổng tiền giảm dần
SELECT *
FROM orders
WHERE status = 'completed'
ORDER BY total_amount DESC;


-- bài 4
ALTER TABLE products
ADD sold_quantity INT DEFAULT 0 CHECK (sold_quantity >= 0);
-- Lấy 10 sản phẩm bán chạy nhất
SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 10;
-- Lấy 5 sản phẩm bán chạy tiếp theo (bỏ qua 10 sản phẩm đầu)
SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;
-- Hiển thị danh sách sản phẩm giá < 2.000.000, sắp xếp theo số lượng bán giảm dần
SELECT *
FROM products
WHERE price < 2000000
ORDER BY sold_quantity DESC;

-- bài 5
-- Trang 1: hiển thị 5 đơn hàng mới nhất
SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC, order_id DESC
LIMIT 5 OFFSET 0;
-- Trang 2: hiển thị 5 đơn hàng tiếp theo
SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC, order_id DESC
LIMIT 5 OFFSET 5;
-- Trang 3: hiển thị 5 đơn hàng tiếp theo
SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC, order_id DESC
LIMIT 5 OFFSET 10;

-- bài 6
-- Tìm các sản phẩm:
-- Đang bán (status = 'active')
-- Giá từ 1.000.000 đến 3.000.000
-- Sắp xếp theo giá tăng dần
-- trang 1
SELECT *
FROM products
WHERE status = 'active'
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 0;
-- trang 2
SELECT *
FROM products
WHERE status = 'active'
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 10;




