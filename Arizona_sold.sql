SELECT 
type AS property_type,
COUNT(*) AS total_properties_sold,
ROUND(AVG(LastSoldPrice),2)AS avg_sold_price,
ROUND(MAX(LastSoldPrice),2) AS max_sold_price,
ROUND(AVG(year_built),0)AS avg_year_built,
ROUND
COUNT(CASE WHEN LastSoldPrice>=1000000.0 THEN 1 END)*100.0/COUNT(*)
2
)AS pct_million_dollar_homes
FROM `idyllic-ethos-445920-h5.Arizona_real_estate.sold_in_Arizona`
WHERE 
type IS NOT NULL
AND LastSoldPrice IS NOT NULL
GROUP BY 
property_type
ORDER BY 
total_properties_sold DESC; LIMIT 1000