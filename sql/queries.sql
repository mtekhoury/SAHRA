
USE sahra;


SELECT * FROM activity WHERE area = 'Beirut';


SELECT * FROM activity WHERE averagePrice < 20;


SELECT name, averagePrice FROM activity;


SELECT DISTINCT area FROM activity;


SELECT activityID, name, area, atmosphere, averagePrice
FROM activity_with_type
WHERE activityType = 'Restaurant'
  AND area = 'Beirut'
  AND atmosphere = 'Lively'
  AND averagePrice BETWEEN 15 AND 30
ORDER BY averagePrice;


SELECT name, area, activityType FROM activity_with_type
WHERE area = 'Byblos' OR area = 'Batroun';


SELECT name, atmosphere, averagePrice FROM activity
WHERE atmosphere = 'Chill' OR averagePrice < 10;


SELECT a.name, a.area, r.cuisineType, r.hasOutdoorSeating
FROM activity a
JOIN restaurant r ON r.activityID = a.activityID;


SELECT g.groupName, u.fullName, u.email, gm.joinedAt
FROM friend_group g
JOIN group_member gm ON gm.groupID = g.groupID
JOIN user u          ON u.userID   = gm.userID
ORDER BY g.groupName, u.fullName;


SELECT e.title, u.fullName AS voter, a.name AS votedFor, v.votedAt
FROM vote v
JOIN event e    ON e.eventID    = v.eventID
JOIN user u     ON u.userID     = v.userID
JOIN activity a ON a.activityID = v.activityID
ORDER BY e.eventID, u.fullName;


SELECT e.title, e.status, a.name AS finalChoice
FROM event e
LEFT JOIN activity a ON a.activityID = e.finalActivityID;


SELECT a.name, COUNT(v.userID) AS votes
FROM event_result er
JOIN activity a   ON a.activityID = er.activityID
LEFT JOIN vote v  ON v.eventID = er.eventID AND v.activityID = er.activityID
WHERE er.eventID = 1
GROUP BY er.activityID, a.name, a.averagePrice
ORDER BY votes DESC, a.averagePrice ASC;


SELECT a.name, COUNT(v.userID) AS votes
FROM event_result er
JOIN activity a   ON a.activityID = er.activityID
LEFT JOIN vote v  ON v.eventID = er.eventID AND v.activityID = er.activityID
WHERE er.eventID = 1
GROUP BY er.activityID, a.name, a.averagePrice
ORDER BY votes DESC, a.averagePrice ASC
LIMIT 1;


SELECT activityType, COUNT(*) AS howMany, ROUND(AVG(averagePrice), 2) AS avgPrice
FROM activity_with_type
GROUP BY activityType
ORDER BY avgPrice;


SELECT area, COUNT(*) AS howMany
FROM activity
GROUP BY area
HAVING COUNT(*) > 5;


SELECT u.fullName
FROM event e
JOIN group_member gm ON gm.groupID = e.groupID
JOIN user u          ON u.userID   = gm.userID
WHERE e.eventID = 1
  AND NOT EXISTS (SELECT 1 FROM vote v WHERE v.eventID = e.eventID AND v.userID = u.userID);


SELECT name, activityType, averagePrice
FROM activity_with_type x
WHERE averagePrice > (SELECT AVG(averagePrice) FROM activity_with_type y
                      WHERE y.activityType = x.activityType);


SELECT * FROM activity_with_type
WHERE activityType = 'Restaurant' AND area = 'Byblos'
  AND atmosphere = 'Chill' AND averagePrice BETWEEN 15 AND 25;


SELECT name, area, atmosphere, averagePrice
FROM activity_with_type
WHERE activityType = 'Restaurant'
ORDER BY (area = 'Byblos') DESC,
         (atmosphere = 'Chill') DESC,
         (averagePrice > 25) ASC,
         ABS(averagePrice - 15) ASC,
         averagePrice ASC
LIMIT 5;


START TRANSACTION;


INSERT INTO activity (name, area, address, atmosphere, averagePrice, phoneNb)
VALUES ('Test Garden Cafe', 'Batroun', 'Batroun Main St', 'Chill', 11.00, '06-000000');
INSERT INTO restaurant (activityID, cuisineType, hasOutdoorSeating, reservationRequired)
VALUES (LAST_INSERT_ID(), 'Cafe', TRUE, FALSE);
SELECT * FROM activity_with_type WHERE name = 'Test Garden Cafe';


UPDATE activity SET averagePrice = averagePrice * 1.10 WHERE area = 'Beirut';
SELECT name, averagePrice FROM activity WHERE area = 'Beirut';


UPDATE vote SET activityID = 1 WHERE eventID = 1 AND userID = 3;


DELETE FROM user WHERE userID = 5;
SELECT * FROM group_member WHERE userID = 5;   

ROLLBACK;   

