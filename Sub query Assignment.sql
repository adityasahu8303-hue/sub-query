create database subquery;
use subquery;

## table first employee
create table employee(emp_id INT PRIMARY KEY,
name VARCHAR(50),
department_id CHAR(20),
salary INT );

Select * from Employee;

Insert into employee(emp_id, name, department_id, salary)
Values(101, "Abhishek", "D01", 62000),
      (102, "Shubham", "D01", 58000),
      (103, "Priya", "D02", 67000),
      (104, "Rohit", "D02", 64000),
      (105, "Neha", "D03", 72000),
      (106, "Aman", "D03", 55000),
      (107, "Ravi", "D04", 60000),
      (108, "Sneha", "D04", 75000),
      (109, "Kiran", "D05", 70000),
      (110, "Tanuja", "D05", 65000);
      
Select * from employee;

## Table second Department...
Create table department(department_id CHAR(20) PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50));

Select * from department;

Insert Into department(department_id, department_name, location)
values ("D01","Sales", "Mumbai"),
       ("D02", "Marketing", "Delhi"),
       ("D03", "Finance", "Pune"),
       ("D04", "HR", "Bengaluru"),
       ("D05", "IT", "Hyderabad");
Select * from department;

## Table third Sales..
Create table Sales(sale_id INT PRIMARY KEY,
emp_id INT,
sale_amount INT,
sale_date DATE);

Select * from Sales;

Insert into Sales(sale_id, emp_id, sale_amount, sale_date)
Value (201, 101, 4500, "2025-01-05"),
      (202, 102, 7800, "2025-01-10"),
      (203, 103, 6700, "2025-01-14"),
      (204, 104, 12000, "2025-01-14"),
      (205, 105, 9800, "2025-02-02"),
      (206, 106, 10500, "2025-02-05"),
      (207, 107, 3200, "2025-02-09"),
      (208, 108, 5100, "2025-02-15"),
      (209, 109, 3900, "2025-02-20"),
      (210, 110, 7200, "2025-03-01");
      
## Q 1. Retrieve the names of employees who earn more than the average salary of all employees.
Select name , salary from employee
where salary > (select AVG(Salary) as avg_salary from employee);



## Find the employees who belong to the department with the highest average salary.

SELECT *
FROM Employee
WHERE Department_ID = (
    SELECT Department_ID
    FROM Employee
    GROUP BY Department_ID
    ORDER BY AVG(Salary) DESC
    LIMIT 1
);

## Q3.List all employees who have made at least one sale.
Select * from employee
where emp_id IN (Select emp_id from sales);
 
 ##Q 4.  Find the employee with the highest sale amount.
 Select * from Sales
 where sale_amount In (Select MAX(Sale_amount) from Sales);
 
 ## Q5.Retrieve the names of employees whose salaries are higher than Shubham’s salary
Select * from employee
where salary > (select salary from employee
where name = "Shubham"); 

## INTERMEDIATE LEVEL
## Q1. Find employees who work in the same department as Abhishek.
Select * from employee
where department_id = (Select Department_id from employee
where name = "Abhishek");

## Q2. List departments that have at least one employee earning more than ₹60,000.
SELECT * FROM department where
department_id  In (select department_id from employee
where salary > 60000);

## Q3.Find the department name of the employee who made the highest sale
Select department_name from department
where department_id = (Select department_id from employee
where emp_id = (select emp_id from sales
where sale_amount = (select MAX(Sale_amount) from sales)));

##Q4.  Retrieve employees who have made sales greater than the average sale amount.
Select emp_id from sales
where sale_amount > (select AVG(sale_amount) from sales);

##Q5. Find the total sales made by employees who earn more than the average salary..
select sum(sale_amount) from sales
where emp_id IN (select emp_id from employee
where salary >  (select AVG(salary) from employee));

## ADVANCED LEVEL 
##Q1. Find employees who have not made any sales.

Select * from employee
where emp_id NOT IN (Select emp_id from sales);

##List departments where the average salary is above ₹55,000
Select department_name  from department
where department_id IN (select department_id from employee
group by department_id
Having Avg(Salary) > 55000);

## Q3. Retrieve department names where the total sales exceed ₹10,000.

SELECT Department_Name
FROM department
WHERE Department_ID IN (
    SELECT e.Department_ID
    FROM Employee e
    JOIN Sales s
    ON e.Emp_ID = s.Emp_ID
    GROUP BY e.Department_ID
    HAVING SUM(s.Sale_Amount) > 10000
);

## Q4. Find the employee who has made the second-highest sale.
Select * from employee
where emp_id  = (select emp_id from sales where 
sale_amount = (select MAX(sale_amount) from sales where sale_amount <
(select MAX(Sale_amount)from sales)));
## OR second method..
SELECT *
FROM Sales
WHERE Sale_Amount = (
    SELECT MAX(Sale_Amount)
    FROM Sales
    WHERE Sale_Amount < (
        SELECT MAX(Sale_Amount)
        FROM Sales
    )
);

## Q5.Retrieve the names of employees whose salary is greater than the highest sale amount recorded
Select * from employee 
where salary > (select MAX(SALE_AMOUNT)FROM SALES);