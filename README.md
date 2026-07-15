# Bank Transactions — Data Transformation Pipeline (dbt + DuckDB)

## Business Problem
Raw transaction data is often messy: unclear descriptions, missing merchant information, inconsistent categories. Business teams need clean, reliable, tested data to analyze customer spending patterns — without having to manually clean it every time. This project builds a transformation pipeline that turns raw transaction data into an analysis-ready table, with automated data quality tests.

## Approach
- Load raw transaction data (simulating a real-world messy source) as a seed
- Staging layer: clean and standardize the data (handle missing merchants, invalid amounts)
- Mart layer: aggregate spending by customer, category, and month — ready for a dashboard or further analysis
- Automated tests on both layers to catch data quality issues before they reach downstream users (uniqueness, not-null checks)

## Results
Running the pipeline produces a `spending_by_category` table showing, for each customer and month, total spend, transaction count, and average transaction size by category — plus a flag for transactions with unrecognized merchants (a real problem I worked on in a previous role, improving transaction descriptions and merchant matching for a digital bank's PFM feature).

## What I'd do differently in production
- Replace the CSV seed with a real ingestion pipeline (e.g. orchestrated with Prefect/Airflow) pulling from a live transactions source
- Add more advanced tests: distribution checks, freshness tests, anomaly detection on spend patterns
- Introduce incremental models instead of full rebuilds, for performance at scale
- Add documentation generation (`dbt docs`) and expose lineage to non-technical stakeholders
- Version and review SQL changes through CI, with automated test runs on every pull request

## Stack
dbt-core, DuckDB (local, serverless SQL database), SQL

## How to run

1. Install dependencies:
   ```
   pip install -r requirements.txt
   ```

2. Copy `profiles.yml` into dbt's config folder:
   - Windows: `C:\Users\<tuo-utente>\.dbt\profiles.yml`
   - Se la cartella `.dbt` non esiste, creala prima

3. From the project folder, load the seed data:
   ```
   dbt seed
   ```

4. Run the transformation models:
   ```
   dbt run
   ```

5. Run the data quality tests:
   ```
   dbt test
   ```

6. (Optional) Explore the resulting DuckDB file with any SQL client, or query it directly:
   ```
   python -c "import duckdb; print(duckdb.connect('bank_transactions.duckdb').sql('select * from spending_by_category limit 10'))"
   ```

7. (Optional) Open `analysis.ipynb` in Jupyter for a visual exploration of the results, with charts on spending by category and monthly trends:
   ```
   jupyter notebook analysis.ipynb
   ```
