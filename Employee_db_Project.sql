-- Create database for employees
CREATE DATABASE employees_db;

-- Using db employees
USE employees_db;

-- Create Department table
Create table department(
department_id int primary key auto_increment,
department_name varchar(100) not null,
location varchar(100));

-- Create Employees table
Create table employees (
employee_id int primary key auto_increment,
`first name` varchar(50) not null,
`last name` varbinary(50),
email varchar(100) not null unique,
phone varchar(20),
hire_date date,
job_title varchar(100),
dept_id int,
foreign key (dept_id) references Department (department_id)
);

-- Create Project table
Create table project (
project_id int primary key auto_increment,
project_name varchar (50) not null,
description text,
start_date date,
end_date date,
dept_id int,
foreign key (dept_id) references department (department_id)
);

-- Create Timesheet table
Create table timesheet (
timesheet_id int primary key auto_increment,
employee_id int,
project_id int,
work_date date,
hours_worked decimal (5,2),
FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
FOREIGN KEY (project_id) REFERENCES project(project_id)
);

-- Department
Insert into department (department_name, location)
values ("IT", "Mumbai"),
("HR", "Delhi"),
("Finance", "Bangalore"),
("Sales", "Hyderabad"),
("Marketing", "Pune"),
("Operations", "Chennai"),
("Legal", "Kolkata"),
("Research", "Ahmedabad"),
("Admin", "Jaipur");

Select * from department; 
Describe department; 

-- Employees
Select * from employees;
Describe employees;

INSERT INTO employees (`first name`, `last name`, email, phone, hire_date, job_title, dept_id) 
VALUES ('John', 'Doe', 'john@example.com', '9876543210', '2021-01-10', 'Developer', 1),
('Jane', 'Smith', 'jane@example.com', '9123456789', '2022-02-15', 'HR Executive', 2),
('Amit', 'Shah', 'amit@example.com', '9988776655', '2020-03-12', 'Finance Manager', 3),
('Priya', 'Rao', 'priya@example.com', '9876567890', '2019-06-21', 'Sales Lead', 4),
('Rahul', 'Mehra', 'rahul@example.com', '9998877665', '2018-08-30', 'Marketing Analyst', 5),
('Sneha', 'Kapoor', 'sneha@example.com', '9811223344', '2021-04-17', 'Operations Head', 6),
('Karan', 'Malhotra', 'karan@example.com', '9001122334', '2020-07-01', 'Legal Advisor', 7),
('Neha', 'Verma', 'neha@example.com', '9321123456', '2017-11-11', 'Research Analyst', 8),
('Anil', 'Kumar', 'anil@example.com', '9877604321', '2022-05-05', 'Admin Officer', 9),
('Divya', 'Singh', 'divya@example.com', '9911223344', '2023-01-01', 'Support Staff', 10);

-- Projects
Describe project;
Select * from project;

Insert into project (project_name, description, start_date, end_date, dept_id)
values ('Website Redesign', 'Complete overhaul of company website', '2024-01-10', '2024-04-30', 1),
('Recruitment Drive', 'Hiring new candidates for sales and tech teams', '2024-02-01', '2024-03-15', 2),
('Cloud Migration', 'Migrating infrastructure to AWS cloud', '2024-03-05', '2024-07-20', 1),
('Annual Audit', 'Year-end financial and operational audit', '2024-01-20', '2024-02-25', 4),
('CRM System', 'Develop and deploy CRM for customer management', '2024-05-01', '2024-08-31', 1),
('Employee Training', 'Soft skills and technical workshops', '2024-06-10', '2024-07-15', 3),
('Product Launch', 'Launch of new tech product in market', '2024-07-01', '2024-09-30', 5),
('Mobile App Development', 'Create app for online services', '2024-02-15', '2024-06-10', 1),
('Cybersecurity Upgrade', 'Upgrade systems to prevent security threats', '2024-04-01', '2024-06-30', 1),
('Marketing Campaign', 'Digital ads and social media outreach', '2024-03-01', '2024-05-15', 5);

-- Timesheet
Select * from timesheet;
Describe timesheet;

Insert into timesheet (employee_id, project_id, work_date, hours_worked)
values (1, 1, '2023-07-01', 8.50),
(2, 2, '2023-07-02', 7.75),
(3, 3, '2023-07-03', 9.00),
(4, 4, '2023-07-04', 6.50),
(5, 5, '2023-07-05', 7.00),
(6, 6, '2023-07-06', 8.25),
(7, 7, '2023-07-07', 8.00),
(8, 8, '2023-07-08', 7.25),
(9, 9, '2023-07-09', 6.75),
(10, 10, '2023-07-10', 8.00);

-- Performing Joins

-- 1. Find out the names of the dept in whcih each employee is working. Return id of employee, name of the emp & department name in the output.
select employees.employee_id, concat(`first name`," ",`last name`) as Emp_name, Department.department_name
from employees
Join Department 
On employees.dept_id = Department.department_id;

alter table employees
modify `last name` varchar(50);

-- 2. Which department is working on what project?
Select * from project;
select* from department;
Select project_name, description, department_name 
from project 
Inner join department
On project.dept_id = department.department_id;

-- 3. How many employees are working in each department?
Select * from employees;
Select * from department;

-- Left Join
Select t1.department_name as Dept, count(t2.employee_id) as emp_count
from department as t1
left join employees as t2
On t1.department_id = t2.dept_id
Group by t1.department_name;

-- Right join
Select t1.department_name as Dept, count(t2.employee_id) as emp_count
from employees as t2
right join department as t1
On t1.department_id = t2.dept_id
Group by t1.department_name;

-- 4. Find the name of the employees working in HR department?
select * from employees;
select * from department;
Select E.dept_id,`first name`,`last name`
from employees as E 
inner join department as D
On E.dept_id = D.department_id
where department_name = "HR";

-- 5. Retrive timesheet entries with employees names and project names
Select * from timesheet;
select * from project;
Select * from employees;
select t1.*,t2.`first name`,t2.`last name`,t3.project_name as project
from timesheet as t1
inner join employees as t2
on t1.employee_id = t2.dept_id
inner join project as t3
on t1.project_id = t3.project_id;

-- 6. Retrieve all projects with the names of employees working on them, if available.
select * from project;
select * from employees;
select * from timesheet;
Select distinct P.project_name as project,concat(`first name`," ",`last name`) as employee
from project as P
left join timesheet as T
on P.project_id = T.project_id
left join employees as E
on E.employee_id = T.employee_id;

-- 7. Retrive the total hours each employee has worked on all projects.
Select * from timesheet;
Select concat(E.`first name`," ",E.`last name`) as employee_name, D.department_name, sum(T.hours_worked) as total_hours_worked
from project as P
left join timesheet as T
on P.project_id = T.project_id
left join employees as E
on E.employee_id = T.employee_id
LEFT JOIN department AS D 
ON D.department_id = E.dept_id
group by E.`first name`, E.`last name`, D.department_name;

-- 8. Show all projects and their corresponding departments
select * from project;
select P.project_name, P.description, D.department_name
from project as P
inner join department as D
on P.dept_id = D.department_id;

-- 9. Find employees who haven’t been assigned to any department.
Select * from employees;
select * from department;
select concat(e.`first name`,e.`last name`) as full_name
from employees as e
left join department as d
on e.dept_id = d.department_id
where d.department_id is null;

-- 10. List projects along with the number of distinct employees who worked on them.
select * from project;
select * from timesheet;
select P.project_name, P.project_id, count(distinct T.employee_id) as employee_count
from project as P
left join timesheet as T
on P.project_id = T.project_id
group by P.project_id, P.project_name;

-- 11.Find employees who have worked more than 5 hours total across all projects.
select * from employees;
select E.employee_id, concat(E.`first name`," ",E.`last name`) as employee_name, sum(T.hours_worked) as total_hours_worked
from employees as E
inner join timesheet as T
on E.employee_id = T.employee_id
group by E.employee_id, E.`first name`, E.`last name`
having total_hours_worked > 5;

-- 12.Find the top 3 employees who have logged the most hours.
select E.employee_id, concat(E.`first name`," ",E.`last name`) as employee_name, sum(T.hours_worked) as total_hours_worked
from employees as E
join timesheet as T
on E.employee_id = T.employee_id
group by E.`first name`, E.`last name`, E.employee_id
order by total_hours_worked desc
limit 3;

-- 13.Retrieve the average hours worked per project for each department.
select avg(T.hours_worked) as average_hours_worked, P.project_name, D.department_name
from department as D
inner join project as P 
on D.department_id = P.dept_id
inner join timesheet as T	
on P.project_id = T.project_id
group by P.project_name, D.department_name ;

-- 14.Retrieve the total hours worked on each project.
select sum(T.hours_worked) as Total_hours_worked, P.project_name, P.project_id
from project as P
inner join timesheet as T
on P.project_id = T.project_id
group by P.project_name, P.project_id;

-- Create views

-- Employee Department view
CREATE VIEW emp_dept_view AS (
SELECT concat(e.`first name`," ",e.`last name`),d.department_name
FROM employees e
JOIN department d 
ON e.dept_id = d.department_id);

select * from emp_dept_view;

-- Employee Project Timesheet view
CREATE VIEW emp_project_hours_view AS (
SELECT concat(e.`first name`," ",e.`last name`),p.project_name,t.hours_worked
FROM timesheet t
JOIN employees e 
ON t.employee_id = e.employee_id
JOIN project p 
ON t.project_id = p.project_id);

select * from emp_project_hours_view;
































