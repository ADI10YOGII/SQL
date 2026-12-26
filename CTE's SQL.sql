use world;
select * from city;
select * from country;
select * from countrylanguage;

### Fetch data of no of cities against every country

## Step 1 - Create aggregation on city table (No of Cities against evey countrycode)
## Step 2 - Join this temporary table with country table to fetch no of cities.

(select Countrycode, count(Name) as No_Of_Cities 
from city
Group by CountryCode);

with Agg_City_Data as
(select CountryCode, count(Name) as No_Of_Cities 
from city
Group by CountryCode)
select Name, Continent, CountryCode, No_of_Cities
from country as  c Left join Agg_city_Data as acd
on c.Code = acd.CountryCode;

select Countrycode, count(Language) as No_Of_Languages 
from countrylanguage
Group by CountryCode;


With Languages as(
select Countrycode, count(Language) as No_Of_Languages 
from countrylanguage
Group by CountryCode)
select code, name, Continent, No_of_Languages
from country c join Languages l
on c.code = l.countrycode;

with Agg_City_Data as
(select Countrycode, count(City_name) as No_Of_Cities 
from city
Group by CountryCode), Languages as(
select Countrycode, count(Language) as No_Of_Languages 
from countrylanguage
Group by CountryCode)
select Name, Continent, Code, No_of_Cities, No_of_Languages
from country c Left join Agg_city_Data acd
on c.code = acd.Countrycode
left join languages as l
on c.code = l.countrycode
;