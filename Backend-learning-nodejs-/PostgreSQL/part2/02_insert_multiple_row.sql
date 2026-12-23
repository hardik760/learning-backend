INSERT INTO products (
    name,
    category,
    price,
    stock,
    sku,
    description
)
VALUES 
('laptop stand 5','Electronics',100, 45,'WM-002','Ergonomic wireless mouse with USB receiver'),
('laptop stand 6','Electronics',100, 45,'WM-003','Ergonomic wireless mouse with USB receiver'),
('laptop stand 7','Electronics',100, 45,'WM-004','Ergonomic wireless mouse with USB receiver');


 -- WHERE is used to 

 
SELECT name,category,price,stock,sku 
FROM products
WHERE sku IN ('WM-002','WM-003');