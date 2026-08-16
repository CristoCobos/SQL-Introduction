SELECT
    start_ts,
    CASE
        WHEN (weather_records.description LIKE '%%rain%%'
            OR weather_records.description LIKE '%%storm%%')
        THEN 'Bad'
        ELSE 'Good' END AS weather_conditions,
    duration_seconds

from
    trips
    INNER JOIN weather_records ON weather_records.ts = trips.start_ts

where
    pickup_location_id =50 AND
    dropoff_location_id = 63 and
    EXTRACT(DOW from trips.start_ts) = 6
ORDER BY
    trip_id
