-- mutiple sql statements run as one safe unit 

-- placing an order
-- reduce stock of that product
-- creating payment record
-- transferring money 
-- creating user records with related profile data 


BEGIN -- its starts the transaction 


UPDATE posts
SET status = 'published'
WHERE title = 'Indexes For beginners'
 AND status ='draft';


 UPDATE posts 
 SET views= views + 50
WHERE title = 'Indexes For beginners';



COMMIT -- it saves the operations done in transactions 


