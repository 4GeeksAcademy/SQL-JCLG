-- PLEASE READ THIS BEFORE RUNNING THE EXERCISE

-- ⚠️ IMPORTANT: This SQL file may crash due to two common issues: comments and missing semicolons.

-- ✅ Suggestions:
-- 1) Always end each SQL query with a semicolon `;`
-- 2) Ensure comments are well-formed:
--    - Use `--` for single-line comments only
--    - Avoid inline comments after queries
--    - Do not use `/* */` multi-line comments, as they may break execution

-- -----------------------------------------------
-- queries.sql
-- Complete each mission by writing your SQL query
-- directly below the corresponding instruction
-- -----------------------------------------------

SELECT * FROM regions;
SELECT * FROM species;
SELECT * FROM climate;
SELECT * FROM observations;


-- MISSION 1
SELECT *
FROM observations
ORDER BY id ASC
LIMIT 10;



-- MISSION 2
SELECT DISTINCT region_id
FROM observations;


-- MISSION 3
SELECT COUNT(DISTINCT species_id) AS distinct_species_count
FROM observations;



-- MISSION 4
SELECT COUNT(*) AS observations_in_region_2
FROM observations
WHERE region_id = 2;


-- MISSION 5
SELECT COUNT(*) AS observations_on_1998_08_08
FROM observations
WHERE observation_date = '1998-08-08';



-- MISSION 6
SELECT region_id, COUNT (*) as observation_count
FROM observations
GROUP BY region_id
ORDER BY observation_count DESC 
LIMIT 1;


-- MISSION 7
SELECT species_id, COUNT (*) AS observation_count
FROM observations
GROUP BY species_id
ORDER BY observation_count DESC
LIMIT 5;


-- MISSION 8
SELECT species_id, COUNT(*) AS observation_count
FROM observations
GROUP BY species_id
HAVING COUNT(*) < 5
ORDER BY observation_count ASC;


SELECT observer, COUNT(*) AS observers_count
FROM observations
GROUP BY observer
ORDER BY observers_count DESC
LIMIT 10

SELECT
  o.id,
  o.observation_date,
  o.region_id,
  r.name AS region_name
FROM observations AS o
JOIN regions AS r
  ON o.region_id = r.id
LIMIT 20;


SELECT
  o.id,
  o.observation_date,
  o.species_id,
  s.scientific_name
FROM observations AS o
JOIN species AS s
  ON o.species_id = s.id
LIMIT 20;


SELECT
  region_name,
  scientific_name,
  observation_count
FROM (
  SELECT
    r.name AS region_name,
    s.scientific_name,
    COUNT(*) AS observation_count,
    ROW_NUMBER() OVER (
      PARTITION BY r.id
      ORDER BY COUNT(*) DESC
    ) AS rn
  FROM observations AS o
  JOIN regions AS r
    ON o.region_id = r.id
  JOIN species AS s
    ON o.species_id = s.id
  GROUP BY r.id, r.name, s.id, s.scientific_name
) AS ranked
WHERE rn = 1
ORDER BY observation_count DESC;


INSERT INTO observations (species_id, region_id, observer, observation_date, latitude, longitude, count)
VALUES (506, 2, 'Test Analyst', '1998-08-08', -33.8688, 151.2093, 1);

UPDATE species
SET scientific_name = 'Zenaida auriculata'
WHERE id = 12;

DELETE FROM observations
WHERE id = 501;
