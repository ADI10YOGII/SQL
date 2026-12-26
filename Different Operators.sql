use world;
use sakila;


select * from country;

select * from country
where country="Asia" or country="Africa" or country="Europe";


# In operator >> when putting multiple conditions on the same column

select * from country
where continent in ("Asia","Africa","Europe");


# between operator >> including starting and final point

select country_id,country,last_update from country
where last_update between 40 and 60
order by last_update;



select * from country
where Name between "China" and "India"
order by Name;


select * from country
where Name between "India" and "China"
order by Name;


# like operator 
use sakila;
select * from film
where film_id=3;

select * from film
where film_id like 3;


select * from film
where title like "A";


select * from film
where title like "A%"; # % means any number of characters after A.

select * from film
where title like "a%"; # case dosent matter


select * from film
where title like "%a"; # any number of characters before a


select * from film
where title like "%a%"; # should contain alter

select * from film
where title not like "%a%";  # title should not contain a

select * from film
where special_features like "Deleted Scenes";

select * from film
where special_features like "%Deleted Scenes%";

select * from film
where description like "Drama";

select * from film
where description like "%Drama";

select * from film
where description like "%Drama%";


select * from film
where description not like "%Drama%";


select * from film
where title like "_____a";# underscore indicates fixed no. of characters.


select * from actor
where first_name like "___k";


select * from actor
where first_name like "%____e"; # ensuring a five letter character(4 underscores)

select * from actor
where first_name like "____e%";


