-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-4/problem?isFullScreen=true
-- Problem     Weather Observation Station 4
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:32 a.m.
-- Technique   aggregate-difference-query
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the difference between the total count of city entries and the count of unique city entries by subtracting the result of two aggregate functions.
-- Interview   Before: "How would you find the number of duplicate city names in the table?" After: "I would subtract the count of distinct city names from the total count of city entries, resulting in an O(N) time complexity where N is the number of rows in the STATION table."
-- Pitfalls    (1) Failing to account for NULL values in the CITY column, as COUNT(CITY) excludes them while COUNT(DISTINCT CITY) also ignores them.  (2) Assuming the result is always positive when the table could contain zero or one record.
-- ──────────────────────────────────────────────────

SELECT (COUNT(CITY) - COUNT(DISTINCT CITY))
FROM STATION;
