select *
from {{ ref('stg_prices') }}
where price_eur_mwh > 5000 or price_eur_mwh < -1000