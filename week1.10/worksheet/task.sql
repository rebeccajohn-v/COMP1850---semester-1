-- W1

SELECT m.membership, COUNT(t.trip_id) AS no_of_trips, ROUND(SUM(t.cost),2) AS total_cost
FROM members m JOIN trips t 
ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY no_of_trips DESC;

-- W2

SELECT m.first_name, m.last_name, COUNT(t.trip_id) AS no_of_trips
FROM members m JOIN trips t
ON m.member_id = t.member_id
GROUP BY m.member_id
HAVING no_of_trips > 10
ORDER BY no_of_trips DESC, m.last_name;


-- W3

SELECT t.trip_id, m.last_name, s.name, t.duration_mins
FROM members m JOIN trips t ON (m.member_id = t.member_id)
JOIN stations s ON (s.station_id = t.start_station) 
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4

SELECT s.name, COUNT(t.trip_id) AS no_of_trips
FROM stations s JOIN trips t 
ON s.station_id = t.start_station 
WHERE t.start_time LIKE '2026-11%'
GROUP BY station_id
HAVING no_of_trips > 5  
ORDER BY no_of_trips DESC, name;

-- W5

SELECT m.last_name, ROUND(SUM(t.cost),2) AS total_cost
FROM stations s JOIN trips t ON (s.station_id = t.start_station)
JOIN bikes b ON (b.bike_id = t.bike_id)
JOIN members m ON (m.member_id = t.member_id)
WHERE b.bike_type = 'electric'
GROUP BY m.last_name
HAVING total_cost > 50
ORDER BY total_cost DESC;