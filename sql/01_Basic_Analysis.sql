/*
===============================================================================
File Name   : 01_Basic_Analysis.sql
Project     : Google Play Store Analytics
Objective   : Understand the overall health of the Google Play Store dataset.
Table       : google_play_store.apps
Author      : Hardev Dagur
===============================================================================
*/

-- Q1. How many applications are available?

SELECT
    COUNT(*) AS total_applications
FROM
    `google_play_store.apps`;

-- Q2. How many unique categories exist?

SELECT
    COUNT(DISTINCT Category) AS total_categories
FROM
    `google_play_store.apps`;


-- Q3. What percentage of apps are Free and Paid?

SELECT
    Type,
    COUNT(*) AS total_apps,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM
    `google_play_store.apps`
GROUP BY
    Type
ORDER BY
    percentage DESC;


-- Q4. Which content ratings are available?

SELECT
    `Content Rating` AS content_rating,
    COUNT(*) AS total_apps
FROM
    `google_play_store.apps`
GROUP BY
    `Content Rating`
ORDER BY
    total_apps DESC;


-- Q5. Which app types are available?

SELECT DISTINCT
    Type
FROM
    `google_play_store.apps`
ORDER BY
    Type;


-- Dataset Overview

SELECT
    COUNT(*) AS total_apps,
    COUNT(DISTINCT Category) AS total_categories,
    ROUND(AVG(Rating), 2) AS average_rating,
    ROUND(AVG(Installs), 0) AS average_installs,
    ROUND(AVG(Price), 2) AS average_price
FROM
    `google_play_store.apps`;



