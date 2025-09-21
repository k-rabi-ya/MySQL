-- Data Cleaning

SELECT *
FROM layoffs;

-- Steps
-- 1. Remove Duplicates
-- 2. Standardize the Data
-- 3. Null Values or blank values
-- 4. Remove Any Columns

CREATE TABLE layoffs_staging
LIKE layoffs;

SELECT *
FROM layoffs_staging;

INSERT LAYOFFS_STAGING
SELECT *
FROM layoffs;

SELECT *,
row_number() OVER(
PARTITION BY company,industry,total_laid_off,percentage_laid_off, `date`) AS ROW_NUM
FROM layoffs_staging;

WITH duplicate_cte as
(
SELECT *,
row_number() OVER(
PARTITION BY company, location,
industry, total_laid_off, percentage_laid_off, `date`, stage
, country, funds_raised_millions) AS ROW_NUM
FROM layoffs_staging
)
SELECT *
FROM duplicate_cte
where ROW_NUM >1;

SELECT *
FROM layoffs
WHERE COMPANY= 'Casper';


WITH duplicate_cte as
(
SELECT *,
row_number() OVER(
PARTITION BY company, location,
industry, total_laid_off, percentage_laid_off, `date`, stage
, country, funds_raised_millions) AS ROW_NUM
FROM layoffs_staging
)
delete
FROM duplicate_cte
where ROW_NUM >1;


CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT *
FROM layoffs_staging2;

insert into layoffs_staging2
with CTE_01 as(
SELECT *,
row_number() OVER(
PARTITION BY company, location,
industry, total_laid_off, percentage_laid_off, `date`, stage
, country, funds_raised_millions) AS ROW_NUM
FROM layoffs_staging
)
SELECT * from CTE_01
where ROW_NUM = 1;

SET SQL_SAFE_UPDATES = 0;

delete
FROM layoffs_staging2
where row_num <> 1;

select *
FROM layoffs_staging2;

-- Standardizing Data
select company, trim(company) 
from layoffs_staging2