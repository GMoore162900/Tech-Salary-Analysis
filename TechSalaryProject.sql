-- Query for average and max salary by company size
SELECT 
    company_size,
    AVG(salary_in_usd) AS avg_salary_usd,
    COUNT(*) AS employee_count
FROM dbo.tech_salary
WHERE company_size IS NOT NULL
GROUP BY company_size
ORDER BY avg_salary_usd DESC;

-- Query for average salary by company location
SELECT 
    company_location,
    AVG(salary_in_usd) AS avg_salary_usd,
    COUNT(*) AS employee_count
FROM dbo.tech_salary
WHERE company_location IS NOT NULL
GROUP BY company_location
ORDER BY avg_salary_usd DESC;

-- Query for average salary by job title and experience level
SELECT 
    job_title,
    experience_level,
    AVG(salary_in_usd) AS avg_salary_usd,
    COUNT(*) AS employee_count
FROM dbo.tech_salary
WHERE job_title IS NOT NULL 
    AND experience_level IS NOT NULL
GROUP BY job_title, experience_level
ORDER BY avg_salary_usd DESC;

-- Query for overall cost of living and purchasing power ranking by country
SELECT 
    Country,
    [Cost of Living Index],
    [Rent Index],
    [Local Purchasing Power Index],
    RANK() OVER (ORDER BY [Cost of Living Index] DESC) AS CostOfLivingRank,
    RANK() OVER (ORDER BY [Rent Index] DESC) AS RentRank,
    RANK() OVER (ORDER BY [Local Purchasing Power Index] DESC) AS PurchasingPowerRank,
    ROUND(
        (RANK() OVER (ORDER BY [Cost of Living Index] DESC) +
         RANK() OVER (ORDER BY [Rent Index] DESC) +
         RANK() OVER (ORDER BY [Local Purchasing Power Index] DESC)) / 3.0, 2
    ) AS OverallRank
FROM [dbo].[country_inflation]
WHERE Country IS NOT NULL
ORDER BY OverallRank ASC;