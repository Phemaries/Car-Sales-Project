-- Price per Brand 
SELECT m.brand_name, ROUND(AVG(p.entry_level_price), 2) AS average_price
FROM PRICE p
INNER JOIN carmodel m on m.model_id = p.model_id
GROUP BY m.brand_name
ORDER BY average_price DESC;

-- Price per Model 
SELECT m.model_name, ROUND(AVG(p.entry_level_price), 2) AS average_price
FROM PRICE p
INNER JOIN carmodel m on m.model_id = p.model_id
GROUP BY m.model_name
ORDER BY average_price DESC;

-- Price per Brand, Model 
SELECT m.brand_name, m.model_name, ROUND(AVG(p.entry_level_price), 2) AS average_price
FROM PRICE p
INNER JOIN carmodel m on m.model_id = p.model_id
GROUP BY  m.brand_name, m.model_name
ORDER BY average_price DESC;


-- Profit per Brand 
WITH model_averages AS (
    SELECT 
        p.model_id,
        AVG(p.entry_level_price) AS avg_price,
        AVG(a.adv_price) AS avg_adv_price
    FROM carmodel m
    LEFT JOIN price p ON p.model_id = m.model_id
    LEFT JOIN advertisement a ON a.model_id = m.model_id
    GROUP BY p.model_id
)
SELECT 
    m.brand_name,
    ROUND(AVG(ma.avg_price), 2) AS average_selling_price,
    ROUND(AVG(ma.avg_adv_price), 2) AS advert_price,
    ROUND(AVG(ma.avg_price - ma.avg_adv_price), 2) AS average_profit
FROM model_averages ma
JOIN carmodel m ON ma.model_id = m.model_id
GROUP BY m.brand_name
ORDER BY average_profit DESC;



-- Profit per Model 
WITH price_avg AS (
  SELECT model_id,
         AVG(entry_level_price) AS avg_price
  FROM PRICE
  GROUP BY model_id
),
adv_avg AS (
  SELECT model_id,
         AVG(adv_price) AS avg_adv_price
  FROM advertisement
  GROUP BY model_id
)
SELECT
  m.model_name,
  ROUND(AVG(pa.avg_price), 2)       AS average_selling_price,
  ROUND(AVG(aa.avg_adv_price), 2)   AS advert_price,
  ROUND(AVG(pa.avg_price - aa.avg_adv_price), 2) AS average_profit
FROM carmodel m
LEFT JOIN price_avg pa ON m.model_id = pa.model_id
LEFT JOIN adv_avg  aa ON m.model_id = aa.model_id
GROUP BY m.model_name
ORDER BY average_profit DESC;
