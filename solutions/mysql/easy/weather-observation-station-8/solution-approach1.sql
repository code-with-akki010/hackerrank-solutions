-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-8/problem?isFullScreen=true
-- Problem     Weather Observation Station 8
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:34 a.m.
-- Technique   regex-like-pattern-matching
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters city names by checking if the first and last characters belong to the set of vowels using explicit pattern matching.
-- Interview   Before: "How would you filter strings based on specific start and end characters?" After: "I used the LIKE operator with wildcard patterns to identify cities starting and ending with vowels. This approach runs in O(N) time, where N is the number of rows, ensuring unique results via DISTINCT."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names if the table contains multiple entries for the same city.  (2) Omitting any of the 25 possible vowel combinations leads to incomplete result sets.  (3) Assuming case-insensitivity without verifying the database collation settings.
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
