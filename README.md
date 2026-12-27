# Проверка резервных копий PostgreSQL в Docker

## Цель
Написать программу, которая отличает исправную копию БД от повреждённого дампа и от копии, где база восстанавливается, но часть данных потеряна.

## Состав проекта
- `init.sql` — SQL-сценарий создания базы и тестовых данных.
- `reference.csv` — эталон: суммы по каждому заказу.
- `backup_good.sql` — исправная резервная копия.
- `backup_truncated.sql` — повреждённая (обрезанная) копия.
- `backup_missing_item.sql` — копия с удалённой позицией в заказе 50.
- `check_backups.py` — скрипт проверки: восстанавливает каждый дамп во временном контейнере, сверяет суммы и состав заказов, измеряет время восстановления.
- `README.md` — инструкция.

## Требования
- Docker Desktop.
- Python 3.10 или новее.
- Терминал PowerShell (все команды выполняются в нём).

## Клонирование репозитория
```powershell
git clone https://github.com/LuRayLin/pg-backup-check.git
cd pg-backup-check
```

## Запуск PostgreSQL в Docker
```powershell
docker run --name pg-lab -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres:16
```
Проверка:
```powershell
docker ps
```

## Создание тестовых данных
Войти в базу:
```powershell
docker exec -it pg-lab psql -U postgres
```

SQL-команды (сценарий также сохранен в `init.sql`):
```sql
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
```
Проверка:
```sql
SELECT COUNT(*) FROM orders;      -- 100
SELECT COUNT(*) FROM order_items; -- 200
```

## Эталон
```powershell
docker exec pg-lab psql -U postgres -d shop -c "COPY (SELECT order_id, SUM(price*quantity) AS total FROM order_items GROUP BY order_id ORDER BY order_id) TO STDOUT WITH CSV HEADER" > reference.csv
```

## Три дампа
```powershell
docker exec pg-lab pg_dump -U postgres shop | Out-File -Encoding utf8 backup_good.sql
Get-Content backup_good.sql | Select-Object -First 50 | Set-Content backup_truncated.sql
docker exec pg-lab psql -U postgres -d shop -c "DELETE FROM order_items WHERE id = (SELECT id FROM order_items WHERE order_id = 50 LIMIT 1);"
docker exec pg-lab pg_dump -U postgres shop | Out-File -Encoding utf8 backup_missing_item.sql
```

## Восстановление эталона
```powershell
docker restart pg-lab
docker exec pg-lab psql -U postgres -c "DROP DATABASE shop;"
docker exec pg-lab psql -U postgres -c "CREATE DATABASE shop;"
cmd /c "docker exec -i pg-lab psql -U postgres -d shop < backup_good.sql"
```

## Проверка
```powershell
python check_backups.py
```

Ожидаемый результат:
- `backup_good.sql` → OK: все суммы совпадают;
- `backup_truncated.sql` → РАСХОЖДЕНИЕ: заказов 0, ожидалось 100;
- `backup_missing_item.sql` → Заказ 50: факт 180.00, эталон 300.00.

## Состав заказа 50
```powershell
docker exec pg-lab psql -U postgres -d shop -c "SELECT order_id, product, price, quantity, price*quantity AS sum FROM order_items WHERE order_id = 50;"
‌```

- Product_1: 60.00 × 2 = 120.00
- Product_2: 60.00 × 3 = 180.00
- Итого (эталон): 300.00

## Примечания

- Дополнительные библиотеки Python не требуются — используется стандартная библиотека (`subprocess`, `csv`, `time`).
- `reference.csv` создаётся заново командой из раздела «Эталон».
- PowerShell сохраняет файл в кодировке UTF-16, поэтому в скрипте чтение `reference.csv` идёт с `encoding="utf-16"`.