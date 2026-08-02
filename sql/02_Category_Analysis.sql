/*
===============================================================================
File Name   : 02_Category_Analysis.sql
Project     : Google Play Store Analytics
Objective   : Analyze the performance of app categories.
Table       : google_play_store.apps
Author      : Hardev Dagur
===============================================================================
*/


-- Q1. Which categories have the most apps?

SELECT
    Category,
    COUNT(*) AS total_apps
FROM `google_play_store.apps`
GROUP BY Category
ORDER BY total_apps DESC;

-- Q2. Which categories generate the most installs?

-- Q3. Which categories generate the most installs?

-- i want result number in normal form
SELECT
  Category,
  FORMAT('%f', SUM(Installs)) AS total_installs
FROM
  `lexical-archery-503815-n9`.`google_play_store`.`apps`
GROUP BY
  Category
ORDER BY
  total_installs DESC;

  -- Q4. Which categories contain the highest number of paid apps?

SELECT
    Category,
    COUNT(*) AS paid_apps
FROM `google_play_store.apps`
WHERE Type = 'Paid'
GROUP BY Category
ORDER BY paid_apps DESC;


-- Q5. Which categories contain the highest number of free apps?

SELECT
    Category,
    COUNT(*) AS free_apps
FROM `google_play_store.apps`
WHERE Type = 'Free'
GROUP BY Category
ORDER BY free_apps DESC;


-- Q6. Which category has the highest average price?

SELECT
    Category,
    ROUND(AVG(Price),2) AS average_price
FROM `google_play_store.apps`
WHERE Type = 'Paid'
GROUP BY Category
ORDER BY average_price DESC;


-- Q7. Rank all categories using installs.

SELECT
    Category,
   FORMAT('%f', SUM(Installs)) AS total_installs,
    RANK() OVER (ORDER BY SUM(Installs) DESC) AS install_rank
FROM `google_play_store.apps`
GROUP BY Category
ORDER BY install_rank;