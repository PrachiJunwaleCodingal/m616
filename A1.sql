
CREATE TABLE IF NOT EXISTS Restaurant (
  name TEXT,
  neighborhood TEXT,
  cuisine TEXT,
  review REAL,
  price TEXT,
  health TEXT
);

INSERT INTO Restaurant (name, neighborhood, cuisine, review, price, health)
VALUES
  ('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$', 'A'),
  ('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),
  ('Pocha', 'Midtown', 'Pizza', 4.0, '$$$', 'B'),
  ('Lighthouse', 'Queens', 'Chinese', 3.9, '$', 'A'),
  ('Minca', 'Downtown', 'American', 4.6, '$$$', ''),
  ('Marea', 'Chinatown', 'Chinese', 3.0, '$$', ''),
  ('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$', 'B'),
  ('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$', 'A'),
  ('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');


SELECT DISTINCT neighborhood
FROM Restaurant;

SELECT DISTINCT cuisine
FROM Restaurant;

SELECT *
FROM Restaurant
WHERE cuisine = 'Chinese';

SELECT *
FROM Restaurant
WHERE review >= 4.0;

SELECT *
FROM Restaurant
WHERE cuisine = 'Italian'
  AND price IN ('$$', '$$$');


SELECT *
FROM Restaurant
WHERE price = '$$$';

-- 7) Restaurant name contains "Candy"
SELECT *
FROM Restaurant
WHERE name LIKE '%Candy%';

-- 8) Restaurants in Midtown, Downtown, or Chinatown
SELECT *
FROM Restaurant
WHERE neighborhood IN ('Midtown', 'Downtown', 'Chinatown');

-- 9) Health grade pending (empty value)
SELECT *
FROM Restaurant
WHERE health = '' OR health IS NULL;

-- 10) Top 4 restaurants based on reviews
SELECT *
FROM Restaurant
ORDER BY review DESC
LIMIT 4;