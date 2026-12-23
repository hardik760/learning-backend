CREATE EXTENSION IF NOT EXISTS pgcrypto;

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name TEXT NOT NULL,

    category TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),

    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    is_acitve BOOLEAN NOT NULL DEFAULT true,
    sku TEXT UNIQUE,
    description TEXT,
    created_at TIMESTAMP  NOT NULL DEFAULT NOW()

);

INSERT INTO products
    (name, category, price, stock, sku, description)
VALUES
    ('iPhone 15', 'Electronics', 69999.00, 25, 'IPH15-128-BLK',
     'Apple iPhone 15 with 128GB storage'),

    ('Samsung Galaxy S24', 'Electronics', 74999.00, 18, 'SAM-S24-256',
     'Samsung Galaxy S24 with 256GB storage'),

    ('Sony WH-1000XM5', 'Audio', 29999.00, 12, 'SONY-XM5-BLK',
     'Wireless noise cancelling headphones'),

    ('Logitech MX Master 3S', 'Accessories', 8999.00, 30, 'LOG-MX3S',
     'Wireless ergonomic mouse'),

    ('Mechanical Keyboard', 'Accessories', 5499.00, 20, 'KEY-MECH-001',
     'RGB mechanical keyboard'),

    ('Nike Air Max 270', 'Footwear', 12999.00, 15, 'NIKE-AM270-BLK',
     'Comfortable running shoes'),

    ('Adidas Ultraboost', 'Footwear', 14999.00, 10, 'ADI-UB-001',
     'Performance running shoes'),

    ('Levi''s 511 Jeans', 'Clothing', 3999.00, 40, 'LEVIS-511-BLU',
     'Slim fit blue denim jeans'),

    ('The Alchemist', 'Books', 499.00, 50, 'BOOK-ALCH-001',
     'A novel by Paulo Coelho'),

    ('Clean Code', 'Books', 899.00, 35, 'BOOK-CC-001',
     'A book about writing clean and maintainable software'),

    ('Dell 27 inch Monitor', 'Electronics', 22999.00, 8, 'DELL-MON-27',
     '27 inch QHD monitor'),

    ('Backpack', 'Accessories', 2499.00, 25, 'BAG-001',
     'Water resistant laptop backpack');

SELECT * FROM products;

