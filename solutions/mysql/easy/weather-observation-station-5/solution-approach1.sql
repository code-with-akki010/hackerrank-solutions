-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-5/problem?isFullScreen=true
-- Problem     Weather Observation Station 5
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:32 a.m.
-- Technique   order-by-length-and-lexicographical
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query sorts the dataset by string length and then alphabetically to isolate the extreme values at the top of the result set.
-- Interview   Before: "How would you find the shortest and longest city names?" After: "I use two separate queries with ORDER BY length and then city name, limiting to one result each. This achieves O(N log N) time complexity while correctly handling the tie-breaking rule for alphabetical order."
-- Pitfalls    (1) Failing to include the secondary alphabetical sort order when multiple cities share the same minimum or maximum length.  (2) Assuming a single query is required when the problem statement explicitly allows two separate queries.
-- ──────────────────────────────────────────────────

SELECT CITY , LENGTH(CITY)
FROM  STATION
ORDER BY LENGTH(CITY) ASC, CITY ASC
LIMIT 1;

SELECT CITY , LENGTH(CITY)
FROM  STATION
ORDER BY LENGTH(CITY) DESC, CITY ASC
LIMIT 1;
