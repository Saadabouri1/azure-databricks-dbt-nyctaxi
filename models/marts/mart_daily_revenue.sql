-- Indicateurs journaliers : volume de courses, chiffre d'affaires, distance et durée moyennes.
select
    date(pickup_at)                         as trip_date,
    count(*)                                as total_trips,
    round(sum(fare_amount), 2)              as total_revenue,
    round(avg(fare_amount), 2)              as avg_fare,
    round(avg(trip_distance), 2)            as avg_distance_miles,
    round(avg(trip_duration_minutes), 1)    as avg_duration_minutes
from {{ ref('stg_nyctaxi_trips') }}
group by 1
