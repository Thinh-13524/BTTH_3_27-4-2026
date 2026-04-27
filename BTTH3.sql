CREATE DATABASE book_worm;
USE book_worm;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    
    CONSTRAINT fk_books_authors
    FOREIGN KEY (author_id) REFERENCES authors(id)
    ON DELETE SET NULL
    ON UPDATE CASCADE
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE DEFAULT(CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Hoa vàng cỏ xanh', 'Văn học', 1, 85000, 2010),
('Mắt biếc', 'Văn học', 1, 90000, 1990),
('Kính vạn hoa', 'Thiếu nhi', 1, 75000, 1995),
('Án mạng tàu Đông', 'Trinh thám', 2, 120000, 1934),
('Vụ án Styles', 'Trinh thám', 2, 110000, 1920),
('Đắc nhân tâm', 'Kỹ năng', 3, 95000, 1936),
('Quẳng gánh lo', 'Kỹ năng', 3, 98000, 1948),
('Nghệ thuật nói', 'Kỹ năng', 3, 105000, 1915);	

INSERT INTO customers (full_name, email, phone) VALUES
('Trần Văn A', 'vana@gmail.com', '0912345678'),
('Nguyễn Thị B', 'thib@gmail.com', '0923456789'),
('Lê Văn C', 'vanc@gmail.com', '0934567890'),
('Phạm Thị D', 'thid@gmail.com', '0945678901'),
('Hoàng Văn E', 'vane@gmail.com', '0956789012');

INSERT INTO customers (full_name, email, phone) 
VALUES ('Nguyễn Văn F', 'vana@gmail.com', '0967890123'); -- lệnh chạy sẽ bị lỗi

-- Vì cột email đã được thiết lập ràng buộc UNIQUE
-- nên hệ thống không cho phép 2 khách hàng có cùng email
-- Điều này đảm bảo tính toàn vẹn dữ liệu
-- tránh trùng lặp thông tin người dùng

SELECT *
FROM books
WHERE category = 'Trinh thám'
  AND price < 100000;
  
SELECT *
FROM customers
WHERE email LIKE '%@gmail.com';
  
SELECT *
FROM books
ORDER BY price DESC
LIMIT 3;

UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;