-- Session #1
-- Начинаем транзакцию
BEGIN;
-- Session #2
-- Начинаем транзакцию
BEGIN;

-- Session #1
-- Обновляем запись с id = 1
UPDATE pizzeria SET rating = 4.5 WHERE id = 1;
-- Session #2
-- Обновляем запись с id = 2
UPDATE pizzeria SET rating = 4.7 WHERE id = 2;

-- Session #1
-- Пытаемся обновить запись с id = 2 (которая уже заблокирована Session #2)
-- Эта команда заблокируется и будет ждать...
UPDATE pizzeria SET rating = 4.8 WHERE id = 2;
-- Session #2
-- Пытаемся обновить запись с id = 1 (которая уже заблокирована Session #1)
-- Эта команда вызовет deadlock!
UPDATE pizzeria SET rating = 4.9 WHERE id = 1;

-- Session #1
-- Фиксируем транзакцию
COMMIT;
-- Session #2
-- Фиксируем транзакцию
COMMIT;
-- Откатываем транзакцию из-за ошибки
-- ROLLBACK
