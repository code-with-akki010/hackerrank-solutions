-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-10/problem?isFullScreen=true
-- Problem     Weather Observation Station 10
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:34 a.m.
-- Technique   distinct-not-like-pattern-matching
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by excluding those ending in any of the five standard vowels using a series of negative pattern matching conditions.
-- Interview   Before: "How would you filter rows based on character suffixes?" After: "I used the NOT LIKE operator with wildcard patterns to exclude vowels at the end of strings. This approach runs in O(N) time, where N is the number of rows, and ensures uniqueness with DISTINCT."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names, violating the problem requirement.  (2) Forgetting to include all five vowels in the negative pattern matching logic leads to incorrect filtering results.  (3) Assuming case-insensitivity without verifying the database collation settings can lead to missing cities that end in uppercase vowels.
-- ──────────────────────────────────────────────────

SELECT DISTINCT CITY
FROM STATION
WHERE CITY NOT LIKE '%A'
AND CITY NOT LIKE '%E'
AND CITY NOT LIKE '%I'
AND CITY NOT LIKE '%O'
AND CITY NOT LIKE '%U';
