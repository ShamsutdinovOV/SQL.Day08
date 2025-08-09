BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ; -- запускаем транзакцию и устанавливаем новый уровень изоляции 1
SHOW TRANSACTION ISOLATION LEVEL; --проверим действующий уровень изоляции
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ; -- запускаем транзакцию и устанавливаем новый уровень изоляции 2
SHOW TRANSACTION ISOLATION LEVEL; --проверим действующий уровень изоляции
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем действующий рейтинг транзакции 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем действующий рейтинг транзакции 2
UPDATE pizzeria SET rating ='4' WHERE name = 'Pizza Hut'; --обновляем рейтинг Пиццы Хат в сеансе 1
UPDATE pizzeria SET rating ='3.6' WHERE name = 'Pizza Hut'; --обновляем рейтинг Пиццы Хат в сеансе 2
COMMIT; --подтверждаем изменение в сеансе 1
COMMIT; --подтверждаем изменение в сеансе 2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем изменение рейтинга транзакции 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем изменение рейтинга транзакции 2
