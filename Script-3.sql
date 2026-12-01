-- Ранг стоимости мастер-класса
SELECT
cost,
RANK() OVER (ORDER BY cost DESC) AS cost_rank
FROM online_masterclasses;

-- Топ-3 по каждому хобби
SELECT
	*
FROM
	(
	SELECT
		h.hobby_name,
		m.cost,
		ROW_NUMBER() OVER (
PARTITION BY m.hobby_id
	ORDER BY
		m.cost DESC
) AS rn
	FROM
		online_masterclasses m
	JOIN hobbies h ON
		m.hobby_id = h.hobby_id
) ranked
WHERE
	rn <= 3;