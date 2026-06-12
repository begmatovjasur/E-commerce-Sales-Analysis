SELECT * FROM bookings.mens_perfume
LIMIT 100;

ALTER TABLE mens_perfume 
DROP COLUMN "pricewithcurrency",
DROP COLUMN "availabletext";

UPDATE mens_perfume 
SET sold = 0 
WHERE sold IS NULL;

SELECT brand, title, COUNT(*) 
FROM mens_perfume 
GROUP BY brand, title 
HAVING COUNT(*) > 1;

SELECT brand, title, price 
FROM mens_perfume 
ORDER BY price DESC 
LIMIT 5;

SELECT brand, SUM(price * sold) AS jami_daromad_usd
FROM mens_perfume 
GROUP BY brand 
ORDER BY jami_daromad_usd DESC 
LIMIT 10;

SELECT brand, SUM(sold) AS jami_sotilgan_dona
FROM mens_perfume 
GROUP BY brand 
ORDER BY jami_sotilgan_dona DESC 
LIMIT 10;

WITH ReytingJadvali AS (
    SELECT 
        brand, 
        title, 
        price,
        DENSE_RANK() OVER (PARTITION BY brand ORDER BY price DESC) AS qimmatlik_reytingi
    FROM mens_perfume
    WHERE brand IS NOT NULL AND brand != 'Unbranded'
)
SELECT * FROM ReytingJadvali
WHERE qimmatlik_reytingi <= 3;