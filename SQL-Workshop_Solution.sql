use world;
SELECT "hello world" as message , 123 as id;
select * from city;
SELECT* FROM  city where District='aceh';
select name from city where CountryCode='bfa';
select name, district from city where CountryCode='tto';
select name as nm ,district as dist from  city where countrycode='arm';
select name from city where name like 'bor%';
select  name from city where name like '%orto%';
select name from city where Population<1000;
select distinct  countrycode from city where population <1000;
select name,countrycode from city where Population>1000000 and countrycode= 'UKR';
select name from city where Population<200 or Population > 9500000 ;
select name  from city where CountryCode in('TJK','MRT',' AND','PNG','SJM');
select name from city where Population between 200 and 700 ;
select name from country where IndepYear<'0';
select name  from country where IndepYear is null and Population >1000000;
select name from country where SurfaceArea <10 and LifeExpectancy is not null;
-----------------------------------------------------
   -----/*join*/----
   select name from city where name like 'ping%' order by population asc;
   select name from city where name like 'ran%' order by population desc;
   select count(*) from city;
   SELECT AVG(Population) AS avg_population FROM city;
   select Max(population) as max_population from city;
   select Min(population) as min_population from city;
   select sum(population) as sum_population  from city where population <  10000;
   select count(name)  from city where countrycode in('MOZ','VNM');
   SELECT CountryCode, COUNT(Name)  AS city_count  FROM city WHERE CountryCode IN ('MOZ', 'VNM') GROUP BY CountryCode;
   select avg(population) as avg_population from city where CountryCode in ('MOZ','VNM');
SELECT CountryCode, COUNT(Name) AS city_count
FROM city
GROUP BY CountryCode
HAVING COUNT(Name) > 200;  
  
SELECT CountryCode, COUNT(Name) AS city_count
FROM city
GROUP BY CountryCode
HAVING COUNT(Name) > 200
ORDER BY city_count DESC;
SELECT  l.Language,c.Population
FROM city c
JOIN countrylanguage l ON c.CountryCode=l.CountryCode
WHERE c.Population BETWEEN 400 AND 500;
SELECT c.Name AS city_name, cl.Language
FROM city c
JOIN country co ON c.CountryCode = co.Code
JOIN countrylanguage cl ON co.Code = cl.CountryCode
WHERE c.Population BETWEEN 500 AND 600;

SELECT c2.Name AS city_name
FROM city c1
JOIN city c2 ON c1.CountryCode = c2.CountryCode
WHERE c1.Population = 122199;

SELECT c2.Name AS city_name
FROM city c1
JOIN city c2 ON c1.CountryCode = c2.CountryCode
WHERE c1.Population = 122199
  AND c2.Population <> 122199;
  
  SELECT c.Name AS city_name
FROM country co
JOIN city c ON co.Code = c.CountryCode
WHERE co.Capital = (
    SELECT ID
    FROM city
    WHERE Name = 'Luanda'
);
-- 18 not done--
-- 19 not done--

SELECT Name AS city_name, Population
FROM city
ORDER BY Population DESC
LIMIT 1;



   
   
   
   
   





