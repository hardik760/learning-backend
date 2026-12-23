-- DROP TABLE IF EXISTS basics.students;


CREATE TABLE basics.students (
    id SERIAL PRIMARY KEY,
-- this id is unique and serial creates a auto incrementing integer 1-> 2,3 and so on
-- primary key simply means this col uniquely indentifies each

name TEXT NOT NULL,
-- Not null means this col is required
-- postgress is going to reject if this name value is not present 
email TEXT NOT NULL UNIQUE,
-- unique means - no 2 students is going to have same email ADD
age INTEGER CHECK (age >= 18),
created_at TIMESTAMP DEFAULT NOW()

--timestamp -> stores date and time format
-- deafault means if u dont give any value it will take by deafult

);


INSERT INTO basics.students(name,email,age)
VALUES
  ('Hardik','hnoob2992@gmail.com',20),
   ('PIYUSH','bro2992@gmail.com',20)


   SELECT * FROM basics.students;