# filtering of data

# where,having


select * 
from city
where Population >500000;

select * 
from city
where Population >=500000;


select * 
from city
where Population=500000;

select * from country;


select Name,Continent,LifeExpectancy
from country
where LifeExpectancy<=70;

select Name,Continent,LifeExpectancy as LE
from country
where LifeExpectancy<=70
order by LE desc;

## Relational operators (>,<,>=,<=,=,<>(not equals to))

select Name,Continent,LifeExpectancy as LE
from country
#where LE=70; # no alias in with where.
where LifeExpectancy=70;

select Name,Continent,LifeExpectancy as LE
from country
#where LE=70; # no alias in with where.
where LifeExpectancy<>70;


select Name,Continent,IndepYear
from country
where Name>"India" # dictionary wise which lies after india
order by Name;



#Logical Operators :AND/OR

select Name,Continent,IndepYear,SurfaceArea,Population,LifeExpectancy,GNP 
from country
where Continent="Asia"; 


#display the data of all Asian Countries where Population >10 million
select Name,Continent,IndepYear,SurfaceArea,Population,LifeExpectancy,GNP 
from country
where Continent="Asia" and Population >10000000; 


select Name,Continent,IndepYear,SurfaceArea,Population,LifeExpectancy,GNP 
from country
where Continent="Asia" or Population >10000000; 



#display the data of all countries of continents Asia,Europe,Africa
select Name,Continent,IndepYear,SurfaceArea,Population,LifeExpectancy,GNP 
from country
where Continent="Asia" or Continent="Africa" or Continent="Europe";








