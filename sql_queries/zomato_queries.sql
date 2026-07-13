CREATE DATABASE Zomato_project;

USE Zomato_project;

select * from zomato_data limit 5;

SELECT COUNT(*) FROM zomato_data;

#average rating of all restaurants
SELECT ROUND(AVG(rate),2) AS avg_rating FROM zomato_data;

# Top 10 most voted restaurants
SELECT name, votes AS max_votes FROM zomato_data ORDER BY votes DESC LIMIT 10 ;

# Top 10 uniquely identified restaurants
SELECT name, MAX(votes) AS max_votes FROM zomato_data GROUP BY name ORDER BY max_votes DESC LIMIT 10;

# Average Rating by location
SELECT location, ROUND(AVG(rate),2) AS avg_rating FROM zomato_data 
GROUP BY location ORDER BY avg_rating DESC;

# Number of total restaurants in each location
SELECT location, COUNT(*) AS total_restaurants FROM zomato_data 
GROUP BY location ORDER BY total_restaurants DESC;

# Average cost for two people by location
SELECT location, ROUND(AVG(`approx_cost(for two people)`),2) AS avg_cost FROM zomato_data 
GROUP BY location ORDER BY avg_cost DESC;

# Restaurants with ratings Greater than 4.5
SELECT name, location, rate FROM zomato_data WHERE rate > 4.5 ORDER BY rate DESC ;

# Count restaurants by cuisine
SELECT cuisines, COUNT(*) AS total FROM zomato_data GROUP BY cuisines ORDER BY total DESC LIMIT 10;

# Average rating by restaurant type
SELECT rest_type, ROUND(AVG(rate),2) AS avg_rating FROM zomato_data 
GROUP BY rest_type ORDER BY avg_rating DESC;

# Online order vs Average rating
SELECT online_order, ROUND(AVG(rate),2) AS avg_rating FROM zomato_data GROUP BY online_order;

# locations having more than 500 restaurants
SELECT location, COUNT(*) AS total_restaurants FROM zomato_data
 GROUP BY location HAVING COUNT(*) > 500 ORDER BY total_restaurants DESC;
 
 # cuisines having an average rating greater than 4
 SELECT rest_type, ROUND(AVG(rate),2) AS avg_rating FROM zomato_data 
 GROUP BY rest_type HAVING AVG(rate) > 4 ORDER BY avg_rating DESC;
 
 # Top 10 most expensive restaurants
 SELECT name, location, `approx_cost(for two people)` AS cost FROM zomato_data 
 ORDER BY `approx_cost(for two people)` DESC LIMIT 10;
 
 # Restaurants costing more than 2000
SELECT name, location, `approx_cost(for two people)` AS cost FROM zomato_data 
WHERE `approx_cost(for two people)` > 2000 ORDER BY cost DESC;

# Restaurants having both online order and Table booking
SELECT name, location, rate FROM zomato_data WHERE online_order = 1 AND book_table = 1;

# Restaurants with either online order or table booking
SELECT name, location, rate FROM zomato_data WHERE online_order = 1 OR book_table = 1;

# Locations starting with the letter 'B'
SELECT DISTINCT location FROM zomato_data WHERE location LIKE 'B%';

# Restaurants with above average rating (subquery)
SELECT name, location, rate FROM zomato_data 
WHERE rate > (SELECT AVG(rate) FROM zomato_data) ORDER BY rate DESC;

# Restaurants with maximum votes (sub query)
SELECT name, votes FROM zomato_data WHERE votes = (SELECT MAX(votes) FROM zomato_data);

# Locations having above average restaurant count
SELECT location, COUNT(*) AS total_restaurants FROM zomato_data 
GROUP BY location HAVING COUNT(*) > (SELECT AVG(cnt) FROM (SELECT COUNT(*) AS cnt FROM zomato_data GROUP BY location) AS temp);

# Rating category using CASE
SELECT name, rate, CASE
WHEN rate >= 4.5 THEN 'EXCELLENT'
WHEN rate >= 4 THEN 'GOOD'
WHEN rate >= 3.0 THEN 'Average'
ELSE 'poor'
END AS rating_category FROM zomato_data;

# percentage of restaurants offering online orders
SELECT online_order, COUNT(*) AS total, ROUND(COUNT(*) * 100.0/ 
(SELECT COUNT(*) FROM zomato_data),2) AS percentage FROM zomato_data GROUP BY online_order;

# percentage of restaurants offering table booking
SELECT book_table, COUNT(*) AS total, ROUND(COUNT(*) * 100.0 / 
(SELECT COUNT(*) FROM zomato_data),2) AS percentage FROM zomato_data GROUP BY book_table;

# Restaurants between 500rs and 1000rs
SELECT name, location, `approx_cost(for two people)` AS cost FROM zomato_data
 WHERE `approx_cost(for two people)` BETWEEN 500 AND 1000 ORDER BY cost DESC;
