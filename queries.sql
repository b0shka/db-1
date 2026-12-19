-- 1. Аэропорты Москвы
SELECT *
FROM bookings.airports_data
WHERE city ->> 'ru' = 'Москва'
ORDER BY airport_code;

-- 2. Самолёты Airbus в порядке возрастания дальности полёта
SELECT *
FROM bookings.airplanes_data
WHERE model ->> 'en' LIKE 'Airbus%'
ORDER BY range, airplane_code;

-- 3. Последние 20 строк для pgadmin.csv
SELECT
    r.route_no,
    r.departure_airport,
    r.arrival_airport,
    a.airport_name ->> 'ru' AS departure_airport_name,
    f.actual_arrival
FROM bookings.flights AS f
JOIN bookings.routes AS r
    ON r.route_no = f.route_no
JOIN bookings.airports_data AS a
    ON a.airport_code = r.departure_airport
WHERE f.status = 'Arrived'
ORDER BY f.actual_arrival DESC, f.flight_id DESC, r.validity
LIMIT 20;