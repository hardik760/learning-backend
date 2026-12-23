--like -case sensitive pattern match 
-- ilke -case insensitive pattern match
-- % means any no of chars 
-- exactly one char 

-- the % after wirless means anything can come after this
-- SELECT name,price
-- FROM products
-- WHERE name LIKE 'Wireless%';

-- Desk,desk,DESK 
SELECT name,category,price
FROM products
WHERE name ILIKE '%IPHONE 15';



SELECT name,category,price
FROM products
WHERE name ILIKE '%IPHONE 15' OR description ILIKE '%IPHONE 15';





