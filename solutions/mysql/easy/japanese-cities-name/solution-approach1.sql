-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/japanese-cities-name/problem?isFullScreen=true
-- Problem     Japanese Cities' Names
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:30 a.m.
-- Technique   simple-select-where-filter
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters the CITY table by matching the COUNTRYCODE column against the literal string JPN to retrieve only the NAME column values.
-- Interview   Before: I would use a loop to check every city. After: The SQL engine performs a linear scan in O(N) time to filter rows where COUNTRYCODE equals JPN, which is the most efficient way to handle this selection.
-- Pitfalls    (1) Failing to use the exact string literal JPN as specified in the problem requirements.  (2) Selecting all columns instead of only the NAME column as requested by the prompt.
-- ──────────────────────────────────────────────────

SELECT NAME 
FROM CITY
WHERE COUNTRYCODE = "JPN";
