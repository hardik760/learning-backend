

-- select * -returns every cols
 -- select specific cols is going to return the cols that i want 

--  SELECT name,category,price ,stock 
--  FROM products;

  -- AS creates an alias for the output of that column name 
  --makes the col name easier to read


  -- it changes the name of col name 
  

  SELECT
   name AS product_name,
  price AS sellling_price,
  stock AS available_quantity
  FROM products;


  


