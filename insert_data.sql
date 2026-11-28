-- INSERT DATA INTO DEPARTMENTS TABLE

insert into departments (department_id, department_name, location) values
(101, 'IT', 'Mumbai'),
(102, 'HR', 'Pune'),
(103, 'Finance', 'Mumbai'),
(104, 'Sales', 'Delhi'),
(105, 'Marketing', 'Bangalore');
    
select * from departments;

-- INSERT DATA INTO EMPLOYEES TABLE

insert into employees
(employee_id, first_name, last_name, gender, hire_date, department_id, job_title, salary)
values
(1, 'Amit', 'Sharma', 'Male', '2022-01-15', 101, 'Software Developer', 65000),
(2, 'Priya', 'Patel', 'Female', '2021-06-20', 102, 'HR Executive', 45000),
(3, 'Rahul', 'Verma', 'Male', '2023-03-10', 101, 'Data Analyst', 55000),
(4, 'Sneha', 'Joshi', 'Female', '2020-11-05', 103, 'Financial Analyst', 60000),
(5, 'Rohit', 'Deshmukh', 'Male', '2022-08-18', 104, 'Sales Executive', 42000),
(6, 'Neha', 'Kulkarni', 'Female', '2021-02-12', 105, 'Marketing Executive', 48000),
(7, 'Vikas', 'Shah', 'Male', '2019-09-25', 101, 'Senior Developer', 85000),
(8, 'Pooja', 'Mehta', 'Female', '2023-07-01', 102, 'HR Manager', 70000),
(9, 'Akash', 'Patil', 'Male', '2022-04-14', 103, 'Accountant', 50000),
(10, 'Anjali', 'Rao', 'Female', '2020-05-30', 104, 'Sales Manager', 75000),
(11, 'Karan', 'Gupta', 'Male', '2023-01-20', 105, 'SEO Specialist', 52000),
(12, 'Meera', 'Nair', 'Female', '2021-10-11', 101, 'Software Developer', 68000),
(13, 'Sahil', 'Khan', 'Male', '2024-02-05', 104, 'Sales Executive', 40000),
(14, 'Riya', 'Singh', 'Female', '2022-12-19', 103, 'Finance Manager', 80000),
(15, 'Arjun', 'More', 'Male', '2024-06-10', 105, 'Content Specialist', 45000);

select * from employees;

-- INSERT DATA INTO ATTENDANCE TABLE

insert into attendance
(attendance_id, employee_id, attendance_date, status)
values
-- 2026-09-01
(1, 1, '2026-09-01', 'present'),
(2, 2, '2026-09-01', 'present'),
(3, 3, '2026-09-01', 'absent'),
(4, 4, '2026-09-01', 'present'),
(5, 5, '2026-09-01', 'present'),
(6, 6, '2026-09-01', 'absent'),
(7, 7, '2026-09-01', 'present'),
(8, 8, '2026-09-01', 'present'),
(9, 9, '2026-09-01', 'present'),
(10, 10, '2026-09-01', 'absent'),
(11, 11, '2026-09-01', 'present'),
(12, 12, '2026-09-01', 'present'),
(13, 13, '2026-09-01', 'absent'),
(14, 14, '2026-09-01', 'present'),
(15, 15, '2026-09-01', 'present'),

-- 2026-09-02
(16, 1, '2026-09-02', 'present'),
(17, 2, '2026-09-02', 'present'),
(18, 3, '2026-09-02', 'present'),
(19, 4, '2026-09-02', 'present'),
(20, 5, '2026-09-02', 'absent'),
(21, 6, '2026-09-02', 'present'),
(22, 7, '2026-09-02', 'present'),
(23, 8, '2026-09-02', 'present'),
(24, 9, '2026-09-02', 'present'),
(25, 10, '2026-09-02', 'present'),
(26, 11, '2026-09-02', 'absent'),
(27, 12, '2026-09-02', 'present'),
(28, 13, '2026-09-02', 'present'),
(29, 14, '2026-09-02', 'present'),
(30, 15, '2026-09-02', 'present'),

-- 2026-09-03
(31, 1, '2026-09-03', 'present'),
(32, 2, '2026-09-03', 'absent'),
(33, 3, '2026-09-03', 'present'),
(34, 4, '2026-09-03', 'present'),
(35, 5, '2026-09-03', 'present'),
(36, 6, '2026-09-03', 'present'),
(37, 7, '2026-09-03', 'present'),
(38, 8, '2026-09-03', 'present'),
(39, 9, '2026-09-03', 'absent'),
(40, 10, '2026-09-03', 'present'),
(41, 11, '2026-09-03', 'present'),
(42, 12, '2026-09-03', 'present'),
(43, 13, '2026-09-03', 'present'),
(44, 14, '2026-09-03', 'absent'),
(45, 15, '2026-09-03', 'present'),

-- 2026-09-04
(46, 1, '2026-09-04', 'absent'),
(47, 2, '2026-09-04', 'present'),
(48, 3, '2026-09-04', 'present'),
(49, 4, '2026-09-04', 'present'),
(50, 5, '2026-09-04', 'present'),
(51, 6, '2026-09-04', 'present'),
(52, 7, '2026-09-04', 'present'),
(53, 8, '2026-09-04', 'absent'),
(54, 9, '2026-09-04', 'present'),
(55, 10, '2026-09-04', 'present'),
(56, 11, '2026-09-04', 'present'),
(57, 12, '2026-09-04', 'present'),
(58, 13, '2026-09-04', 'present'),
(59, 14, '2026-09-04', 'present'),
(60, 15, '2026-09-04', 'absent'),

-- 2026-09-07
(61, 1, '2026-09-07', 'present'),
(62, 2, '2026-09-07', 'present'),
(63, 3, '2026-09-07', 'absent'),
(64, 4, '2026-09-07', 'present'),
(65, 5, '2026-09-07', 'present'),
(66, 6, '2026-09-07', 'absent'),
(67, 7, '2026-09-07', 'present'),
(68, 8, '2026-09-07', 'present'),
(69, 9, '2026-09-07', 'present'),
(70, 10, '2026-09-07', 'absent'),
(71, 11, '2026-09-07', 'present'),
(72, 12, '2026-09-07', 'present'),
(73, 13, '2026-09-07', 'absent'),
(74, 14, '2026-09-07', 'present'),
(75, 15, '2026-09-07', 'present');

select * from attendance;



