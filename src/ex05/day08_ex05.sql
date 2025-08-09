BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED; -- запускаем транзакцию и устанавливаем новый уровень изоляции 1
SHOW TRANSACTION ISOLATION LEVEL; --проверим действующий уровень изоляции
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED; -- запускаем транзакцию и устанавливаем новый уровень изоляции 2
SHOW TRANSACTION ISOLATION LEVEL; --проверим действующий уровень изоляции
SELECT SUM(rating) FROM pizzeria;  -- проверяем cумму рейтингов в транзакции 1
INSERT INTO pizzeria VALUES (10, 'Kazan Pizza', 5.0); --добавляем новую пиццерию в сеансе 2
COMMIT; --подтверждаем изменение в сеансе 2
SELECT SUM(rating) FROM pizzeria; -- проверяем cумму рейтингов в транзакции 1
COMMIT; --подтверждаем изменение в сеансе 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем изменение рейтинга транзакции 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем изменение рейтинга транзакции 2
