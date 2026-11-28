-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/japanese-cities-attributes/problem?isFullScreen=true
-- Problem     Japanese Cities' Attributes
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:29 a.m.
-- Technique   select-star-where-clause
-- Time        O(N)
-- Space       O(N)
-- Insight     The query retrieves all columns for every row in the CITY table that satisfies the equality condition on the COUNTRYCODE column.
-- Interview   Before: "How would you filter rows based on a specific attribute?" After: "I would use a WHERE clause to filter the result set. This operation has O(N) time complexity, where N is the number of rows in the table, as it requires a full scan to identify all records matching the JPN code."
-- Pitfalls    (1) Using double quotes for string literals may cause syntax errors in strict SQL modes that require single quotes.  (2) Selecting all columns with asterisk can lead to performance degradation if the table contains large text or blob fields.
-- ──────────────────────────────────────────────────

SELECT *
FROM CITY
WHERE COUNTRYCODE = "JPN";
