-- Body Type Advertised the Most 
SELECT body_type, COUNT(*) as type_count
FROM advertisement
GROUP BY body_type
ORDER BY type_count DESC;

-- fuel Type Advertised the Most 
SELECT fuel_type, COUNT(*) as type_count
FROM advertisement
GROUP BY fuel_type
ORDER BY type_count DESC;

-- Used Type Advertised the Most 
SELECT used_new, COUNT(*) as type_count
FROM advertisement
GROUP BY used_new
ORDER BY type_count DESC;

-- DATE Advertised the Most 
-- SELECT EXTRACT(YEAR FROM adv_date::date) AS adv_year, 
SELECT adv_year, 
COUNT(*) as type_count
FROM advertisement
GROUP BY adv_year
ORDER BY type_count DESC;

-- Brand Advertised the Most 
SELECT m.brand_name, COUNT(*) AS advert_count
FROM advertisement a 
INNER JOIN carmodel m on m.model_id = a.model_id
GROUP BY brand_name
ORDER BY advert_count DESC;

-- Model Advertised the Most 
SELECT m.model_name, COUNT(*) AS advert_count
FROM advertisement a 
INNER JOIN carmodel m on m.model_id = a.model_id
GROUP BY model_name
ORDER BY advert_count DESC;

-- Monthly Advertisement
SELECT m.brand_name, m.model_name, 
EXTRACT(YEAR FROM adv_date::date) AS adv_year, 
EXTRACT(MONTH FROM adv_date::date) AS adv_month, 
COUNT(*) as type_count
FROM advertisement a
INNER JOIN carmodel m on m.model_id = a.model_id
GROUP BY adv_date, brand_name, model_name
ORDER BY type_count DESC;