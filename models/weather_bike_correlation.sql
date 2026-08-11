WITH CTE AS (
    select
    *
    FROM {{ ref('trip_fact') }} t
    LEFT JOIN {{ ref('daily_weather') }} w
    on t.TRIP_DATE = w.daily_weather

    order by TRIP_DATE desc

    limit 10
)

select
*
from cte