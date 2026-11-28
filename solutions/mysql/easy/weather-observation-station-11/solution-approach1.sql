-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-11/problem?isFullScreen=true
-- Problem     Weather Observation Station 11
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:20 a.m.
-- Technique   regex-like-pattern-matching
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters city names by applying a logical disjunction to the negation of vowel-based start and end conditions, ensuring unique results via the DISTINCT keyword.
-- Interview   Before: "How would you filter strings based on multiple character constraints?" After: "I used a logical OR between two negated pattern sets to identify cities that fail either the start or end vowel check. This O(N) approach efficiently handles duplicates using DISTINCT."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names, violating the problem requirement.  (2) Incorrectly using AND instead of OR in the WHERE clause, which would only return cities that fail both conditions simultaneously.
-- ──────────────────────────────────────────────────

SELECT DISTINCT CITY
FROM STATION 
WHERE NOT( CITY LIKE 'A%'
OR CITY LIKE 'E%'
OR CITY LIKE 'I%'
OR CITY LIKE 'O%'
OR CITY LIKE 'U%')
OR
NOT( CITY LIKE '%A'
OR CITY LIKE '%E'
OR CITY LIKE '%I'
OR CITY LIKE '%O'
OR CITY LIKE '%U');
