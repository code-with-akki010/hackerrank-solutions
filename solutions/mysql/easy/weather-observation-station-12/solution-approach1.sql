-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-12/problem?isFullScreen=true
-- Problem     Weather Observation Station 12
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 07:16 p.m.
-- Technique   regex-like-pattern-filtering
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters the result set by excluding strings that start or end with any vowel using a series of negative pattern matching conditions.
-- Interview   Before: How would you filter out cities starting or ending with vowels? After: I used DISTINCT to remove duplicates and a series of NOT LIKE patterns to exclude vowels at both boundaries, resulting in O(N) time complexity.
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names, violating the problem requirement.  (2) Forgetting to exclude both starting and ending vowels leads to incorrect filtering results.  (3) Case sensitivity in SQL might cause issues if the database collation is case-sensitive and the data contains lowercase vowels.
-- ──────────────────────────────────────────────────

SELECT DISTINCT CITY
FROM STATION
WHERE CITY NOT LIKE 'A%'
AND CITY NOT LIKE 'E%'
AND CITY NOT LIKE 'I%'
AND CITY NOT LIKE 'O%'
AND CITY NOT LIKE 'U%'
AND CITY NOT LIKE '%A'
AND CITY NOT LIKE '%E'
AND CITY NOT LIKE '%I'
AND CITY NOT LIKE '%O'
AND CITY NOT LIKE '%U';
