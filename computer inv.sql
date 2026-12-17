
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) NOT NULL,
    stock_qty INT NOT NULL
);

INSERT INTO products (product_id, product_name, category, price, stock_qty) VALUES
    (101, 'Mechanical Gaming Keyboard', 'Peripherals', 45.00, 25),
    (102, 'NVMe SSD 1TB', 'Storage', 78.50, 40),
    (103, 'Gaming Laptop 16GB', 'Laptops', 950.00, 8),
    (104, 'Wireless Gaming Mouse', 'Peripherals', 32.00, 30),
    (105, 'DDR5 RAM 32GB Kit', 'Memory', 115.00, 18),
    (106, 'USB-C Hub Adapter', 'Accessories', 24.50, 50);


SELECT *
FROM products
WHERE category = 'Peripherals' AND stock_qty > 20;


SELECT *
FROM products
WHERE product_name LIKE '%Gaming%';


SELECT
    MIN(price) AS lowest_price,
    MAX(price) AS highest_price
FROM products;

UPDATE products
SET price = 42.00, stock_qty = 28
WHERE product_id = 101;


SELECT * FROM products WHERE product_id = 106;

DELETE FROM products
WHERE product_id = 106;
