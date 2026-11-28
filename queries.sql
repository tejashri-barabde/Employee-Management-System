-- BASIC SELECT QUERIES

-- Display all employee records.
select * from employees;

-- Display employee first name, last name and salary.
select first_name, last_name, salary
from employees;

-- Display all department records.
select * from departments;

-- Display all unique department IDs from employees.
select distinct department_id
from employees;

-- Display employee names using CONCAT.
select concat(first_name, ' ', last_name) as employee_name
from employees;

-- WHERE CONDITIONS

-- Display employees whose salary is greater than 60000.
select *
from employees
where salary > 60000;

-- Display employees belonging to the IT department.
select *
from employees
where department_id = 101;

-- Display employees hired after 2022-01-01.
select *
from employees
where hire_date > '2022-01-01';

-- Display employees whose salary is between 50000 and 70000.
select *
from employees
where salary between 50000 and 70000;

-- Display all female employees.
select *
from employees
where gender = 'Female';

-- Display employees whose job title contains Developer.
select *
from employees
where job_title like '%Developer%';

-- Display employees who belong to IT or HR departments.
select *
from employees
where department_id in (101, 102);

-- Display employees whose salary is not equal to 50000.
select *
from employees
where salary <> 50000;

-- ORDER BY AND LIMIT

-- Display all employees in ascending order of salary.
select *
from employees
order by salary asc;

-- Display all employees in descending order of salary.
select *
from employees
order by salary desc;

-- Display the top 3 highest-paid employees.
select *
from employees
order by salary desc
limit 3;

-- Display the 3 lowest-paid employees.
select *
from employees
order by salary asc
limit 3;

-- Display the 5 most recently hired employees.
select *
from employees
order by hire_date desc
limit 5;

-- Display employees sorted by department ID and then by salary in descending order.
select *
from employees
order by department_id asc, salary desc;

-- AGGREGATE FUNCTIONS

-- Count the total number of employees.
select count(*) as total_employees
from employees;

-- Calculate the average salary of all employees.
select avg(salary) as average_salary
from employees;

-- Find the highest salary.
select max(salary) as highest_salary
from employees;

-- Find the lowest salary.
select min(salary) as lowest_salary
from employees;

-- Calculate the total salary paid to all employees.
select sum(salary) as total_salary
from employees;

-- Count the number of male and female employees.
select gender, count(*) as total_employees
from employees
group by gender;

-- GROUP BY AND HAVING

-- Count the number of employees in each department.
select department_id, count(*) as total_employees
from employees
group by department_id;

-- Calculate the average salary in each department.
select department_id, avg(salary) as average_salary
from employees
group by department_id;

-- Find the maximum salary in each department.
select department_id, max(salary) as highest_salary
from employees
group by department_id;

-- Calculate the total salary paid by each department.
select department_id, sum(salary) as total_salary
from employees
group by department_id;

-- Display departments having more than 2 employees.
select department_id, count(*) as total_employees
from employees
group by department_id
having count(*) > 2;

-- Display departments where the average salary is greater than 60000.
select department_id, avg(salary) as average_salary
from employees
group by department_id
having avg(salary) > 60000;

-- Count employees in each department based on gender.
select department_id, gender, count(*) as total_employees
from employees
group by department_id, gender;

-- SECTION 6: JOINS

-- Display employee names along with their department names.
select e.first_name, e.last_name, d.department_name
from employees e
inner join departments d
on e.department_id = d.department_id;

-- Display employee names, department names and locations.
select e.first_name, e.last_name, d.department_name, d.location
from employees e
inner join departments d
on e.department_id = d.department_id;

-- Display employee details along with their department information.
select e.*, d.department_name, d.location
from employees e
inner join departments d
on e.department_id = d.department_id;

-- Display department names and the total number of employees in each department.
select d.department_name, count(e.employee_id) as total_employees
from departments d
left join employees e
on d.department_id = e.department_id
group by  d.department_name;

-- Display employees working in Mumbai locations.
select e.first_name, e.last_name, d.department_name, d.location
from employees e
inner join departments d
on e.department_id = d.department_id
where d.location = 'Mumbai';

-- Display employees whose department name is IT.
select e.first_name, e.last_name, e.job_title, d.department_name
from employees e
inner join departments d
on e.department_id = d.department_id
where d.department_name = 'IT';


-- SUBQUERIES

-- Display employees earning more than the overall average salary.
select *
from employees
where salary > ( 
			select avg(salary) 
            from employees);

-- Display the employee receiving the highest salary.
select *
from employees
where salary = (
    select max(salary)
    from employees
);

-- Display employees receiving the lowest salary.
select *
from employees
where salary = (
    select min(salary)
    from employees
);

-- Display employees working in the IT department.
select *
from employees
where department_id = (
    select department_id
    from departments
    where department_name = 'IT'
);

-- Display employees earning more than the average salary of their department.
select *
from employees e
where salary > (
    select avg(salary)
    from employees
    where department_id = e.department_id
);

-- Display the second-highest distinct salary.
select max(salary) as second_highest_salary
from employees
where salary < (
    select max(salary)
    from employees
);

-- CASE STATEMENTS

-- Categorize employees based on their salary.
-- Above 70000 = High, 50000 to 70000 = Medium, Below 50000 = Low.

select first_name,last_name,salary,
case
        when salary > 70000 then 'High'
        when salary >= 50000 then 'Medium'
        else 'Low'
    end as salary_category
from employees;

-- Classify employees based on their experience.
-- More than 4 years = Experienced, Otherwise = Fresher.
select first_name,last_name,hire_date,
case
	when hire_date <='2022-11-21' then 'Experienced'
    else 'Fresher'
end as emp_category
from employees;

-- Display department names instead of department IDs.
select
    first_name,
    last_name,
    case
        when department_id = 101 then 'IT'
        when department_id = 102 then 'HR'
        when department_id = 103 then 'Finance'
        when department_id = 104 then 'Sales'
        when department_id = 105 then 'Marketing'
        else 'Unknown'
    end as department_name
from employees;

-- CTE

-- Display employees earning more than the average salary.
with avg_salary as (
    select avg(salary) as average_salary
    from employees
) 
select *
from employees
where salary > (select average_salary from avg_salary);

-- Calculate the average salary of each department.
with department_salary as (
    select department_id, avg(salary) as average_salary
    from employees
    group by department_id
)
select *
from department_salary;

-- Display employees earning more than their department's average salary.
with department_salary as (
    select department_id, avg(salary) as average_salary
    from employees
    group by department_id
)
select e.first_name, e.last_name, e.department_id, e.salary,
       ds.average_salary
from employees e
join department_salary ds
on e.department_id = ds.department_id
where e.salary > ds.average_salary;

-- Find departments having more than 2 employees.
with department_count as (
    select department_id, count(*) as total_employees
    from employees
    group by department_id
)
select *
from department_count
where total_employees > 2;

-- Find the top 3 highest-paid employees using a CTE.
with ranked_employees as (
    select *,
           dense_rank() over (order by salary desc) as salary_rank
    from employees
)
select *
from ranked_employees
where salary_rank <= 3;

-- SECTION 10: WINDOW FUNCTIONS

-- Assign a row number to each employee based on salary (highest first).
select
    employee_id,
    first_name,
    last_name,
    salary,
    row_number() over (order by salary desc) as row_num
from employees;


-- Rank employees based on salary.
select
    employee_id,
    first_name,
    last_name,
    salary,
    rank() over (order by salary desc) as salary_rank
from employees;

-- Find the dense rank of employees based on salary.
select employee_id,first_name,last_name,salary,
dense_rank() over(order by salary desc) as salary_rank
from employees;

-- Rank employees within each department based on salary.

select
    employee_id,
    first_name,
    last_name,
    department_id,
    salary,
    rank() over (
        partition by department_id
        order by salary desc
    ) as department_rank
from employees;

-- Calculate the average salary of each department without grouping rows.
select
    employee_id,
    first_name,
    last_name,
    department_id,
    salary,
    avg(salary) over (partition by department_id) as department_avg_salary
from employees;

-- Display each employee's salary and the difference from the overall average salary.
select
    employee_id,
    first_name,
    last_name,
    salary,
    salary - avg(salary) over () as salary_difference
from employees;

-- Find the highest-paid employee in each department.
with ranked_employees as (
    select *,
           row_number() over (
               partition by department_id
               order by salary desc
           ) as salary_rank
    from employees
)
select *
from ranked_employees
where salary_rank = 1;

-- ATTENDANCE ANALYSIS

-- Display all attendance records.
select *
from attendance;

-- Display employee names along with their attendance date and status.
select
    e.first_name,
    e.last_name,
    a.attendance_date,
    a.status
from employees e
join attendance a
on e.employee_id = a.employee_id;

-- Count present and absent employees for each date.
select
    attendance_date,
    status,
    count(*) as total_employees
from attendance
group by attendance_date, status
order by attendance_date;

-- Count total present days for each employee.
select
    employee_id,
    count(*) as present_days
from attendance
where status = 'present'
group by employee_id;

-- Display employees who were absent on 2026-09-01.
select e.first_name, e.last_name, a.attendance_date
from employees e
join attendance a
on e.employee_id = a.employee_id
where a.attendance_date = '2026-09-01'
and a.status = 'absent';
