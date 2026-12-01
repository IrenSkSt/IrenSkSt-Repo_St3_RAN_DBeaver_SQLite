--ПРАКТИКА 2

--1. Выведите всех пользователей с названиями их хобби
--(один пользователь может повторяться). Используйте INNER JOIN
--
SELECT
	CONCAT(u.last_name, ' ', u.first_name) AS ФИО,
	h.hobby_name AS 'Увлечения (хобби)'
FROM
	user_hobbies uh
INNER JOIN users u
		USING (user_id)
INNER JOIN hobbies h
		USING (hobby_id);

--2. Выведите всех пользователей и их достижения
--(если достижений нет — NULL). Используйте LEFT JOIN
--
/*SELECT CONCAT(u.last_name, ' ', u.first_name  ) AS ФИО,
a.achievement_name AS Достижения
FROM
achievements a
LEFT JOIN users u
	USING (user_id);

*/
--
SELECT CONCAT(u.last_name, ' ', u.first_name  ) AS ФИО,
a.achievement_name AS Достижения
FROM users u
LEFT JOIN achievements a
	USING (user_id);

--3. Найдите пользователей, у которых нет ни одного достижения
--
SELECT CONCAT(u.last_name, ' ', u.first_name  ) AS ФИО,
a.achievement_name AS Достижения
FROM users u
LEFT JOIN achievements a
	USING (user_id)
WHERE Достижения IS NULL;

--4. Выведите для каждого мастер-класса:
-- • фамилию и имя пользователя
-- • название хобби
-- • стоимость и оценку
--Ограничьте вывод 20 строками
--
SELECT CONCAT(u.last_name, ' ', u.first_name  ) AS ФИО,
h.hobby_name AS Хобби,
om.cost AS Стоимость,
om.rate AS Оценка
FROM online_masterclasses om
JOIN users u USING (user_id )
JOIN hobbies h USING (hobby_id)
LIMIT 20;

--5. Найдите пользователей, у которых суммарная стоимость
-- мастер-классов выше средней суммы по всем пользователям
-- Подсказка: используйте CTE (WITH)
--
-- Шаг 1: вычислите сумму по каждому пользователю
-- Шаг 2: вычислите среднюю из этих сумм
-- Шаг 3: отберите пользователей выше среднего
--
WITH user_cost AS (
SELECT 
	CONCAT(u.last_name, ' ', u.first_name ) AS ФИО,
	SUM(om.cost) AS total_cost
FROM 	online_masterclasses om
JOIN users u
		USING (user_id)
GROUP BY 	ФИО
ORDER BY total_cost 
)
SELECT 	*
FROM 	user_cost 
WHERE total_cost  > (
SELECT AVG(total_cost) FROM user_cost);

--6. Для каждого пользователя выведите:
-- • фамилию, имя
-- • общую потраченную сумму
-- • ранг по этой сумме (от большего к меньшему)
--Используйте RANK() OVER (ORDER BY ... DESC)
--
SELECT ФИО, Итого_Оплатил, 
RANK() OVER(ORDER BY Итого_Оплатил DESC) AS Ранжирование_SUM_Платежей
FROM
(
SELECT
	CONCAT(u.last_name, ' ', u.first_name ) AS ФИО,
	SUM(om.cost) AS Итого_Оплатил
FROM 	online_masterclasses om
JOIN users u
		USING (user_id)
GROUP BY 	ФИО
ORDER BY 	Итого_Оплатил DESC
);







