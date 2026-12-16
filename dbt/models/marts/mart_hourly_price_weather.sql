with prices as (
    select 
        hour_utc,
        avg(price_eur_mwh) as price_eur_mwh,
        avg(price_ct_kwh) as price_ct_kwh,
        bool_or(is_negative_price) as is_negative_price
    from {{ ref('stg_prices') }}
    group by hour_utc
),

weather as (
    select
        hour_utc,
        avg(temperature_c) as temperature_c,
        avg(wind_speed_kmh) as wind_speed_kmh
    from {{ ref('stg_weather') }}
    group by hour_utc
)

select
    prices.hour_utc,
    prices.price_eur_mwh,
    prices.price_ct_kwh,
    prices.is_negative_price,
    weather.temperature_c,
    weather.wind_speed_kmh
from prices 
inner join weather
    on prices.hour_utc = weather.hour_utc