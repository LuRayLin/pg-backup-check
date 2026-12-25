Проверка резервных копий PostgreSQL в Docker

Цель
Написать программу, которая отличает исправную копию БД от повреждённого дампа и от копии, где база восстанавливается, но часть данных потеряна.


Запуск PostgreSQL в Docker
```powershell

docker run --name pg-lab -e POSTGRES\_PASSWORD=postgres -p 5432:5432 -d postgres:16


Создание тестовых данных

Войти в базу:
docker exec -it pg-lab psql -U postgres

SQL-команды:
CREATE DATABASE shop;
\c shop
CREATE TABLE orders (order_id INT PRIMARY KEY, customer VARCHAR(50));
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product VARCHAR(50),
    price NUMERIC(10,2),
    quantity INT
);
INSERT INTO orders (order_id, customer)
SELECT g, 'Customer_' || g FROM generate_series(1, 100) g;
INSERT INTO order_items (order_id, product, price, quantity)
SELECT o.order_id, 'Product_' || i, (10 + (o.order_id % 90))::numeric, 1 + (i % 3)
FROM orders o CROSS JOIN generate_series(1::int, 2::int) AS i;

Эталон
docker exec pg-lab psql -U postgres -d shop -c "COPY (SELECT order_id, SUM(price*quantity) AS total FROM order_items GROUP BY order_id ORDER BY order_id) TO STDOUT WITH CSV HEADER" > reference.csv

Три дампа
docker exec pg-lab pg_dump -U postgres shop | Out-File -Encoding utf8 backup_good.sql
Get-Content backup_good.sql | Select-Object -First 50 | Set-Content backup_truncated.sql
docker exec pg-lab psql -U postgres -d shop -c "DELETE FROM order_items WHERE id = (SELECT id FROM order_items WHERE order_id = 50 LIMIT 1);"
docker exec pg-lab pg_dump -U postgres shop | Out-File -Encoding utf8 backup_missing_item.sql

Восстановление эталона
docker restart pg-lab
docker exec pg-lab psql -U postgres -c "DROP DATABASE shop;"
docker exec pg-lab psql -U postgres -c "CREATE DATABASE shop;"
cmd /c "docker exec -i pg-lab psql -U postgres -d shop < backup_good.sql"

Проверка
python check_backups.py

Ожидаемый результат
- backup_good.sql → OK: все суммы совпадают;
- backup_truncated.sql → РАСХОЖДЕНИЕ: заказов 0, ожидалось 100;
- backup_missing_item.sql → Заказ 50: факт 180.00, эталон 300.00.