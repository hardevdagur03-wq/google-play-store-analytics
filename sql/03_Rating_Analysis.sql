/*
===============================================================================
File Name   : 03_Rating_Analysis.sql
Project     : Google Play Store Analytics
Objective   : Evaluate application quality using ratings.
Table       : google_play_store.apps
Author      : Hardev Dagur
===============================================================================
*/


-- Q1. Which apps have ratings above 4.8?

SELECT
    App,
    Category,
    Rating,
    Installs
FROM `google_play_store.apps`
WHERE Rating > 4.8
ORDER BY Rating DESC, Installs DESC;


-- Q2. Which apps have ratings below 2?

SELECT
    App,
    Category,
    Rating,
    Installs
FROM `google_play_store.apps`
WHERE Rating < 2
ORDER BY Rating ASC;


-- Q3. Top 20 highest-rated apps

SELECT
    App,
    Category,
    Rating,
    Reviews,
    Installs
FROM `google_play_store.apps`
WHERE Rating IS NOT NULL
ORDER BY Rating DESC, Reviews DESC
LIMIT 20;


-- Q4. Average rating by category

SELECT
    Category,
    ROUND(AVG(Rating), 2) AS average_rating
FROM `google_play_store.apps`
WHERE Rating IS NOT NULL
GROUP BY Category
ORDER BY average_rating DESC;

-- Q5. Average rating by Install_Bucket

SELECT
    Install_Bucket,
    ROUND(AVG(Rating), 2) AS average_rating,
    COUNT(*) AS total_apps
FROM `google_play_store.apps`
WHERE Rating IS NOT NULL
GROUP BY Install_Bucket
ORDER BY average_rating DESC;


-- Q6. Distribution of ratings

SELECT
    CASE
        WHEN Rating < 2 THEN 'Below 2.0'
        WHEN Rating >= 2 AND Rating < 3 THEN '2.0 - 2.9'
        WHEN Rating >= 3 AND Rating < 4 THEN '3.0 - 3.9'
        WHEN Rating >= 4 AND Rating < 4.5 THEN '4.0 - 4.4'
        ELSE '4.5 - 5.0'
    END AS rating_range,
    COUNT(*) AS total_apps
FROM `google_play_store.apps`
WHERE Rating IS NOT NULL
GROUP BY rating_range
ORDER BY total_apps DESC;

--Q7. Category Rating Performance Dashboard

SELECT
    Category,
    COUNT(*) AS total_apps,
    ROUND(AVG(Rating), 2) AS average_rating,
    MAX(Rating) AS highest_rating,
    MIN(Rating) AS lowest_rating,
    SUM(Reviews) AS total_reviews
FROM `google_play_store.apps`
WHERE Rating IS NOT NULL
GROUP BY Category
ORDER BY average_rating DESC;