-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/select-by-id/problem?isFullScreen=true
-- Problem     Select By ID
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:28 a.m.
-- Technique   select-where-clause
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters the CITY table to return all columns for the row matching the specific ID 1661.
-- Interview   Before: "How would you retrieve a specific record by its primary key?" After: "I would use a SELECT statement with a WHERE clause to filter by the ID, which runs in O(N) time complexity for a full table scan."
-- Pitfalls    (1) Failing to include all columns by using SELECT * instead of specific column names if required by schema constraints.  (2) Assuming the ID column is indexed, as the O(N) time complexity reflects a standard linear scan in the absence of an index.
-- ──────────────────────────────────────────────────

SELECT *
FROM CITY
WHERE ID = 1661;
