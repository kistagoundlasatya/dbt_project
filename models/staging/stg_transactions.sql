select 
txn_id,
customer_id,
cast(amount as decimal(10,2)) as txn_amount,
upper(status),
updated_at


from {{ source('raw_bank', 'BANK_TRANSACTIONS') }}

