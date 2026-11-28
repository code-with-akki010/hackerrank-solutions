-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-3/problem?isFullScreen=true
-- Problem     Weather Observation Station 3
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:31 a.m.
-- Technique   distinct-modulo-filtering
-- Time        O(N)
-- Space       O(N)
-- Insight     The query retrieves unique city names by applying a modulo operator to the ID column and filtering for even values.
-- Interview   Before: "How would you filter for even IDs and remove duplicates?" After: "I use the modulo operator with DISTINCT to ensure only unique city names with even IDs are returned, resulting in O(N) time complexity where N is the number of rows in the table."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names if multiple stations share the same name.  (2) Using the wrong modulo operand or operator logic will return odd IDs instead of even IDs.
-- ──────────────────────────────────────────────────

SELECT DISTINCT CITY 
FROM STATION
WHERE ID % 2 = 0;
