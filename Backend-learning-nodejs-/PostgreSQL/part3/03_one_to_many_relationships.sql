-- one parent rows can have many child rows
-- one user can write many posts 
-- but one post will always belong to one user



-- show all posts with their authors


SELECT 
    users.name AS author_name,
    posts.title AS post_title,
    posts.status
FROM users
INNER JOIN posts
    ON users.id = posts.user_id
ORDER BY users.name, posts.title;






