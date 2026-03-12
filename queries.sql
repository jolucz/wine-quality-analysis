--Liczba próbek 
SELECT COUNT(*) AS number_sample FROM wine;
1599

--Rodzaj i ilość oceny jakości (quality)
SELECT quality, 
COUNT(*) AS quantity 
FROM wine 
GROUP BY quality;
3	10
4	53
5	681
6	638
7	199
8	18

--Średnie ph wg oceny jakości
SELECT quality, AVG(pH) as avg_pH FROM wine
GROUP BY quality 
ORDER BY quality;
3	3.398
4	3.38150943396226
5	3.30494860499266
6	3.31807210031348
7	3.29075376884422
8	3.26722222222222

--Próbki pH poza normą
SELECT pH FROM wine
WHERE pH >3.8 OR pH <3;
3.9
2.93
2.93
2.93
3.85
2.74
2.99
2.88
2.95
2.98
2.86
2.92
2.92
2.92
2.98
2.98
2.87
2.89
2.98
2.89
2.92
2.94
2.94
3.9
2.94
2.99
2.89
2.89
2.98
2.94
4.01
2.9
4.01
2.88

--Rożnica pomiedzy dobrymi i złymi winami
SELECT CASE WHEN quality >=6 THEN 'good' 
WHEN quality <=5 THEN 'bad' 
END AS level_quality,
AVG("fixed acidity") AS avg_acidity
FROM wine	
GROUP BY level_quality;
bad	8.14220430107527
good	8.4740350877193



