-- index helsp postgress find rows faster 

-- SELECT -> speed it up this particular process


SELECT 
 title,
 status,
 views
 FROM posts 
 WHERE status ='published';


CREATE INDEX IF NOT EXISTS idx_posts_status
ON posts(status);


-- here idx is index , posts is table name and status is column name 


SELECT 
 title,
 status,
 views
 FROM posts 
 WHERE status ='published'
 ORDER BY views DESC;

 -- compostite index

CREATE INDEX IF NOT EXISTS idx_posts_status_views
ON posts(status,views DESC);


--  foreign key

-- /users/:id/posts

SELECT
 title,
 status,
 views
FROM posts
WHERE user_id = (
    SELECT id
    FROM users
    WHERE name = 'rahul'
)

CREATE INDEX IF NOT EXISTS idx_posts_user_id
ON posts(user_id);

