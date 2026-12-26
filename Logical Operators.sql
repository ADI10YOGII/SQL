use sakila;
use world;

select * from city;
select avg(Population) from city;

select Name, District, Population, 
if(Population >= 350468, "Above Global Avg","Below Global Avg") as Pop_Status
from city;

select if(Population >= 350468, "Above Global Avg","Below Global Avg") as Pop_Status,
count(Name) as No_of_Cities
from city
group by Pop_Status;




select * from country;

select Name, Continent, IndepYear, ifnull(IndepYear,0) as New_Indep_Year
from country;

# for all above queries till now there will be no change in databasew


select * from country;
select Name, GNP, GNPOld, nullif(GNP,GNPOld) as Check_GNP 
from country;





## Multiple Categorization

select * from city;
## Below 50000, 50000-300000,300000-1000000, > 1000000

select Name,Population,
Case
	when Population <= 50000 then "Low"
    when Population between 50000 and 300000 then "Med"
    when Population between 300000 and 1000000 then "High"
	else "Very High"
End 
from city;


select Name,Population,
Case
	when Population <= 50000 then "Low"
    when Population between 50000 and 300000 then "Med"
    when Population between 300000 and 1000000 then "High"
	else "Very High"
End  as Pop_cat
from city;
    
select 
Case
	when Population <= 50000 then "Low"
    when Population between 50000 and 300000 then "Med"
    when Population between 300000 and 1000000 then "High"
	else "Very High"
End as Pop_Cat,
count(Name) as No_of_Cities,
round(count(Name)*100/4079,2) as Per_of_Cities
from city
Group by Pop_Cat;

## Coalesce>> return sthe first non-null values

select GNP, GNPOld,coalesce(GNP, GNPOld,"NA") as GNP_Check from country;
