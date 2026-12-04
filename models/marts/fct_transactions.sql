{{
    config(
        materialized='incremental',
        unique_key ='txn_id',
        incremental_strategy = 'merge'
    )
}}

select 
txn_id,
customer_id,
txn_amount,
txn_status,
updatad_at,
current_timestamp() as dbt_loaded_at
from {{ ref('stg_transactions') }}

