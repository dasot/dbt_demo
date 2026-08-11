with trips as (

    select
    RIDE_ID,
    RIDEABLE_TYPE,
    DATE(to_timestamp(STARTED_AT)) AS TRIP_DATE,
    start_statio_id AS START_STATION_ID,
    END_STATION_ID,
    MEMBER_CSUAL AS MEMBER_CASUAL,
    TIMESTAMPDIFF(SECOND, to_timestamp(ENDED_AT), to_timestamp(STARTED_AT)) AS TRIP_DURATION_SECONDS,


    from {{ source('demo', 'bike') }}
    
    where RIDE_ID != 'ride_id'

    limit 10
)

select
*
from trips