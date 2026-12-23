-- sorting of products 



SELECT name,price
FROM products 
ORDER BY price ASC;
--ascending 

SELECT name,price
FROM products 
ORDER BY price DESC;
-- decending 


SELECT name,category,price 
FROM products
ORDER BY category ASC,price DESC;


