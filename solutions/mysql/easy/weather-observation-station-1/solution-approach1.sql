-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-1/problem?isFullScreen=true
-- Problem     Weather Observation Station 1
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:31 a.m.
-- Technique   simple-select-projection
-- Time        O(N)
-- Space       O(N)
-- Insight     The query performs a direct projection of the specified columns from the entire STATION table without filtering or sorting.
-- Interview   Before: "How do I retrieve specific columns from a table?" After: "Use the SELECT statement followed by the column names. This operation has O(N) time complexity as it scans all N rows in the STATION table to return the requested CITY and STATE data."
-- Pitfalls    (1) Selecting columns in the wrong order relative to the problem requirements.  (2) Including extra columns not requested in the problem statement.  (3) Failing to account for potential duplicate rows if the problem required distinct values.
-- ──────────────────────────────────────────────────

SELECT CITY , STATE
FROM STATION;
