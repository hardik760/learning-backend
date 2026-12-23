-- left join keeps all rwos from the left table 
-- keep all rows from left table if the right table as the matching data potsgress include that otherwise it returns null


-- posts ->left table
-- comments -> right table 

-- some posts will have 100 comments and some will have 0 


SELECT 
posts.title AS post_title
comments.body AS comment_body
FROM posts 
LEFT JOIN comments
ON posts.id = comments.post_id
ORDER BY posts.title;

-- here left join returns posts which have comments
-- if we have applied Inner join then it would have hide the posts which has no comments 