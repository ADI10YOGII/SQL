use world;

select * from city;
select * from country;
select * from countrylanguage;


#display details  population of all the cities with population greater than average of all cities combined

select avg(Population)as avg_pop from city;

select * from city
where Population>=avg_pop; # above one temporary table that is why.

select * from city
where Population>=350468.2236;

#Single row subquery

select * from city
where Population>=(select avg(Population)
 from city);
 
 
 #display the data of all cities which belong to continent asia.
 
 select * from city
 where continent="Asia"; # error no column for continent in city 
 
 
 select ID,name,CountryCode,population
 from city
 where countrycode in
 (select code from country
 where continent="Asia");
 
 
 
  (select code from country
 where continent="Asia");  # multirow subquery
 
select ID,name,countrycode,population,
(select name from country as co
where co.code=ci.countrycode) as country_name
from city as ci;
