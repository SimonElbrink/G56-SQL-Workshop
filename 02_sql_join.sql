/* 
SQL Join query exercise

World database layout:
To use this database from a default MySQL install, type: use world;

Table: City
Columns: Id, Name, CountryCode, District, Population

Table: Country
Columns: Code, Name, Continent, Region, SurfaceArea, IndepYear, Population, LifeExpectancy, GNP, Capital

Table: CountryLanguage
Columns: CountryCode, Language, IsOfficial, Percentage
*/

-- 1: Get the cities with a name starting with ping sorted by their population with the least populated cities first
SELECT * FROM city where name LIKE "ping%" order by population asc;

-- 2: Get the cities with a name starting with ran sorted by their population with the most populated cities first
SELECT * FROM city where name LIKE "ran%" order by population desc;

-- 3: Count all cities
SELECT Count(*) from city;

-- 4: Get the average population of all cities
SELECT avg(population) from city;

-- 5: Get the biggest population found in any of the cities
SELECT max(population) from city;

-- 6: Get the smallest population found in any of the cities
SELECT min(population) from city;

-- 7: Sum the population of all cities with a population below 10000
SELECT sum(population) from city where population < 10000;

-- 8: Count the cities with the country codes MOZ and VNM
SELECT count(*) from city where countrycode ="MOZ" OR countrycode ="VNM";


-- 9: Get individual count of cities for the country codes MOZ and VNM
-- SELECT count(case countrycode when "MOZ" then 1 else null end) as MOZ, count(case countrycode when "VNM" then 1 else null end) as VNM from city;	
select sum(countryCode ="MOZ") as moz, sum(countrycode="VNM") as vnm from city;

-- 10: Get average population of cities in MOZ and VNM
select avg(population ), countrycode from city where CountryCode in ("MOZ", "VNM") group by countrycode;


-- 11: Get the country codes with more than 200 cities
select countrycode from city group by countrycode having count(*) >200;


-- 12: Get the country codes with more than 200 cities ordered by city count
select count(*), countrycode 
from city 
group by countrycode 
having count(*) >200 
order by count(*) desc;


-- 13: What language(s) is spoken in the city with a population between 400 and 500?
select language 
from countrylanguage 
join city on countrylanguage.countrycode = city.countrycode 
where city.population between 400 and 500;

-- 14: What are the name(s) of the cities with a population between 500 and 600 people and the language(s) spoken in them
select name as city, language 
from countrylanguage 
join city on countrylanguage.countrycode = city.countrycode 
where population between 500 and 600;


-- 15: What names of the cities are in the same country as the city with a population of 122199 (including that city itself)
select ci.Name
from city ci 
join country co on ci.CountryCode = co.Code
where co.code = (select countrycode from city where population = 122199);

-- 16: What names of the cities are in the same country as the city with a population of 122199 (excluding that city itself)
select ci.Name
from city ci 
join country co on ci.CountryCode = co.Code
where co.code = (select countrycode from city where population = 122199) 
and ci.population <> 122199
order by ci.population asc;

-- 17: What are the city names in the country where Luanda is the capital?
select ci.name
from city ci
join country co on co.code = ci.CountryCode
where co.code = (select countrycode from city where name="Luanda");

-- 18: What are the names of the capital cities in countries in the same region as the city named Yaren
select ci.name 
from city ci
join country co on ci.id = co.Capital
where co.region = (
select c.region
from country c
join city y on c.code = y.countrycode
where y.name = "yaren"
);




-- 19: What unique languages are spoken in the countries in the same region as the city named Riga
select distinct language 
from countrylanguage cl
join country c on cl.CountryCode = c.Code
inner join city ci on ci.CountryCode = c.code
where ci.name = "Riga";


-- 20: Get the name of the most populous city
select Name from city order by population desc limit 1;

