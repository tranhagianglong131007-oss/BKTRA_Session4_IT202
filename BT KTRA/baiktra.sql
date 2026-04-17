-- TẠO DATABASE
CREATE DATABASE Shop_Manager;
USE Shop_Manager;

-- TẠO BẢNG Categories
CREATE TABLE Categories(
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- TẠO BẢNG Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT CHECK (stock >= 0),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- THÊM DỮ LIỆU VÀO BẢNG Categories
INSERT INTO Categories (category_name)
VALUES 
('Điện tử'),
('Thời trang');

-- THÊM DỮ LIỆU VÀO BẢNG Products
INSERT INTO Products ( product_name, price, stock, category_id)
VALUES
('iPhone 15', 25000000 , 10, 1),
('Samsung S23', 20000000 , 5, 1),
('Áo sơ mi nam', 500000 , 50, 2),
('Giày thể thao', 25000000 , 10, 2);

-- CẬP NHẬT GIÁ sản phẩm iPhone 15
UPDATE Products
SET price = 26000000
WHERE product_id = '1';

-- CẬP NHẬT SỐ LƯỢNG TỒN KHO CHO DANH MỤC "ĐIỆN TỬ"
UPDATE Products
SET stock = stock + 10
WHERE category_id = '1';

-- XÓA SẢN PHẨM CÓ product_id = 4.
DELETE FROM Products
WHERE product_id = '4';


DELETE FROM Products
WHERE price < 1000000;

-- Lấy ra tất cả sản phẩm có trong bảng Products.
SELECT * FROM Products;

SELECT * FROM Products
WHERE stock > 15
