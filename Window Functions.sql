use world;
select * from country;

## Row_number


select name,Continent,row_number() over (order by name) as Row_num 
from country;

select row_number() over (partition by Continent order by name) as Row_num ,name,Continent
from country;


select Rank() over (partition by Continent order by name) as Rank_num ,name,Continent
from country;


select Rank() over (partition by Continent order by LifeExpectancy) as Rank_num ,name,Continent
from country;

select row_number() over (partition by Continent order by name) as Row_num,
Rank() over (partition by Continent order by LifeExpectancy) as Rank_num,
name,Continent
from country;

select
Rank() over (partition by Continent order by LifeExpectancy) as Rank_num,
dense_rank() over (partition by Continent order by LifeExpectancy) as dRank_num,
name,Continent 
from country;

# Ntile

select * from city;

select *, ntile(4) over(order by Population) as Pop_cat 
from city;

select name,Population,lag(Population,1) over (Order by Population) as Previous_Population 
from country;


select name,Population,lag(Population,1) over (Order by Population desc) as Previous_Population 
from country;


#Numeric functions


select abs(-32) as Abs_Value;
select ceil(-7.6);

select floor(-7.6);
select round(23.237534534,2);

select mod(32,10);
select power(9,2);

select exp(3);








