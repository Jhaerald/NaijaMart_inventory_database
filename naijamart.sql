-- NaijaMart Inventory Management Database
-- Database: naijamart_db

-- STEP 1: Create Database
CREATE DATABASE IF NOT EXISTS naijamart_db;
USE naijamart_db;

-- STEP 1: Create Table
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- STEP 2: Insert 10 Products
INSERT INTO products (name, description, category, price, quantity) VALUES
('50kg Bag of Rice', 'Premium long grain parboiled rice', 'Rice', 85000.00, 25),
('Indomie Chicken Noodles 70g x 40', 'Carton of Indomie chicken flavour noodles', 'Noodles', 12500.00, 40),
('Golden Penny Spaghetti 500g', 'Durum wheat spaghetti', 'Pasta', 1800.00, 60),
('Kings Vegetable Oil 5 Litres', 'Pure vegetable cooking oil', 'Cooking Oil', 18500.00, 15),
('Peak Milk Tin 400g', 'Full cream powdered milk', 'Beverages', 6500.00, 30),
('Milo Cereal 500g', 'Chocolate malt drink', 'Beverages', 7200.00, 22),
('Chivita Active Orange Juice 1 Litre', '100% orange juice, no added sugar', 'Beverages', 4500.00, 18),
('Dettol Antiseptic Liquid 500ml', 'Antibacterial disinfectant liquid', 'Household', 5200.00, 35),
('Oraimo FreePods 3 Earphones', 'Wireless Bluetooth earphones', 'Electronics', 15800.00, 8),
('Chin Chin Snack 500g', 'Crunchy fried chin chin snack', 'Snacks', 2500.00, 50);

-- STEP 3.1: Retrieve all products
SELECT * FROM products;

-- STEP 3.2: Retrieve only name, price and quantity
SELECT name, price, quantity FROM products;

-- STEP 3.3: Retrieve products in Beverages category
SELECT * FROM products WHERE category = 'Beverages';

-- STEP 3.4: Retrieve products with price above 5000
SELECT * FROM products WHERE price > 5000;

-- STEP 3.5: Retrieve products with quantity below 10
SELECT * FROM products WHERE quantity < 10;

-- STEP 4.1: Display products alphabetically by name
SELECT * FROM products ORDER BY name ASC;

-- STEP 4.2: Display products from most expensive to cheapest
SELECT * FROM products ORDER BY price DESC;

-- STEP 4.3: Retrieve the 5 cheapest products
SELECT * FROM products ORDER BY price ASC LIMIT 5;

-- STEP 4.4: Retrieve the 3 products with highest stock
SELECT * FROM products ORDER BY quantity DESC LIMIT 3;

-- STEP 5.1: Update the price of a particular product
UPDATE products SET price = 90000.00 WHERE name = '50kg Bag of Rice';

-- STEP 5.2: Update the quantity of a product
UPDATE products SET quantity = 20 WHERE name = 'Oraimo FreePods 3 Earphones';

-- STEP 5.3: Change the category of a particular product
UPDATE products SET category = 'Groceries' WHERE name = 'Golden Penny Spaghetti 500g';

-- Verify the updates worked
SELECT * FROM products WHERE name IN ('50kg Bag of Rice', 'Oraimo FreePods 3 Earphones', 'Golden Penny Spaghetti 500g');

-- STEP 5.1: Update the price of a particular product
UPDATE products SET price = 90000.00 WHERE name = '50kg Bag of Rice';

-- STEP 5.2: Update the quantity of a product
UPDATE products SET quantity = 20 WHERE name = 'Oraimo FreePods 3 Earphones';

-- STEP 5.3: Change the category of a particular product
UPDATE products SET category = 'Groceries' WHERE name = 'Golden Penny Spaghetti 500g';

-- Verify the updates worked
SELECT * FROM products WHERE name IN ('50kg Bag of Rice', 'Oraimo FreePods 3 Earphones', 'Golden Penny Spaghetti 500g');

-- STEP 6.1: Delete a particular product using its ID
DELETE FROM products WHERE id = 10;

-- STEP 6.2: Retrieve all products to verify deletion
SELECT * FROM products;