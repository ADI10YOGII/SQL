use sakila;


###String Functions


# Concat
select * from actor;
select actor_id, first_name, last_name, concat(first_name," ",last_name) as Full_name 
from actor;



# Upper/Lower
select actor_id, lower(first_name) as lfn, lower(last_name) as lln 
from actor;



# Replace
select replace("Hello world","world","SQL");


select replace("Hello world","world","SQL") as new_o ;

select replace("Hello world","world","SQL")  new_o ;




# Left/Right
select * from address;

select left(district,3)as New_dis from address;

select city_id,district,upper(left(district,3)) New_dis from address;

select city_id,district,upper(left(district,3)) New_dis,upper(right(district,3)) Right_Dis from address;




# Substring
select * from customer;
select first_name, last_name, email, substring(email,4,8) subs from customer;





# Trim/Ltrim/Rtrim
select district, trim(concat("    ", district, "    ")) new_dis from address;




# Reverse
select reverse("Saurabh");


# Length
select first_name, email, length(email) as lemail from customer
order by Lemail desc;