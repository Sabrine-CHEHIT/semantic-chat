select
    id as supply_id,
    name as supply_name,
    cost / 100.0 as supply_cost,
    cast(perishable as boolean) as is_perishable,
    sku
from {{ source('raw', 'raw_supplies') }}
