-- База demo из дампа demo-20250901-3m.sql.gz.
SET TIME ZONE 'UTC';

-- 1. Аэропорты Москвы.
SELECT *
FROM bookings.airports_data
WHERE city ->> 'ru' = 'Москва'
ORDER BY airport_code;

-- 2. Модели Airbus по возрастанию дальности полёта.
SELECT *
FROM bookings.airplanes_data
WHERE model ->> 'en' LIKE 'Airbus%'
ORDER BY range, airplane_code;

-- 3. Последние 20 строк по времени прибытия и аэропорты отправления.
SELECT r.route_no,
       r.departure_airport,
       r.arrival_airport,
       a.airport_name ->> 'ru' AS departure_airport_name,
       f.actual_arrival
FROM bookings.routes AS r
JOIN bookings.airports_data AS a ON a.airport_code = r.departure_airport
JOIN bookings.flights AS f ON f.route_no = r.route_no
WHERE f.status = 'Arrived'
ORDER BY f.actual_arrival DESC
LIMIT 20;
