-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-7/problem?isFullScreen=true
-- Problem     Weather Observation Station 7
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:33 a.m.
-- Technique   distinct-pattern-matching-or
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by checking if the final character matches any of the five specified vowels using pattern matching.
-- Interview   Before: "How would you extract unique city names ending in specific characters?" After: "I used the DISTINCT keyword to remove duplicates and a series of LIKE conditions to identify vowels, resulting in O(N) time complexity where N is the number of rows in the table."
-- Pitfalls    (1) Failing to use the DISTINCT keyword results in duplicate city names, violating the problem requirement.  (2) Using incorrect wildcard placement in the LIKE operator would match characters other than the final letter.
-- ──────────────────────────────────────────────────

SELECT DISTINCT CITY
FROM STATION
WHERE CITY LIKE '%A'
OR CITY LIKE '%E'
OR CITY LIKE '%I'
OR CITY LIKE '%O'
OR CITY LIKE '%U';
