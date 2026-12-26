use world;
select * from city;
select * from country;
select * from countrylanguage;



select Name,region from country;


select *,Continent from country;


select Name,region,SurfaceArea,Population , Population/SurfaceArea from country;

select Name,region,SurfaceArea,Population , round(Population/SurfaceArea) from country;
#alias
select Name,region,SurfaceArea,Population , round(Population/SurfaceArea) as Pop_density from country;


#limit and offset

#limiting the data in top n
select Name,Continent,SurfaceArea,Population,LifeExpectancy , round(Population/SurfaceArea,0) as Pop_density
from country
order by Pop_density desc;

select Name,Continent,SurfaceArea,Population,LifeExpectancy , round(Population/SurfaceArea,0) as Pop_density
from country
order by Pop_density
limit 10 ;




#country with highest per capita income

select Name,Continent,GNP,Population,round(GNP*1000000/Population,0) as Per_Cap_income
 from country
 order by Per_Cap_income desc
 limit 1;


#display the data of countries within rank 11 to 15 as per cap income

select Name,Continent,GNP,Population,round(GNP*1000000/Population,0) as Per_Cap_income
 from country
 order by Per_Cap_income desc
 limit 5
 offset 10;
 
 select Name,Region,Continent,SurfaceArea,Population,LifeExpectancy , round(Population/SurfaceArea,0) as Pop_density
from country
order by Region desc,Pop_density desc; # phele region ke hisaab se uske andar pop density ke hisaab se
 # by default ascending order








