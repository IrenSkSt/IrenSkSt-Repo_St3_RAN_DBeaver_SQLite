--Средняя оценка за онлайн мастерклассы в разрезе хобби
SELECT
	h.hobby_name,
	ROUND(AVG(om.rate), 0)
FROM
	online_masterclasses om
JOIN hobbies h
		USING (hobby_id)
GROUP BY
	h.hobby_name
	