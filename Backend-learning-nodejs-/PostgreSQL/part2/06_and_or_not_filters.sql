-- SELECT name,price,sku,category
-- FROM products
-- WHERE category = 'Electronics' AND price > 10;

-- SELECT name,price,sku,category
-- FROM products
-- WHERE  NOT category = 'Electronics';



SELECT name,price,sku,category
FROM products
WHERE  (category = 'Electronics' OR category = 'furniture')
 AND stock > 0;




 