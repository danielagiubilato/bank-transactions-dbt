"""
view_tables.py
--------------
Apre il database DuckDB creato da dbt e mostra il contenuto delle tabelle,
cosi' puoi vedere i risultati senza bisogno di altri programmi.
"""

import duckdb

con = duckdb.connect("bank_transactions.duckdb")

print("=" * 60)
print("TABELLE DISPONIBILI NEL DATABASE")
print("=" * 60)
tables = con.sql("show tables").df()
print(tables)

print("\n" + "=" * 60)
print("ANTEPRIMA: stg_transactions (prime 10 righe)")
print("=" * 60)
print(con.sql("select * from stg_transactions limit 10").df())

print("\n" + "=" * 60)
print("ANTEPRIMA: spending_by_category (prime 10 righe)")
print("=" * 60)
print(con.sql("select * from spending_by_category limit 10").df())

print("\n" + "=" * 60)
print("ESEMPIO DI ANALISI: top 5 categorie per spesa totale")
print("=" * 60)
print(con.sql("""
    select category, round(sum(total_spent), 2) as spesa_totale
    from spending_by_category
    group by category
    order by spesa_totale desc
    limit 5
""").df())

con.close()
