-- UNION, INTERSECT, EXCEPT (sets)
-- Stack results on top of each other, or keep what two queries share or differ on.

-- === routes ===

-- Step 1: UNION stacks the two lists and removes duplicates: every airport that appears at either end of a route.
SELECT origin AS airport FROM routes
UNION
SELECT destination FROM routes
ORDER BY airport;

-- Step 2: UNION ALL keeps duplicates, so it is faster and the count is the full 2 x 5,366 rows.
SELECT COUNT(*) AS rows_kept
FROM (
  SELECT origin AS airport FROM routes
  UNION ALL
  SELECT destination FROM routes
);

-- Step 3: INTERSECT keeps only rows that appear in both queries: airports that both send and receive flights.
SELECT origin AS airport FROM routes
INTERSECT
SELECT destination FROM routes
ORDER BY airport;

-- Step 4: EXCEPT keeps rows from the first query that are NOT in the second: places you can fly to from SFO but not from LAX.
SELECT destination FROM routes WHERE origin = 'SFO'
EXCEPT
SELECT destination FROM routes WHERE origin = 'LAX'
ORDER BY destination;

-- Step 5: Add a literal label column so you can tell which query each row came from. Column names come from the first SELECT.
SELECT 'hot' AS kind, date, temp_max AS temp
FROM weather WHERE temp_max >= 34
UNION ALL
SELECT 'cold', date, temp_min
FROM weather WHERE temp_min <= 6
ORDER BY date;

-- Challenge: Which airports can you fly to from both SFO and LAX? Return the destination codes.
-- Solution:
SELECT destination FROM routes WHERE origin = 'SFO' INTERSECT SELECT destination FROM routes WHERE origin = 'LAX';
