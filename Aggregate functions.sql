use world;
select * from country;


select sum(Population) from country;

select sum(Population)/1000000 as Total_world_population_million
from country;

select round(avg(Population)/1000000,2) as Avg_world_population_million
from country;

select round(sum(Population)/1000000,2) as Total_world_population_million,
round(avg(LifeExpectancy),2)as ALE,
round(max(LifeExpectancy),2)as ALE1,
round(avg(GNP)/1000,2) as Avg_GNP,
round(sum(SurfaceArea)/1000000,2) as TSA
from country;



select 
count(distinct Continent) as No_of_Continents,
count( Name) as No_of_Countries
from country;


select count(Name),count(distinct Name) from country;


#Group by
select 
Continent,
round(sum(Population)/1000000,2) as Total_Continent_population_million,
round(avg(LifeExpectancy),2)as ALE,
round(max(LifeExpectancy),2)as ALE1,
round(avg(GNP)/1000,2) as Avg_GNP,
round(sum(SurfaceArea)/1000000,2) as TSA
from country
group by Continent;


# for group by data we use having

select 
Continent,
round(sum(Population)/1000000,2) as Total_Continent_population_million,
round(avg(LifeExpectancy),2)as ALE,
round(max(LifeExpectancy),2)as ALE1,
round(avg(GNP)/1000,2) as Avg_GNP,
round(sum(SurfaceArea)/1000000,2) as TSA
from country
group by Continent
having TSA>25;




# continent wise population density and GNP per Capita.
select 
Name,
round(Population/SurfaceArea,2) as Pop_density,
round(GNP/Population,2) as GNP_Per_Cap 
from country;






