-- IN -> value must match one item from the list 
-- NOT IN -> value must not match any time from the list 
-- BETWEEN -> value must be inside a range 



SELECT name, category, price 
from products 
where category in ('Electronics','Footwear');



SELECT name, category, price 
from products 
where category NOT IN ('Electronics','Footwear');



SELECT name, category, price 
from products 
where price BETWEEN 100 and 2000;
-- it also includes 100 and 2000

