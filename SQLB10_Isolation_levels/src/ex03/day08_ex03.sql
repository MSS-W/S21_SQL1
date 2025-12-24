-- Session #1
-- Начинаем транзакцию
BEGIN;
-- Session #2
-- Начинаем транзакцию
BEGIN;

-- Session #1
-- Первое чтение рейтинга (до изменений в Session #2)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Session #2
-- Обновляем рейтинг до 3.6
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
-- Фиксируем изменения
COMMIT;

-- Session #1
-- Второе чтение рейтинга (после COMMIT в Session #2)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Фиксируем транзакцию
COMMIT;
-- Третье чтение рейтинга (после завершения транзакции)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Session #2
-- Проверяем изменения
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
