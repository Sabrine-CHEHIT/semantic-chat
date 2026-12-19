select
    id as order_id,
    customer as customer_id,
    store_id,
    cast(ordered_at as timestamp) as ordered_at,
    subtotal / 100.0 as subtotal,
    tax_paid / 100.0 as tax_paid,
    order_total / 100.0 as order_total
from {{ source('raw', 'raw_orders') }}
