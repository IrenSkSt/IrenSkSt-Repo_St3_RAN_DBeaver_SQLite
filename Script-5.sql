--Найдите мастер-классы, стоимость которых является выбросом
-- (стоимость > Q3 + 1,5×IQR или < Q1 − 1,5×IQR)
--
WITH ordered AS (
SELECT
	cost,
	ROW_NUMBER() OVER (
	ORDER BY cost) AS row_num,
	COUNT(*) OVER () AS total_count
FROM
	online_masterclasses ),
quartiles AS (
SELECT
	AVG(CASE WHEN row_num BETWEEN ROUND(total_count * 0.25) AND ROUND(total_count * 0.25) + 1 THEN cost END) AS q1,
	AVG(CASE WHEN row_num BETWEEN ROUND(total_count * 0.75) AND ROUND(total_count * 0.75) + 1 THEN cost END) AS q3
FROM
	ordered )
SELECT
	u.last_name,
	u.first_name,
	h.hobby_name,
	m.cost,
	CASE
		WHEN m.cost > q3 + 1.5 * (q3 - q1) THEN 'Выброс (слишком дорого)'
		ELSE 'Выброс (слишком дёшево)'
	END AS outlier_type
FROM
	online_masterclasses m
JOIN users u ON
	m.user_id = u.user_id
JOIN hobbies h ON
	m.hobby_id = h.hobby_id
CROSS JOIN quartiles
WHERE
	m.cost > q3 + 1.5 * (q3 - q1)
	OR m.cost < q1 - 1.5 * (q3 - q1);