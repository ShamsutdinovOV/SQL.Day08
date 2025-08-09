BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED; -- запускаем транзакцию и устанавливаем новый уровень изоляции 1
SHOW TRANSACTION ISOLATION LEVEL; --проверим действующий уровень изоляции
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED; -- запускаем транзакцию и устанавливаем новый уровень изоляции 2
SHOW TRANSACTION ISOLATION LEVEL; --проверим действующий уровень изоляции
UPDATE pizzeria SET rating = '2.3' WHERE id = 1;  --  обновляем рейтинг для id 1 в транзакции 1
UPDATE pizzeria SET rating = '3.3' WHERE id = 2;  --  обновляем рейтинг для id 1 в транзакции 2
UPDATE pizzeria SET rating = '4.4' WHERE id = 2;  --  обновляем рейтинг для id 1 в транзакции 1
UPDATE pizzeria SET rating = '1.1' WHERE id = 1;  --  обновляем рейтинг для id 1 в транзакции 2
COMMIT; --подтверждаем изменение в сеансе 1
COMMIT; --подтверждаем изменение в сеансе 2


