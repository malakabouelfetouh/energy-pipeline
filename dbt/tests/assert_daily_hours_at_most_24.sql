select *
from {{ ref ('mart_daily_summary')}}
where hours > 24