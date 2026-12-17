CREATE TABLE IF NOT EXISTS Products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    price REAL NOT NULL
);

INSERT OR REPLACE INTO Products (product_id, product_name, price) VALUES
(1, 'Notebook', 2.50),
(2, 'Backpack', 24.99),
(3, 'Pencil', 0.75),
(4, 'Calculator', 18.00);

-- Find the cheapest product (returns all products tied for the lowest price).
SELECT * FROM Products
WHERE price = (SELECT MIN(price) FROM Products);

-- Find the costliest product (returns all products tied for the highest price).
SELECT * FROM Products
WHERE price = (SELECT MAX(price) FROM Products);
