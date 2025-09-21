-- String Functions

select length('sky');

select first_name, length(first_name)
from employee_demographics
order by 2
;

select upper('sky');
select lower('Sky');

select first_name, UPPER(first_name)
from employee_demographics;

-- TRIM
SELECT TRIM('          SKY         '); -- LTRIM, RTRIM
-- SUBSTRING, L R
SELECT first_name, 
left(first_name, 4), 
right(first_name, 4),
substring(first_name,3,2), 
-- 3,2 position at start, how many char
birth_date,
substring(birth_date,6,2) as birth_month
from employee_demographics;

-- Replace, Locate, Concat
select first_name, replace(first_name, 'a', 'z')
from employee_demographics;

select locate('x','alex');
select first_name, locate('an',first_name)
from employee_demographics;

select first_name, last_name,
concat(first_name,' ',last_name) as full_name
from employee_demographics;