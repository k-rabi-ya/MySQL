-- Joins

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

-- Inner join
-- can use join or inner join
SELECT dem.employee_id,age, occupation
FROM employee_demographics as dem
inner join employee_salary sal
	on dem.employee_id = sal.employee_id
;

-- Outer Joins
-- can use left join, left outer join
SELECT *
FROM employee_demographics as dem
left join employee_salary sal
	on dem.employee_id = sal.employee_id
;
SELECT *
FROM employee_demographics as dem
right join employee_salary sal
	on dem.employee_id = sal.employee_id
;

-- Self Join
-- tie table to itself
select emp1.employee_id as emp_santa,
emp1.first_name as first_name_santa,
emp1.last_name as last_name_santa,
emp2.employee_id as emp_santa,
emp2.first_name as first_name_santa,
emp2.last_name as last_name_santa
from employee_salary emp1
join employee_salary emp2
	on emp1.employee_id+1 = emp2.employee_id
;

-- Joining Multiple Tables Together

SELECT *
FROM employee_demographics as dem
inner join employee_salary sal
	on dem.employee_id = sal.employee_id
inner join parks_departments pd
	on sal.dept_id= pd.department_id
;
select *
from parks_departments