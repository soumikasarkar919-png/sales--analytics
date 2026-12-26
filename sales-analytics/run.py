"""Loads the CSVs into DuckDB, runs each query, saves results for Power BI."""
import duckdb

con = duckdb.connect()
for t in ['products','customers','orders']:
    con.execute(f"CREATE TABLE {t} AS SELECT * FROM read_csv_auto('data/{t}.csv')")

for block in open('sql/analysis.sql').read().split('-- name: ')[1:]:
    name, query = block.split('\n', 1)
    df = con.execute(query.strip().rstrip(';')).df()
    df.to_csv(f'output/{name}.csv', index=False)
    print(f'\n{name}\n{df.head(12).to_string(index=False)}')
