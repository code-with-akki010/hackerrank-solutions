-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-the-select-query-2/problem?isFullScreen=true
-- Problem     Revising the Select Query II
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:26 a.m.
-- Technique   conditional-projection-filtering
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters the CITY table by applying a logical conjunction to the POPULATION and COUNTRYCODE columns before projecting only the NAME attribute.
-- Interview   Before: "How would you retrieve specific city names based on multiple criteria?" After: "I use a SELECT statement with a WHERE clause combining population and country code filters. This runs in O(N) time, where N is the number of rows in the table, ensuring only records matching the USA criteria and the 120,000 population threshold are returned."
-- Pitfalls    (1) Using an incorrect comparison operator like >= instead of > for the population threshold.  (2) Failing to use the exact string literal 'USA' for the CountryCode filter.  (3) Selecting all columns instead of only the NAME field as required by the problem statement.
-- ──────────────────────────────────────────────────

SELECT NAME 
FROM CITY 
WHERE POPULATION > 120000 AND COUNTRYCODE = "USA";
