-- London Housing Market Analysis
-- Dataset: London Housing Monthly Variables (Kaggle)
-- Tool: SQLiteOnline (SQLite)
-- Author: Aashika Ravichandran
-- Description: Six SQL queries analysing London 
-- property prices, sales volumes and crime trends 
-- across London boroughs from 1995 to present
Average Price by Area
SELECT area, 
ROUND(AVG(CAST(average_price AS REAL)), 0) as Avg_Price
FROM housing_in_london_monthly_variables
WHERE average_price != ''
GROUP BY area
ORDER BY Avg_Price DESC
LIMIT 15;
Houses Sold by Year
SELECT substr(date, 1, 4) as Year,
SUM(CAST(houses_sold AS INTEGER)) as Total_Sold
FROM housing_in_london_monthly_variables
WHERE houses_sold != ''
GROUP BY Year
ORDER BY Year;
Top 10 Most Expensive Areas
SELECT area,
ROUND(AVG(CAST(average_price AS REAL)), 0) as Avg_Price,
SUM(CAST(houses_sold AS INTEGER)) as Total_Sold
FROM housing_in_london_monthly_variables
WHERE average_price != ''
GROUP BY area
ORDER BY Avg_Price DESC
LIMIT 10;
Price Trend City of London
SELECT substr(date, 1, 7) as Month,
CAST(average_price AS REAL) as Price
FROM housing_in_london_monthly_variables
WHERE area = 'city of london'
AND average_price != ''
ORDER BY Month;
Year on Year Average Price
SELECT substr(date, 1, 4) as Year,
ROUND(AVG(CAST(average_price AS REAL)), 0) as Avg_Price
FROM housing_in_london_monthly_variables
WHERE average_price != ''
GROUP BY Year
ORDER BY Year;
Crime vs Price by Area
SELECT area,
ROUND(AVG(CAST(average_price AS REAL)), 0) as Avg_Price,
ROUND(AVG(CAST(no_of_crimes AS REAL)), 0) as Avg_Crimes
FROM housing_in_london_monthly_variables
WHERE average_price != ''
AND no_of_crimes != ''
GROUP BY area
ORDER BY Avg_Price DESC
LIMIT 15;

