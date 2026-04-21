SELECT user_id,
COUNT(id) total_number_of_reservations,
SUM(CASE WHEN total = 'CANCELLED' THEN 1 ELSE 0 END) AS canceled_place
FROM reservation
GROUP BY user_id
HAVING COUNT(id) >= 10
AND SUM(CASE WHEN total = 'CANCELLED' THEN 1 ELSE 0 END) > 5;