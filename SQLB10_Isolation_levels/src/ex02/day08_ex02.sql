-- Session #1
-- Начинаем транзакцию и устанавливаем уровень изоляции REPEATABLE READ
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- Session #2
-- Начинаем транзакцию и устанавливаем уровень изоляции REPEATABLE READ
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Session #1
-- Проверяем текущий рейтинг
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Session #2
-- Проверяем текущий рейтинг
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1
-- Обновляем рейтинг до 4
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';
-- Session #2
-- Пытаемся обновить рейтинг до 3.6
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
-- Эта команда заблокируется и будет ждать...

-- Session #1
-- Фиксируем изменения
COMMIT;
-- Session #2
-- После COMMIT в Session #1, в Session #2 вы получите ошибку:
-- ОШИБКА:  не удалось сериализовать доступ из-за параллельного изменения
-- Фиксируем изменения
COMMIT;
-- Откатываем транзакцию из-за ошибки
-- ROLLBACK;

-- Session #1
-- Проверяем изменение
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Session #2
-- Проверяем результат
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
