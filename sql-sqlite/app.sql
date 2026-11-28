BEGIN;

CREATE TEMP TABLE _Variables(
    ST INT,
    ET INT,
    REMAINDER INTEGER,
    COMPLETED INTEGER
);

SELECT '==========================';
SELECT 'sql - sqlite';
INSERT INTO _Variables (ST) VALUES (CAST((julianday('now') - 2440587.5)*86400000 AS INTEGER));
WITH RECURSIVE totals(i, remainder, completed) AS (
    VALUES(0, 0, 0)
    UNION ALL
    SELECT i + 1,
           CASE WHEN remainder + i + 1 >= 1000000000000
                THEN remainder + i + 1 - 1000000000000
                ELSE remainder + i + 1 END,
           CASE WHEN remainder + i + 1 >= 1000000000000
                THEN completed + 1000000000000
                ELSE completed END
    FROM totals
    WHERE i < 100000000
)
UPDATE _Variables
SET (REMAINDER, COMPLETED) = (
    SELECT remainder, completed FROM totals WHERE i = 100000000
);

UPDATE _Variables SET ET = CAST((julianday('now') - 2440587.5)*86400000 AS INTEGER);

SELECT REMAINDER + COMPLETED FROM _Variables;
SELECT (ET - ST) / 1000.0 FROM _Variables;

END;
