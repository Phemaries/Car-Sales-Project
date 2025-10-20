-- Total Car Sales 
SELECT COUNT(*) AS TOTAL_SALES 
FROM SALES; 

-- Car Sales Per Year 
SELECT year, COUNT(*) AS SalesCount 
FROM SALES
GROUP BY year
ORDER BY year;

-- Sales by Brand 
SELECT m.brand_name, COUNT(*) AS SalesCount
FROM SALES s
INNER JOIN carmodel m on m.model_id = s.model_id
GROUP BY m.brand_name
ORDER BY SalesCount DESC;

-- Sales by Model 
SELECT m.model_name, COUNT(*) AS SalesCount
FROM SALES s
INNER JOIN carmodel m on m.model_id = s.model_id
GROUP BY m.model_name
ORDER BY SalesCount DESC;

-- Sales by Brand, Model 
SELECT m.brand_name AS brand, m.model_name AS model, COUNT(*) AS SalesCount
FROM SALES s
INNER JOIN carmodel m on m.model_id = s.model_id
GROUP BY m.brand_name, m.model_name
ORDER BY SalesCount DESC;