--Практика 1

--1. Посмотреть информацию о таблице users
PRAGMA table_info(users);

--2. Выведите первых 5 пользователей (все поля)
SELECT * FROM users LIMIT 5;

/* 3. Выведите всех пользователей младше 40 лет
(фамилия, имя, возраст), отсортированных
 по возрасту от старшего к младшему*/
SELECT
	u.last_name,
	u.first_name,
	u.age
FROM
	users u
WHERE
	u.age <40
ORDER BY
	u.age DESC;

/* 4. Выведите топ-5 самых дорогих мастер-классов
(название хобби, стоимость, длительность в минутах)*/
SELECT
	h.hobby_name,
	om.cost,
	om.duration_seconds / 60 AS 'Длительность, мин'
FROM
	online_masterclasses om
JOIN hobbies h
		USING (hobby_id)
ORDER BY
	om.cost DESC
LIMIT 5;

--5. Выведите мастер-классы с оценкой от 9 до 10,
--отсортированные по стоимости по убыванию
SELECT
	h.hobby_name,
	om.cost,
	om.rate 
FROM
	online_masterclasses om
JOIN hobbies h
		USING (hobby_id)
WHERE om.rate >=9
		ORDER BY
	om.cost;

--6. Посчитайте общее количество мастер-классов,
--общую выручку, среднюю стоимость и среднюю оценку
--
SELECT 
COUNT(*) AS 'Кол-во Мастер-классов', 
SUM(cost) AS 'Всего стоимость Мастер-классов', 
ROUND(AVG(cost), 2) AS 'Средняя стоимость', 
ROUND(AVG(rate), 0) AS 'Средняя оценка'
FROM
online_masterclasses om;

--7. Найдите минимальную и максимальную длительность
--мастер-класса (в минутах)
--
SELECT MIN(duration_seconds)/60 AS 'Min продолжительность Мастер-класса, мин',
MAX(duration_seconds)/ 60 / 60 AS 'MAX, ч'
FROM
online_masterclasses;

-- 8. Посчитайте, сколько пользователей указали хотя бы одно хобби
--(уникальных пользователей в user_hobbies)
--
SELECT COUNT(DISTINCT user_id) AS 'Кол-во пользователей указали хобби' FROM user_hobbies uh ;

--9. Для каждого хобби выведите:
--название, среднюю стоимость, среднюю оценку, упорядочить по количеству мастер-классов
--
SELECT h.hobby_name,
COUNT(om.hobby_id) AS count_online,
ROUND(AVG(om.cost), 2),
ROUND(AVG(om.rate), 0)
FROM
online_masterclasses om
JOIN hobbies h USING (hobby_id)
GROUP BY h.hobby_name
ORDER BY count_online DESC ;

--10. Для каждого пользователя выведите:
--количество мастер-классов и общую сумму потраченных денег
--Отсортируйте по убыванию суммы, ограничьте 5 строками
--
SELECT
	u.last_name,
	u.first_name,
	COUNT(om.hobby_id),
	SUM(om.cost) AS sum_cost
FROM
	online_masterclasses om
JOIN users u
		USING (user_id)
GROUP BY
	u.last_name,
	u.first_name
ORDER BY
	sum_cost DESC 
LIMIT 5; 

/*11. Для каждого хобби покажите:
• название хобби
• минимальную стоимость мастер-класса
• максимальную стоимость
• разницу между максимальной и минимальной стоимостью
Отсортируйте по разнице от большей к меньшей
*/
SELECT h.hobby_name,
MIN(om.cost) AS min_cost,
MAX(om.cost) AS max_cost,
MAX(om.cost) - MIN(om.cost) AS diff_cost
FROM
	online_masterclasses om
JOIN hobbies h USING (hobby_id)
GROUP BY h.hobby_name
ORDER BY diff_cost DESC;










