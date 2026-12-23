-- DROP TABLE IF EXISTS basics.products_basic;


CREATE TABLE basics.products_basic (
    id SERIAL PRIMARY KEY,


    name VARCHAR(100) NOT NULL,
    --string of max lenght of 100 char
    description TEXT,

    stock INT DEFAULT 0,
    Total_views BIGINT DEFAULT 0,
    --stoe larger whole number than INTEGER 

    price NUMERIC(10,2),
    -- execat decimal values 
    -- 10 means total digits 
    --2 means digits after the decimal point ,99999999.99
    is_active BOOLEAN DEFAULT true

);

--queries
INSERT INTO basics.products_basic
(name,description,stock,Total_views,price,is_active)
Values(
    'products 1',
    'product desc',
    100,
    1200,
    2455.65,
    true
);

SELECT * FROM basics.products_basic;


SELECT id,name,price,is_active
FROM basics.products_basic
WHERE is_active; 