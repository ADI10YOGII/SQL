use world;
select * from country;
select * from city;
select * from countrylanguage;

#commom data

select count(distinct Countrycode) from city;
select count(distinct code) from country;
select count(distinct Countrycode) from countrylanguage;

select ID,city.name,CountryCode,District,city.Population,country.name from  #column ID from city table and name column from country table
city inner join country
on city.countrycode=country.code;




use world;

select Code,co.Name, count(distinct ci.Name) as No_of_Cities
from country as co left join city as ci
on
co.code = ci.CountryCode
group by code,co.name;

select Co.Code, co.name, count(distinct Ci.Name) as No_of_Cities
from city ci right join country co
on
co.code = ci.countrycode
group by code;

