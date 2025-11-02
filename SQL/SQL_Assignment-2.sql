drop database if exists Employee;
create database Employee;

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
Department_ID int auto_increment key,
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
insert into departments (Department_ID, Department_Name) Values 
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

INSERT INTO location (location) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

select * from employees;
select distinct salary from employees;
select Age as Employee_Age from employees;
select Salary as Employee_Salary from employees;
select * from employees where salary > 50000 AND Hire_Date <'2016-01-01';
select * from  employees where designation is Null;
update employees set designation = 'Data Scientist' where Designation is Null;
select * from employees order by Department_ID ASC, Salary desc;
select * from employees where year(Hire_Date) = 2018 order by Hire_Date ASC Limit 5;
select sum(Salary) As Total_Salary from employees 
where Department_ID = (select Department_ID from departments where Department_Name = 'Finance');
select min(Age) as Min_Age from employees;
SELECT LOCATION, MAX(SALARY) AS MAX_SALARY
 FROM EMPLOYEES AS E
 LEFT JOIN LOCATION AS L ON E.LOCATION_ID = L.LOCATION_ID
 GROUP BY LOCATION;
 
 select Designation,
 AVG(Salary) AS  Avg_Salary
 from employees
 where designation like '%Analyst%'
 group by designation;
 
 select D.Department_ID, D.Department_Name,
 count(*) As Employee_Count
 From departments As D
 Left join Employees As E
 ON D.Department_ID = E.Department_ID
 Group by D.Department_ID, D.Department_Name
 Having Count(*) < 3;
 
 SELECT L.LOCATION_ID, L.LOCATION, AVG(E.AGE) AS AVG_AGE
 FROM EMPLOYEES AS E
 LEFT JOIN LOCATION AS L ON E.LOCATION_ID = L.LOCATION_ID
 WHERE GENDER = 'F'
 GROUP BY L.LOCATION_ID, L.LOCATION
 HAVING AVG(E.AGE) < 30;
 
 select E.Employee_Name, E.Designation, D.Department_Name
 From employees As E
 Inner Join departments As D
 ON E.Department_ID = D.Department_ID;
 
SELECT D.Department_ID, D.Department_Name,
Count(E.Employee_ID) As Total_Employees
From departments As D
Left Join employees as E
ON D.Department_ID = E.Department_ID
Group by D.Department_ID, D.Department_Name;


SELECT L.Location_ID, L.Location, E.Employee_Name
From employees As E
Right Join Location As L
On E.Location_ID = l.Location_ID;
 
 
 select * from departments;

select * from location;






