CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE categories (
    category_id int primary key auto_increment,
    category_name varchar(100) unique not null
);

CREATE TABLE products (
    product_id int primary key auto_increment,
    product_name varchar(100) not null,
    price decimal(10,2) not null,
    stock INT DEFAULT 0,
    category_id int,
	CONSTRAINT FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT INTO categories (category_name)
VALUES ('Điện Thoại'), ('Laptop'), ('Phụ kiện');

INSERT INTO products (product_name, price, stock, category_id)
VALUES 
('iPhone 15', 25000000, 10, 1),
('MacBook Air M2', 32000000, 5, 2),
('Tai nghe Bluetooth', 800000, 20, 3);

UPDATE  products
SET price = 26000000
WHERE product_name ='iPhone 15';

UPDATE products
SET stock = stock + 10
WHERE category_id = 1;

DELETE FROM  products WHERE product_id = 4;
DELETE FROM  products WHERE price < 1000000;


SELECT * FROM products;
SELECT * FROM products
WHERE stock > 15;
SELECT * FROM products
WHERE price between 1000000 and 25000000;
SELECT * FROM products
WHERE product_name <> 'iPhone 15' and  stock > 0;
SELECT * FROM products
WHERE category_id <> 1 and price > 500000;




