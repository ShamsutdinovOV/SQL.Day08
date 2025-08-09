START TRANSACTION; -- запускаем транзакцию 1
START TRANSACTION; -- запускаем транзакцию 2
UPDATE pizzeria SET rating ='5' WHERE name = 'Pizza Hut'; --обновляем рейтинг Пиццы Хат
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем изменение рейтинга транзакции 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем отсутствие изменения рейтинга транзакции 2
COMMIT; --подтверждаем измнения для всех сеансов
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- проверяем изменение рейтинга транзакции 2
