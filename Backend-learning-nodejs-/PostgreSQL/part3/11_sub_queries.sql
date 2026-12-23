-- one query inside another query
 -- runs the inner query first 
 -- outer query 

 -- which posts are performing better than average


SELECT
 title,
 status,
 views
 FROm posts
 WHERE views > (
    SELECT AVG(views)
    FROM posts
 )
 ORDER BY views DESC;