-- SQL - Medium

-- Which country has a population that is more than Canada but less than Poland? Show the name and the population.
-- Use SELECT within SELECT.

SELECT name, population
FROM world
WHERE population > (SELECT population FROM world WHERE name = 'Canada')
  AND population < (SELECT population FROM world WHERE name = 'Poland');

-- sample table :

-- World (Name,Continent,Area,Population,GDP);

-- |   Name       |  Continent  |     Area    |  Population  |     GDP     |
-- |--------------|-------------|-------------|--------------|-------------|
