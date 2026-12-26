create database pw;
use pw;

# DDL commands 

#Create

create table Courses
(
Course_Id char(10),
Course_name Varchar(30),
mode_of_delivery Varchar(10),
Students_intake int,
Faculty Varchar(30)
);


create table adi
( 
name char(10),
age int
);

#Drop

drop table adi;

drop database pw; # delete the whole database



create database pw;
use pw;




create table Courses
(
Course_Id char(10),
Course_name Varchar(30),
mode_of_delivery Varchar(10),
Students_intake int,
Faculty Varchar(30)
);
select * from courses;

drop database pw;



create database pw;
use pw;




create table Courses
(
Course_Id char(10),
Course_name Varchar(30),
mode_of_delivery Varchar(10),
Students_intake int,
Faculty Varchar(30)
);
select * from courses;


#Alter

Alter table courses Change column mode_of_delivery  Delivery_mode Varchar(10);
select * from courses;

Alter table courses add column Location varchar(20);
select * from courses;

Alter table courses drop column Location;
select * from courses;


Alter table Courses rename to Pw_courses;

drop table pw_courses;



#Constraints

#unique: only unique elements should be present
#not null: column value should not contain a null value
# check : check for the condition
# default : put the default values if user forgets to enter it.

use pw;
create table Courses
(
Course_Id char(10) unique,
Course_name Varchar(30) not null ,
mode_of_delivery Varchar(10) default("offline"),
Students_intake int check (Students_intake>=90),
Faculty Varchar(30)
);

insert into courses values
("PW_101","Data Analytics","Recorded",100,"Gayatri"),
("PW_102","Data Analytics","Recorded",100,"Aditya"),
("PW_103","Data Analytics","Recorded",100,"Radha"),
("PW_104","Data Analytics","Recorded",100,"Sita"),
("PW_105","Data Analytics","Recorded",100,"Sita");

select*from courses;


drop database pw;



create database pw;
use pw;
create table Courses
(
Course_Id char(10) unique,
Course_name Varchar(30) not null ,
mode_of_delivery Varchar(10),
Students_intake int check (Students_intake>=90),
Faculty Varchar(30)
);


#DML commands

insert into courses values
("PW_101","Data Analytics","Recorded",100,"Gayatri"),
("PW_102","Data Analytics","Recorded",100,"Aditya"),
("PW_103","Data Analytics","Recorded",100,"Radha"),
("PW_104","Data Analytics","Recorded",100,"Sita"),
("PW_105","Data Analytics","Recorded",100,"Sita");


select*from courses;


drop table courses;
use pw;
create table Courses
(
Course_Id char(10) unique,
Course_name Varchar(30) not null ,
mode_of_delivery Varchar(10) default("offline"),
Students_intake int check (Students_intake>=90),
Faculty Varchar(30)
);
insert into Courses (Course_id,Course_name,Students_intake,Faculty)values
("PW_101","Data Analytics",100,"Gayatri"),
("PW_102","Data Analytics",100,"Aditya"),
("PW_103","Data Analytics",100,"Radha"),
("PW_104","Data Analytics",100,"Sita"),
("PW_105","Data Analytics",100,"Sita"),
("PW_106","Data Analytics",100,"Sita");

select * from courses;



# Primary key is a combinatination of unique and null


update courses
set mode_of_delivery="Hybrid"
where Course_id="PW_101";
select * from courses;










