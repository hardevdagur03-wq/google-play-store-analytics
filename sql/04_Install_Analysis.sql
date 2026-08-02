/*
===============================================================================
File Name   : 04_Install_Analysis.sql
Project     : Google Play Store Analytics
Objective   : Analyze application adoption using installation metrics.
Table       : google_play_store.apps
Author      : Hardev Dagur
===============================================================================
*/


-- Q1. Which apps have the highest installs?

SELECT
    App,
    Category,
   FORMAT('%f', Installs) AS Installs,
    Rating
FROM `google_play_store.apps`
ORDER BY Installs DESC, Rating DESC;

-- Q2. Which Install_Bucket contains the most apps?

SELECT
    Install_Bucket,
    COUNT(*) AS total_apps
FROM `google_play_store.apps`
GROUP BY Install_Bucket
ORDER BY total_apps DESC;


-- Q3. Average installs by Price_Band

SELECT
    Price_Band,
    FORMAT("%'d", CAST(ROUND(AVG(Installs), 0) AS INT64)) AS average_installs,
    COUNT(*) AS total_apps
FROM `google_play_store.apps`
GROUP BY Price_Band
ORDER BY AVG(Installs) DESC;


-- Q4. Which free apps have over 100 Million installs?

SELECT
    App,
    Category,
FORMAT("%'F",Installs),
    Rating
FROM `google_play_store.apps`
WHERE Type = 'Free'
  AND Installs >= 100000000
ORDER BY Installs DESC;


-- Q5. Which paid apps have over 1 Million installs?

SELECT
    App,
    Category,
    Price,
    FORMAT("%'F", Installs) AS Installs,
    Rating
FROM `google_play_store.apps`
WHERE Type = 'Paid'
  AND Installs >= 1000000
ORDER BY Installs DESC;
