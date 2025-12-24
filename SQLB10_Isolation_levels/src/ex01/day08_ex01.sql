-- Session #1
-- Убедиться, что в базе данных установлен стандартный уровень изоляции
SHOW TRANSACTION ISOLATION LEVEL;
-- Session #2
-- Убедиться, что в базе данных установлен стандартный уровень изоляции
SHOW TRANSACTION ISOLATION LEVEL;

-- Session #1
-- Начинаем транзакцию
BEGIN;
-- Session #2
-- Начинаем транзакцию
BEGIN;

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
-- Обновляем рейтинг до 3.6 (это изменение будет ждать, пока Session #1 не завершит транзакцию)
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
-- Эта команда заблокируется и будет ждать...

-- Session #1
-- Фиксируем изменения
COMMIT;
-- Session #2
-- Теперь UPDATE выполнится
-- Фиксируем изменения
COMMIT;

-- Session #1
-- Проверяем изменение
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Session #2
-- Проверяем результат
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
