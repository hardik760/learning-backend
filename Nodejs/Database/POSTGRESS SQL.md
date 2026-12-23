
SELECT current_database();
SELECT version();
SELECT current_user;

 psql -U hardik -d postgres -f part1/01_first_database.sql

TO check all databases -> \l
to see all the tables -> \dt


folder inside a ![[Screenshot 2026-10-01 at 1.07.19 AM.png]]![[Screenshot 2026-10-01 at 1.08.26 AM.png]]



 ###### Group By

Use `GROUP BY` whenever you want to **split your rows into buckets** and calculate a summary (`COUNT`, `SUM`, `AVG`, `MAX`, `MIN`) **for each bucket**.

we must use group by in columns where duplicate values occur 
![[Screenshot 2026-12-23 at 5.03.27 PM.png|463]]![[Screenshot 2026-12-23 at 5.12.08 PM.png|437]]   
here the mode  column is used for GROUP BY 