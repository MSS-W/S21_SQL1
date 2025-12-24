-- Session #1
-- Устанавливаем уровень изоляции SERIALIZABLE и начинаем транзакцию
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
-- Session #2
-- Устанавливаем уровень изоляции SERIALIZABLE и начинаем транзакцию
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;

-- Session #1
-- Первое чтение рейтинга
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Session #2
-- Обновляем рейтинг до 3.0
UPDATE pizzeria SET rating = 3.0 WHERE name = 'Pizza Hut';
-- Фиксируем изменения
COMMIT;

-- Session #1
-- Второе чтение рейтинга (в той же транзакции)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Фиксируем транзакцию
COMMIT;
-- Третье чтение рейтинга (после завершения транзакции)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Session #2
-- Проверяем изменение
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
