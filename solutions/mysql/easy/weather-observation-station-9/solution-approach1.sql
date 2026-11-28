-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-9/problem?isFullScreen=true
-- Problem     Weather Observation Station 9
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:34 a.m.
-- Technique   regex-like-pattern-exclusion
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by excluding those starting with any of the five vowels using a series of negated pattern matching conditions.
-- Interview   Before: "How would you filter rows based on multiple starting characters?" After: "I use the DISTINCT keyword to remove duplicates and a series of NOT LIKE clauses to exclude vowels, resulting in O(N) time complexity where N is the number of rows in the STATION table."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names, violating the problem requirement.  (2) Forgetting to include all five vowels (A, E, I, O, U) in the exclusion logic leads to incorrect filtering.  (3) Using LIKE instead of NOT LIKE incorrectly includes cities starting with vowels.
-- ──────────────────────────────────────────────────

SELECT DISTINCT CITY
FROM STATION 
WHERE CITY NOT LIKE 'A%'
AND CITY NOT LIKE 'E%'
AND CITY NOT LIKE 'I%'
AND CITY NOT LIKE 'O%'
AND CITY NOT LIKE 'U%';
