import subprocess
import csv
import time

REFERENCE = "reference.csv"
DUMPS = ["backup_good.sql", "backup_truncated.sql", "backup_missing_item.sql"]
CONTAINER = "pg_check"

def run(cmd):
    return subprocess.run(cmd, shell=True, capture_output=True, text=True)

def restore_and_check(dump_file):
    start = time.time()
    run(f"docker rm -f {CONTAINER}")
    run(f"docker run --name {CONTAINER} -e POSTGRES_PASSWORD=postgres -d postgres:16")
    time.sleep(6)
    run(f'docker exec {CONTAINER} psql -U postgres -c "CREATE DATABASE shop;"')
    r = run(f'docker exec -i {CONTAINER} psql -U postgres -d shop < {dump_file}')
    if r.returncode != 0 or "ERROR" in r.stderr:
        run(f"docker rm -f {CONTAINER}")
        elapsed = time.time() - start
        return f"ОШИБКА восстановления (время: {elapsed:.1f} с): " + r.stderr.strip()

    r = run(f'docker exec {CONTAINER} psql -U postgres -d shop -c "COPY (SELECT order_id, SUM(price*quantity) FROM order_items GROUP BY order_id ORDER BY order_id) TO STDOUT WITH CSV"')
    actual = r.stdout.strip().splitlines()

    r2 = run(f'docker exec {CONTAINER} psql -U postgres -d shop -c "COPY (SELECT order_id, STRING_AGG(product, \'|\' ORDER BY product) FROM order_items GROUP BY order_id ORDER BY order_id) TO STDOUT WITH CSV"')
    actual_comp = r2.stdout.strip().splitlines()

    run(f"docker rm -f {CONTAINER}")
    elapsed = time.time() - start

    with open(REFERENCE, encoding="utf-16") as f:
        ref = list(csv.reader(f))[1:]

    if len(actual) != len(ref):
        return f"РАСХОЖДЕНИЕ: заказов {len(actual)}, ожидалось {len(ref)} (время: {elapsed:.1f} с)"

    diffs = []
    for i, (a, r_) in enumerate(zip(actual, ref), start=1):
        if a != ",".join(r_):
            diffs.append(f"Заказ {i}: факт {a}, эталон {','.join(r_)}")
    if diffs:
        return f"НАЙДЕНЫ РАСХОЖДЕНИЯ (время: {elapsed:.1f} с):\n" + "\n".join(diffs)

    return f"OK: все суммы совпадают (время: {elapsed:.1f} с)"

for dump in DUMPS:
    print(f"=== Проверка {dump} ===")
    print(restore_and_check(dump))
    print()