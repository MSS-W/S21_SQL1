-- Session #1
-- Начинаем транзакцию
BEGIN;
-- Обновляем рейтинг Pizza Hut до 5
UPDATE pizzeria SET rating = 5 WHERE name = 'Pizza Hut';
-- Проверяем изменения в Session #1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Session #2
-- Проверяем изменения в Session #2 (ДО COMMIT)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1
-- Фиксируем изменения
COMMIT;
-- Session #2
-- Проверяем изменения в Session #2 (ПОСЛЕ COMMIT)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
