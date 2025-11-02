drop database if exists employee;
create database employee;

use  Employee;
DROP TABLE IF EXISTS employees;
create table employees(

Employee_ID int primary key,
Employee_Name varchar(50) Not null,
Gender enum('M','F') not null,
Age int check (Age >=18),
Hire_Date date default (current_date),
Designation varchar(100),
Department_ID int,
Location_ID int,
Salary decimal(10,2),
foreign key (Department_ID) references departments(Department_ID),
foreign key (Location_ID) references Location(Location_ID)
);
DROP TABLE IF EXISTS departments;
create table departments(
Department_ID int primary key,
Department_Name varchar(100) not null unique
);
DROP TABLE IF EXISTS Location;
create table  Location(
Location_ID int auto_increment primary key,
Location varchar(30) not null unique
);

alter table employees add column Email varchar(255);
alter table employees modify column Designation varchar(200);
alter table employees drop column Age;
alter table employees
rename column Hire_Date to Date_of_Joining;
alter table departments rename to Departments_Info;
alter table location rename to Locations;
truncate table employees;
drop table employees;
drop database employee;







