
-- Q1

SELECT 
    group_name AS グループ,
    MIN(ranking) AS ランキング最上位,
    MAX(ranking) AS ランキング最下位
FROM countries
GROUP BY group_name;


-- Q2

SELECT 
    AVG(height) AS 平均身長,
    AVG(weight) AS 平均体重
FROM players
WHERE position = 'GK';


-- Q3

SELECT 
    c.name AS 国名,
    AVG(p.height) AS 平均身長
FROM countries c
JOIN players p
    ON c.id = p.country_id
GROUP BY c.id, c.name
ORDER BY 平均身長 DESC;


-- Q4

SELECT 
    (SELECT c.name 
     FROM countries c 
     WHERE c.id = p.country_id) AS 国名,
    AVG(p.height) AS 平均身長
FROM players p
GROUP BY p.country_id
ORDER BY 平均身長 DESC;


-- Q5

SELECT 
    p.kickoff AS キックオフ日時,
    (SELECT c.name FROM countries c WHERE c.id = p.my_country_id) AS 国名1,
    (SELECT c.name FROM countries c WHERE c.id = p.enemy_country_id) AS 国名2
FROM pairings p
ORDER BY p.kickoff ASC;


-- Q6


SELECT 
    p.name AS 選手名,
    p.position AS ポジション,
    (SELECT COUNT(*) 
     FROM goals g 
     WHERE g.player_id = p.id) AS ゴール数
FROM players p
ORDER BY ゴール数 DESC, p.name;

