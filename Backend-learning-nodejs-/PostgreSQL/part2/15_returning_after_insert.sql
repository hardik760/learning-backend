-- returning usuallly returns back the rows immediately after insert ,UPDATE & DELETE


INSERT INTO products (name,category,price,stock,sku,description)
VALUES( 'webcam camera','electronics,456.67,56,'ELEC',webcam camera descriptiom')
RETURNING id,name,category,price,stock,created_at

-- similarly you can use this in update and delete


