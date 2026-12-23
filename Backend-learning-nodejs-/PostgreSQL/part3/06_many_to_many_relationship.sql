-- one post can have mutiple tags 
-- one tag can be associcated with mutiple posts


-- showing every posts with its  tags

SELECT
 posts.title AS post_id,
 tags.name AS tag_name
FROM posts
INNER JOIN post_tags
 ON posts.tags.tag_id = tags.id
 ORDER BY posts.title, tags.name

