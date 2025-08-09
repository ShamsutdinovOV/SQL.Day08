BEGIN; -- запускаем транзакцию 1
BEGIN; -- запускаем транзакцию 2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем действующий рейтинг транзакции 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем действующий рейтинг транзакции 2
UPDATE pizzeria SET rating ='4' WHERE name = 'Pizza Hut'; --обновляем рейтинг Пиццы Хат в сеансе 1
UPDATE pizzeria SET rating ='3.6' WHERE name = 'Pizza Hut'; --обновляем рейтинг Пиццы Хат в сеансе 2
COMMIT; --подтверждаем изменение в сеансе 1
COMMIT; --подтверждаем изменение в сеансе 2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем изменение рейтинга транзакции 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем изменение рейтинга транзакции 2
