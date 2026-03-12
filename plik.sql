SELECT COUNT(*) AS number_sample FROM wine;
SELECT quality, 
COUNT(*) AS quantity 
FROM wine 
GROUP BY quality;
SELECT quality, AVG(pH) as avg_pH FROM wine
GROUP BY quality 
ORDER BY quality;
SELECT pH FROM wine
WHERE pH >3.8 OR pH <3;
SELECT CASE WHEN quality >=6 THEN 'good' 
WHEN quality <=5 THEN 'bad' 
END AS level_quality,
AVG("fixed acidity") AS avg_acidity
FROM wine	
GROUP BY level_quality;