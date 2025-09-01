SELECT * FROM sakila.`breweries - breweries`;

#QUESTION 1: Year with highest profit#
SELECT YEARS, SUM(PROFIT) AS "TOTAL PROFIT" FROM sakila.`breweries - breweries`
GROUP BY YEARS
ORDER BY SUM(PROFIT) DESC
LIMIT 1;

#QUESTION 2: Which month in the three years was the least profit generated?#
SELECT * FROM sakila.`breweries - breweries`;

SELECT MONTHS, YEARS, SUM(PROFIT)
FROM sakila.`breweries - breweries`
GROUP BY YEARS, MONTHS
ORDER BY SUM(PROFIT) ASC
LIMIT 1;

#What was the minimum profit in the month of December 2018?#
SELECT  YEARS, MONTHS, MIN(PROFIT) AS "lOWEST RETURN"
FROM sakila.`breweries - breweries`
WHERE YEARS = 2018 AND MONTHS = "DECEMBER"
GROUP BY YEARS AND MONTHS
LIMIT 1;

#Compare the profit in percentage for each of the month in 2019#
SELECT months, SUM(profit) AS Monthly_Total, 
(SUM(profit) / (SELECT SUM(profit) FROM sakila.`breweries - breweries`
WHERE years = 2019)) * 100 AS Profit_Percentage
FROM sakila.`breweries - breweries`
WHERE years = 2019
GROUP BY months
ORDER BY FIELD(months, "January", "February", "March", "April", "May", "June", "July", "August", "September",
"October", "November", "December");

#Which particular brand generated the highest profit in Senegal?#
SELECT BRANDS, COUNTRIES, SUM(PROFIT)
FROM sakila.`breweries - breweries`
WHERE COUNTRIES = "SENEGAL"
GROUP BY COUNTRIES, BRANDS
ORDER BY SUM(PROFIT) DESC
LIMIT 1;

#Find out the top two choice of consumer brands in Ghana#
SELECT BRANDS AS TOP_BRANDS, SUM(QUANTITY) AS TOTAL_QUANTITY
FROM sakila.`breweries - breweries`
WHERE COUNTRIES = "GHANA"
GROUP BY BRANDS
ORDER BY TOTAL_QUANTITY DESC
LIMIT 2;

#Find out the details of beers consumed in the past three years in the most oil reached country in West Africa#
SELECT BRANDS AS "TOP BRANDS", YEARS, MONTHS, SUM(QUANTITY) AS "QUANTITY CONSUMED"
FROM sakila.`breweries - breweries`
WHERE COUNTRIES = "NIGERIA"
GROUP BY BRANDS, YEARS, MONTHS
ORDER BY SUM(QUANTITY) DESC