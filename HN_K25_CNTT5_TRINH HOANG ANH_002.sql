-- TẠO DATABASE

DROP DATABASE IF EXISTS Hackathon ;
CREATE DATABASE Hackathon ;
USE Hackathon;

-- TẠO BẢNG CATEGORY (DANH MỤC)
CREATE TABLE Category(
	category_id VARCHAR(10) PRIMARY KEY NOT NULL,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT 
);

-- TẠO BẲNG PRODUCT (SANR PHẨM)
CREATE TABLE Product(
	product_id VARCHAR(10) PRIMARY KEY NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    status VARCHAR(50),
    category_id VARCHAR(10),
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);
 
 -- TẠO BẢNG ORDERS (ĐƠN HÀNG) 
CREATE TABLE Orders (
	order_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    order_date DATETIME NOT NULL,
    total_amount DECIMAL(15,2) NOT NULL,
    customer_name VARCHAR(100) 
);

-- TẠO BẢNG ORDER_DETAIL (CHI TIẾT ĐƠN HÀNG)
CREATE TABLE Order_detail(
	detail_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    order_id INT NOT NULL, 
    product_id VARCHAR(10) NOT NULL,
    quantity INT NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Product(product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- THÊM DỮ LIỆU 
INSERT INTO Category( category_id, category_name, description)
VALUES 
	('C01', 'Coffee', 'All types of coffee beans and brews'),
    ('C02', 'Tea & Fruit', 'Fresh fruit juices and tea'),
    ('C03', 'Bakery', 'Cakes and pastries');
    
INSERT INTO Product(product_id, product_name, price, status, category_id)
VALUES
	('P001', 'Espresso', 35000.00, 'Available', 'C01'),
    ('P002', 'Matcha Latte', 45000.00, 'Available', 'C02'),
	('P003', 'Tiramisu', 55000.00, 'Available', 'C03'),
	('P004', 'Cold Brew', 50000.00, 'Out of Stock', 'C01'),
	('P005', 'Croissant', 30000.00, 'Available', 'C03');
    
INSERT INTO Orders(order_id, order_date, total_amount, customer_name)
VALUES
	(1, '2025-01-01 08:30:00', 80000.00, 'Mr.An'),
    (2, '2025-01-01 09:15:00', 45000.00, 'Mrs.Hoa'),
    (3, '2025-01-02 14:00:00', 140000.00, 'Mr.Binh'),
    (4, '2025-01-03 10:00:00', 35000.00, 'Anonymous'),
    (5, '2025-01-03 11:20:00', 90000.00, 'Mrs.Lan ');

INSERT INTO Order_detail( detail_id, order_id, product_id, quantity, subtotal)
VALUES
	(1, 1, 'P001', 1, 35000.00),
    (2, 1, 'P004', 1, 50000.00),
    (3, 3, 'P002', 3, 135000.00),
    (4, 3, 'P001', 2, 70000.00),
    (5, 5, 'P003', 2, 110000.00);
    
-- Chuyển trạng thái (status) của sản phẩm 'Cold Brew' sang 'Available'.
UPDATE Product
SET status = 'Available'
WHERE product_id = 'P004';

-- Tăng giá bán (price) thêm 10% cho tất cả các sản phẩm thuộc danh mục 'Bakery' (mã 'C03').
UPDATE Product
SET price = price * 1.1
WHERE category_id = 'C03'; 

-- Xóa các chi tiết đơn hàng (order_details) có số lượng  bằng 0 hoặc tổng chi tiết đơn nhỏ hơn 50000 
DELETE 
FROM order_detail
WHERE quantity = 0 OR subtotal < 50000;


-- === TRUY VẤN CƠ BẢN ===

-- Liệt kê product_id, product_name, price của các sản phẩm có giá từ 40,000 trở lên và đang còn hàng (Available).
SELECT product_id, product_name, price, status 
FROM Product 
WHERE price > 40000 AND status = 'Available';

-- Lấy thông tin order_id, order_date, customer_name của các khách hàng có tên bắt đầu bằng chữ 'M'.
SELECT order_id, order_date, customer_name
FROM Orders
WHERE customer_name LIKE 'M%';

-- Hiển thị danh sách sản phẩm gồm: product_name, price. Sắp xếp theo giá giảm dần.
SELECT product_name, price
FROM Product 
ORDER BY price DESC;

-- Lấy 3 đơn hàng mới nhất (dựa vào order_date).
SELECT *
FROM Orders 
ORDER BY order_date DESC
LIMIT 3;

-- Hiển thị danh sách sản phẩm, bỏ qua 2 sản phẩm đầu tiên và lấy 3 sản phẩm tiếp theo. 
SELECT product_name, price
FROM Product 
LIMIT 3 OFFSET 2;


-- === TRUY VẤN NÂNG CAO === 
    
    
    

