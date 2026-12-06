-- Couche staging : renommage, typage et filtrage des courses invalides.
select
    tpep_pickup_datetime  as pickup_at,
    tpep_dropoff_datetime as dropoff_at,
    trip_distance,
    fare_amount,
    pickup_zip,
    dropoff_zip,
    timestampdiff(MINUTE, tpep_pickup_datetime, tpep_dropoff_datetime) as trip_duration_minutes
from {{ source('samples_nyctaxi', 'trips') }}
where fare_amount > 0
  and trip_distance > 0
  and tpep_dropoff_datetime >= tpep_pickup_datetime
