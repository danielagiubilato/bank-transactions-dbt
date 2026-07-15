-- spending_by_category.sql
--
-- Questo e' un modello "mart": la tabella finale, pronta per essere usata
-- da un dashboard o un'analisi di business (es. "quanto spendono i clienti
-- per categoria, mese per mese" — lo stesso tipo di analisi che facevo
-- su dove e come i clienti spendevano in moey!).

select
    customer_id,
    category,
    date_trunc('month', transaction_date) as month,
    count(*)                              as num_transactions,
    round(sum(amount), 2)                 as total_spent,
    round(avg(amount), 2)                 as avg_transaction_amount,
    sum(case when is_unrecognized_merchant then 1 else 0 end) as unrecognized_merchant_count

from {{ ref('stg_transactions') }}

group by customer_id, category, date_trunc('month', transaction_date)
order by month, customer_id, total_spent desc
