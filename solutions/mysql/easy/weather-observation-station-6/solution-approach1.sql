-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-6/problem?isFullScreen=true
-- Problem     Weather Observation Station 6
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:33 a.m.
-- Technique   regex-like-pattern-matching
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by checking if the first character matches any vowel using the SQL LIKE operator with wildcard patterns.
-- Interview   Before: "I would use a series of OR conditions to check the first letter." After: "Using DISTINCT with LIKE patterns ensures O(N) time complexity while correctly handling the requirement to exclude duplicate city names starting with vowels."
-- Pitfalls    (1) Failing to use the DISTINCT keyword results in duplicate city names in the output.  (2) Forgetting that SQL LIKE is case-insensitive in many default configurations might lead to unexpected results if the database collation is case-sensitive.
-- ──────────────────────────────────────────────────

SELECT DISTINCT CITY
FROM STATION
WHERE CITY LIKE 'A%'
OR CITY LIKE 'E%'
OR CITY LIKE 'I%'
OR CITY LIKE 'O%'
OR CITY LIKE 'U%';
