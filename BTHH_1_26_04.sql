CREATE DATABASE book_worm;
USE book_worm;


CREATE TABLE author(
id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(200) NOT NULL,
birth_year INT NOT NULL,
nationality VARCHAR(100)
);

CREATE TABLE books (
	id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(12,2) NOT NULL DEFAULT 0,
    publish_year INT,

	CONSTRAINT chk_price CHECK (price >= 0),
    
    CONSTRAINT books_author FOREIGN KEY (author_id) REFERENCES author(id)
);


CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO author (full_name, birth_year, nationality) VALUES
('Nguyen Nhat Anh', 1955, 'Viet Nam'),
('Agatha Christie', 1890, 'England'),
('Dale Carnegie', 1888, 'USA');


INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mat biec', 'Van hoc', 1, 85000, 1990),
('Cho toi xin mot ve di tuoi tho', 'Van hoc', 1, 90000, 2008),

('An mang tren chuyen tau', 'Trinh tham', 2, 120000, 1934),
('Vu an Styles', 'Trinh tham', 2, 110000, 1920),

('Dac nhan tam', 'Ky nang', 3, 100000, 1936),
('Quang ganh lo di va vui song', 'Ky nang', 3, 105000, 1948),

('Sach ky nang 1', 'Ky nang', 3, 99000, 1950),
('Sach ky nang 2', 'Ky nang', 3, 98000, 1955);




INSERT INTO customers (full_name, email, phone) VALUES
('Tran Van A', 'a@gmail.com', '0987654321'),
('Nguyen Thi B', 'b@gmail.com', '0912345678'),
('Le Van C', 'c@gmail.com', '0977777777'),
('Pham Thi D', 'd@gmail.com', '0966666666'),
('Hoang Van E', 'e@gmail.com', '0955555555');



INSERT INTO customers (full_name, email, phone)
VALUES ('Test User', 'test@gmail.com', '0999999999');