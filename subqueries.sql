-- Select fields from cities
SELECT cities.name,country_code,city_proper_pop,metroarea_pop, (city_proper_pop / metroarea_pop * 100) AS city_perc
FROM cities
WHERE name IN
-- Use subquery to filter city name
(SELECT capital
    FROM countries 
    WHERE continent LIKE '%Europe' OR continent LIKE '%America') 
-- Add filter condition such that metroarea_pop does not have null values
AND metroarea_pop IS NOT NULL
-- Sort and limit the result
ORDER BY city_perc DESC
LIMIT 10;
