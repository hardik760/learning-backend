-- What does GROUP BY do?

-- It combines rows belonging to the same user into groups.
-- group by creates groups of rows 
-- WHERE -> filters normal rows before grouping 
-- HAVING filters groups after grouping 



-- find authors who have writtern atleast 2 posts 


--  we must use group by in columns where duplicate values occur 


SELECT
    u.name AS author_name,
    COUNT(p.id) AS total_posts,
    SUM(p.views) AS total_views
FROM users AS u
INNER JOIN posts AS p
    ON u.id = p.user_id
GROUP BY u.id, u.name
HAVING COUNT(p.id) >= 2
ORDER BY total_posts DESC;