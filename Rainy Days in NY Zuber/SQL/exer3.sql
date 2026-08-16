SELECT
    CASE
        WHEN cabs.company_name = 'Taxi Affiliation Services' THEN 'Taxi Affiliation Services'
        WHEN cabs.company_name = 'Flash Cab' THEN 'Flash Cab'
        ELSE 'Other' END AS company,
    COUNT(trips.trip_id) AS trips_amount

FROM
    cabs
    INNER JOIN trips ON cabs.cab_id = trips.cab_id

WHERE
    trips.start_ts::date BETWEEN '2017-11-01' AND '2017-11-07'

GROUP BY
     company

ORDER BY
    trips_amount DESC;
