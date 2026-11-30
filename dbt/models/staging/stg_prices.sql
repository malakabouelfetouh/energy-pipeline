select
    start_ts,
    end_ts,
    date_trunc('hour', start_ts) as hour_utc,
    price_eur_mwh,
    price_eur_mwh/10 as price_ct_kwh,
    price_eur_mwh < 0 as is_negative_price,
    ingested_at
from {{ source('raw', 'raw_prices') }}