-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-8/problem?isFullScreen=true
-- Problem     Weather Observation Station 8
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:34 a.m.
-- ──────────────────────────────────────────────────

SELECT DISTINCT CITY
FROM STATION 
WHERE CITY LIKE 'A%A'
OR CITY LIKE 'A%E'
OR CITY LIKE 'A%I'
OR CITY LIKE 'A%O'
OR CITY LIKE 'A%U'
OR CITY LIKE 'E%E'
OR CITY LIKE 'E%A'
OR CITY LIKE 'E%I'
OR CITY LIKE 'E%O'
OR CITY LIKE 'E%U'
OR CITY LIKE 'I%I'
OR CITY LIKE 'I%A'
OR CITY LIKE 'I%E'
OR CITY LIKE 'I%O'
OR CITY LIKE 'I%U'
OR CITY LIKE 'O%O'
OR CITY LIKE 'O%A'
OR CITY LIKE 'O%E'
OR CITY LIKE 'O%I'
OR CITY LIKE 'O%U'
OR CITY LIKE 'U%U'
OR CITY LIKE 'U%A'
OR CITY LIKE 'U%E'
OR CITY LIKE 'U%I'
OR CITY LIKE 'U%O';
