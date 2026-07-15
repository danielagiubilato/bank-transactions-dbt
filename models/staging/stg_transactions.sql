-- stg_transactions.sql
--
-- Questo e' un modello di "staging": il primo passaggio di pulizia.
-- Prende i dati grezzi cosi' come sono (con testi poco chiari, merchant a volte mancanti)
-- e li rende puliti e coerenti, pronti per essere usati nei passaggi successivi.
--
-- {{ ref('raw_transactions') }} dice a dbt: "usa la tabella raw_transactions"
-- (che viene caricata dal file seeds/raw_transactions.csv)

select
    transaction_id,
    cast(transaction_date as date)                     as transaction_date,
    customer_id,
    raw_description,
    coalesce(merchant, 'Unknown Merchant')              as merchant,
    coalesce(category, 'Unknown')                       as category,
    amount,

    -- flag utile per capire quante transazioni hanno un commerciante non riconosciuto
    -- (proprio il tipo di problema che affrontavo con Meniga in moey!)
    case when merchant is null then true else false end as is_unrecognized_merchant

from {{ ref('raw_transactions') }}

where amount > 0  -- scartiamo eventuali importi invalidi/negativi per errore
