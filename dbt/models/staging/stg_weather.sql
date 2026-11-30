select
    ts as hour_utc,
    latitude,
    longitude,
    temperature_2m as temperature_c,
    wind_speed_10m as wind_speed_kmh,
    ingested_at
from {{ source('raw', 'raw_weather') }}
