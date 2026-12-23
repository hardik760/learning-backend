-- calculates one result from many rows 
--COUNT() ->number of rows
-- SUM() -> total value
-- AVG() ->  average value
-- MIN() -> smallest value
-- MAX() -> largest/max value

-- adming dashboard , reporst , analytics , admin panels



-- to count all the rows from the table 
SELECT
 COUNT(*)  AS total_pots
 FROM posts;


 -- to count all the rows where the status is filtered 


 SELECT
 COUNT(*)  AS total_posts,
 COUNT(*) FILTER (WHERE status = 'published') AS published_posts
 FROM posts;


-- sum of all views 



 SELECT
 COUNT(*)  AS total_posts,
 COUNT(*) FILTER (WHERE status = 'published') AS published_posts
 SUM(views) AS total_views
 AVG(views) AS average_views
 MIN(views) AS min_views
 MAX(views) As max_views
 FROM posts;



