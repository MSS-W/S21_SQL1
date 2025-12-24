-- Session #1
-- Начинаем транзакцию
BEGIN;
-- Session #2
-- Начинаем транзакцию
BEGIN;

-- Session #1
-- Первое суммирование рейтингов (до вставки в Session #2)
SELECT SUM(rating) AS total_rating FROM pizzeria;
-- Session #2
-- Вставляем новую пиццерию
INSERT INTO pizzeria (id, name, rating) VALUES (10, 'Kazan Pizza', 5);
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
