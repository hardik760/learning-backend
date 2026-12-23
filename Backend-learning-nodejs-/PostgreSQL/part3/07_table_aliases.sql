-- alaises is going to make your queries shorter and easier to read

SELECT
 p.title AS posts_title,
 p.status,
 p.views,
 u.name AS authon_name,
 c.body AS comment_body
 FROM posts AS p
 INNER JOINusers As u 
  On p.user_id u.id
LEFT JOIN comments AS c
 ON p.id = c.post_id
 ORDER BY p.views DESC;