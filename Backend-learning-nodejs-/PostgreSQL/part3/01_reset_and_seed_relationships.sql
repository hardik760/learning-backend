CREATE EXTENSION IF NOT EXISTS pgcrypto;

DROP TABLE IF EXISTS post_tags;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS users;



CREATE TABLE users(
    id UUID PRIMARY KEY  DEFAULT
)

CREATE TABLE posts (
     id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
     user_id UUID NOT NULL REFRENCES users(id),
     title TEXT NOT NULL,

     status TEXT NOT NULL DEAFULT 'draft'
     CHECK ( status IN('draft','published')),
     views INTEGER NOT NULL, DEAFULT 0 CHECK (views >=0 )


);


CREATE TABLE comments(
     id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
     post_id UUID NOT NULL REFRENCES posts(id),
     body TEXT NOT NULL
);


CREATE TABLE tags(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL UNIQUE
);

--  one post cans have multiple tags , one tag can be set into multiple posts 
-- many to many relationship 


CREATE TABLE post_tags(
    post_id UUID NOT NULL REFERENCES posts(id),
    tag_id UUID NOT NULL REFERENCES tage(id),
    PRIMARY KEY (post_id,tag_id) --it creates composite primary key 
)

-- Insert users
INSERT INTO users (name) VALUES
    ('Ananya'),
    ('Rahul');

-- Insert posts for Ananya
INSERT INTO posts (user_id, title, status, views)
SELECT id, 'PostgreSQL Joins Explained', 'published', 100
FROM users
WHERE name = 'Ananya';

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'Indexes for Beginners', 'draft', 40
FROM users
WHERE name = 'Ananya';

-- Insert posts for Rahul
INSERT INTO posts (user_id, title, status, views)
SELECT id, 'Backend APIs with PostgreSQL', 'published', 180
FROM users
WHERE name = 'Rahul';

-- Insert comments
INSERT INTO comments (post_id, body)
SELECT id, 'Very clear explanation.'
FROM posts
WHERE title = 'PostgreSQL Joins Explained';

INSERT INTO comments (post_id, body)
SELECT id, 'Please add more examples.'
FROM posts
WHERE title = 'Backend APIs with PostgreSQL';

-- Insert tags
INSERT INTO tags (name) VALUES
    ('sql'),
    ('backend');

-- Associate tags with posts
INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id
FROM posts p, tags t
WHERE p.title = 'PostgreSQL Joins Explained'
  AND t.name = 'sql';

INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id
FROM posts p, tags t
WHERE p.title = 'Indexes for Beginners'
  AND t.name = 'sql';

INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id
FROM posts p, tags t
WHERE p.title = 'Backend APIs with PostgreSQL'
  AND t.name = 'backend';

-- Success message
SELECT 'Part 3 reduced database reset and sample data inserted successfully.' AS message;