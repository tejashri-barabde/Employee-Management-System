-- DATABASE CREATION

create database employee_management;
use employee_management;

-- DEPARTMENT TABLE

create table departments (
	department_id int primary key,
	department_name varchar(50) not null unique,
	location varchar(50)
);

-- EMPLOYEE TABLE

create table employees (
    employee_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    gender varchar (10),
    hire_date date not null,
    department_id int not null,
    job_title varchar(50),
    salary decimal(10,2) check (salary>0),

    constraint fk_employee_department
    foreign key (department_id)
    references departments(department_id)
);

-- ATTENDANCE TABLE

create table attendance (
    attendance_id int primary key,
    employee_id int not null,
    attendance_date date not null,
    status varchar(20) check (status in ('present', 'absent')),

    constraint fk_attendance_employee
    foreign key (employee_id)
    references employees(employee_id)
);
