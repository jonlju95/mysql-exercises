# SQL Join exercise
#

#
# 1: Get the cities with a name starting with ping sorted by their population with the least populated cities FIRST
SELECT
	ID,
	Name,
	CountryCode,
	District,
	Population
FROM
	city
WHERE
	Name LIKE 'ping%'
ORDER BY
	Population;
#
#
# 2: Get the cities with a name starting with ran sorted by their population with the most populated cities first
SELECT
	ID,
	Name,
	CountryCode,
	District,
	Population
FROM
	city
WHERE
	Name LIKE 'ran%'
ORDER BY
	Population DESC;
#
#
# 3: Count all cities
SELECT
	COUNT(ID)
FROM
	city;
#
#
# 4: Get the average population of all cities
SELECT
	AVG(Population)
FROM
	city;
#
#
# 5: Get the biggest population found in any of the cities
SELECT
	MAX(Population)
FROM
	city;
#
#
# 6: Get the smallest population found in any of the cities
SELECT
	MIN(Population)
FROM
	city;
#
#
# 7: Sum the population of all cities with a population below 10000
SELECT
	SUM(Population)
FROM
	city
WHERE
	Population < 10000;
#
#
# 8: Count the cities with the countrycodes MOZ and VNM
SELECT
	COUNT(ID)
FROM
	city
WHERE
	CountryCode IN ('MOZ', 'VNM');
#
#
# 9: Get individual count of cities for the countrycodes MOZ and VNM
SELECT
	CountryCode,
	COUNT(ID)
FROM
	city
WHERE
	CountryCode IN ('MOZ', 'VNM')
GROUP BY
	CountryCode;
#
#
# 10: Get average population of cities in MOZ and VNM
SELECT
	CountryCode,
	AVG(Population)
FROM
	city
WHERE
	CountryCode IN ('MOZ', 'VNM')
GROUP BY
	CountryCode;
#
#
# 11: Get the countrycodes with more than 200 cities
SELECT
	c.Code
FROM
	(
	SELECT
		Code,
		COUNT(Code) as Count
	FROM
		country
	LEFT JOIN city ON
		Code = CountryCode
	GROUP BY
		Code) c
WHERE
	c.Count > 200;
#
#
# 12: Get the countrycodes with more than 200 cities ordered by city count
SELECT
	c.Code
FROM
	(
	SELECT
		Code,
		COUNT(Code) as Count
	FROM
		country
	LEFT JOIN city ON
		Code = CountryCode
	GROUP BY
		Code) c
WHERE
	c.Count > 200
ORDER BY
	c.Count;
#
#
# 13: What language(s) is spoken in the city with a population between 400 and 500 ?
SELECT
	Language
FROM
	city c
LEFT JOIN countrylanguage cl ON
	c.CountryCode = cl.CountryCode
WHERE
	c.Population BETWEEN 400 AND 500;
#
#
# 14: What are the name(s) of the cities with a population between 500 and 600 people and the language(s) spoken in them
SELECT
	Name,
	Language
FROM
	city c
LEFT JOIN countrylanguage cl ON
	c.CountryCode = cl.CountryCode
WHERE
	c.Population BETWEEN 500 AND 600;
#
#
# 15: What names of the cities are in the same country as the city with a population of 122199 (including the that city itself)
SELECT
	c1.Name
FROM
	city c1
JOIN city c2 ON
	c1.CountryCode = c2.CountryCode
WHERE
	c2.Population = 122199;
#
#
# 16: What names of the cities are in the same country as the city with a population of 122199 (excluding the that city itself)
SELECT
	c1.Name
FROM
	city c1
JOIN city c2 ON
	c1.CountryCode = c2.CountryCode
WHERE
	c2.Population = 122199
	AND c1.Population != 122199;
#
#
# 17: What are the city names in the country where Luanda is capital?
SELECT
	c1.CountryCode,
	c2.Name
FROM
	city c1
JOIN city c2 ON
	c1.CountryCode = c2.CountryCode
WHERE
	c1.Name = 'Luanda';
#
# 18: What are the names of the capital cities in countries in the same region as the city named Yaren
SELECT
	ct.Name,
	ct.CountryCode,
	ct.District
FROM
	city ct
LEFT JOIN country c ON
	ct.CountryCode = c.Code
WHERE
	c.Capital = ct.ID
	AND ct.District IN (
	SELECT
		District
	FROM
		city
	WHERE
		Name = 'Yaren');
#
#
# 19: What unique languages are spoken in the countries in the same region as the city named Riga
SELECT
	DISTINCT cl.language
FROM
	countrylanguage cl
JOIN country c ON
	cl.CountryCode = c.Code
JOIN city ct ON
	c.Code = ct.CountryCode
WHERE
	c.Region IN (
	SELECT
		c2.Region
	FROM
		city ct2
	JOIN country c2 ON
		ct2.CountryCode = c2.Code
	WHERE
		ct2.Name = 'Riga');
#
#
# 20: Get the name of the most populous city
SELECT
	Name
FROM
	city
WHERE
	Population = (
	SELECT
		MAX(Population)
	FROM
		city);
#

