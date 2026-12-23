-- null - missing/unknown value 
-- used should not check null using = null
-- IS NULL
-- IS NOT NULL

SELECT name,description
FROM products
WHERE description IS NULL