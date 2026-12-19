select
    sku,
    name as product_name,
    type as product_type,
    price / 100.0 as price,
    description as product_description
from {{ source('raw', 'raw_products') }}
