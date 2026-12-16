select
    (hour_utc at time zone 'UTC')::date as day_utc,
    count(*) as hours,
    round(avg(price_eur_mwh), 2) as avg_price_eur_mwh,
    min(price_eur_mwh) as min_price_eur_mwh,
    max(price_eur_mwh) as max_price_eur_mwh,
    count(*) filter (where is_negative_price) as negative_price_hours,
    round(avg(temperature_c), 1) as avg_temperature_c,
    round(avg(wind_speed_kmh), 1) as avg_wind_speed_kmh
from {{ ref('mart_hourly_price_weather')}}
group by 1 ---group by first selected column
order by 1