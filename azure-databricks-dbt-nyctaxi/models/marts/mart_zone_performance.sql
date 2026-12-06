-- Performance par code postal de prise en charge.
select
    pickup_zip,
    count(*)                       as total_trips,
    round(sum(fare_amount), 2)     as total_revenue,
    round(avg(fare_amount), 2)     as avg_fare,
    round(avg(trip_distance), 2)   as avg_distance_miles
from {{ ref('stg_nyctaxi_trips') }}
group by 1
