-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-the-select-query/problem?isFullScreen=true
-- Problem     Revising the Select Query I
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-11-29, 03:25 a.m.
-- Technique   select-where-clause-filtering
-- Time        O(N)
-- Space       O(1)
-- Insight     The query retrieves all columns for rows in the CITY table that satisfy both the population threshold and the country code criteria.
-- Interview   Before: "I would iterate through the table and check each row manually." After: "Using a SQL WHERE clause allows the database engine to filter rows efficiently in O(N) time, ensuring only records with population greater than 100,000 and CountryCode 'USA' are returned."
-- Pitfalls    (1) Using incorrect comparison operators like >= instead of > for the population threshold.  (2) Failing to use the exact string literal 'USA' for the CountryCode filter.  (3) Selecting specific columns instead of using the wildcard * to return all columns as required.
-- ──────────────────────────────────────────────────

SELECT * 
FROM CITY
WHERE POPULATION > 100000 AND COUNTRYCODE = "USA";
