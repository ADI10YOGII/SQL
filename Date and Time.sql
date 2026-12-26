## Date and Time Functions

use sakila;
select * from rental;

select Current_time();
Select Now();

select rental_id, rental_Date, Date(rental_Date) as Rental_Date2,
Time(rental_Date) as Rental_Time from rental;

select rental_id, rental_Date, 
Day(Rental_Date) as RentalDay, 
Month(Rental_Date) as Rental_Month,
Year(Rental_Date) as Rental_Year
from rental;

select Rental_id, Time(Rental_Date) as Rental_Time, 
Hour(Rental_Date) as Rentalhour, 
Minute(Rental_Date) as Rental_Min,
second(Rental_Date) as Rental_Sec
from rental;

select * from rental;
select Rental_id, 
date(Rental_Date) as Rental_date,
date_add(date(Rental_Date),interval 5 day) as Target_date 
from rental;

select * from rental;
select Rental_id, 
date(Rental_Date) as Rental_date,
date_sub(date(Rental_Date),interval 5 day) as Target_date 
from rental;




select * from rental;

select rental_id,Customer_id,date(Rental_Date) as Rental_date,
date(Return_Date) as Return_date,
datediff(Return_date,Rental_Date) as Holding_Days
from rental;

select Customer_id,
avg(datediff(Return_date,Rental_Date)) as Holding_Days
from rental
group by Customer_id;



select customer_id,
if(datediff(Return_date,Rental_Date)>7,"Late","Not-Late") as Return_Status
from rental
group by customer_id;

