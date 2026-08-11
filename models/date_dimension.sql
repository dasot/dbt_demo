WITH CTE AS (

select

to_timestamp(STARTED_AT) as STARTED_AT,
DATE(to_timestamp(STARTED_AT)) AS DATE_STARTED_AT,
HOUR(to_timestamp(STARTED_AT)) AS HOUR_STARTED_AT,

{{day_type('STARTED_AT')}} as DAY_TYPE,

{{function1('STARTED_AT')}} 



FROM
{{ source('demo', 'bike') }}
WHERE STARTED_AT != 'started_at'

)

select * from CTE