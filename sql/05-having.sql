-- HAVING (having)
-- Filter groups after they are built. See why WHERE and HAVING are different.

-- === movies ===

-- Step 1: WHERE removes rows with no genre before any grouping happens.
SELECT genre, COUNT(*) AS films
FROM movies
WHERE genre IS NOT NULL
GROUP BY genre
ORDER BY films DESC;

-- Step 2: HAVING drops the small groups. Genres with 100 or fewer films disappear.
SELECT genre, COUNT(*) AS films
FROM movies
WHERE genre IS NOT NULL
GROUP BY genre
HAVING COUNT(*) > 100
ORDER BY films DESC;

-- Step 3: Both together: WHERE chooses which rows count, HAVING chooses which groups survive.
SELECT genre,
       COUNT(*) AS films,
       ROUND(AVG(imdb_rating), 2) AS avg_rating
FROM movies
WHERE genre IS NOT NULL AND imdb_rating IS NOT NULL
GROUP BY genre
HAVING COUNT(*) >= 50
ORDER BY avg_rating DESC;

-- Challenge: List directors with at least 5 rated films. Show director, films (count) and avg_rating (rounded to 2 places) using only rows where director and imdb_rating are not NULL.
-- Solution:
SELECT director, COUNT(*) AS films, ROUND(AVG(imdb_rating), 2) AS avg_rating FROM movies WHERE director IS NOT NULL AND imdb_rating IS NOT NULL GROUP BY director HAVING COUNT(*) >= 5 ORDER BY avg_rating DESC;
