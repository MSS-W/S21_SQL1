-- Session #1
-- Устанавливаем уровень изоляции REPEATABLE READ и начинаем транзакцию
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- Session #2
-- Устанавливаем уровень изоляции REPEATABLE READ и начинаем транзакцию
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Session #1
-- Первое суммирование рейтингов (до вставки в Session #2)
SELECT SUM(rating) AS total_rating FROM pizzeria;
-- Session #2
-- Вставляем новую пиццерию
INSERT INTO pizzeria (id, name, rating) VALUES (11, 'Kazan Pizza 2', 4);
-- Фиксируем изменения
COMMIT;

-- Session #1
-- Второе суммирование рейтингов (после COMMIT в Session #2)
SELECT SUM(rating) AS total_rating FROM pizzeria;
-- Фиксируем транзакцию
COMMIT;
-- Третье суммирование рейтингов (после завершения транзакции)
SELECT SUM(rating) AS total_rating FROM pizzeria;
-- Session #2
-- Проверяем сумму
SELECT SUM(rating) AS total_rating FROM pizzeria;
