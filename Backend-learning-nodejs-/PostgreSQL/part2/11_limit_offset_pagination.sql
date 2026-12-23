-- limit -> how many rows you want to return 

-- offset -> how many rows we want to skip


SELECT name,price
FROM products
ORDER BY name ASC
LIMIT 5;

-- offset 0 means we are skipping nothing

--pagination 

--first page
SELECT name,price
FROM products
ORDER BY name ASC
LIMIT 5 OFFSET 0;


--second page 
SELECT name,price
FROM products
ORDER BY name ASC
LIMIT 5 OFFSET 5;


-- (page - 1) * limit 
-- (2-1) * 5 -> 5
-- (3-1) * 5 -> 10






