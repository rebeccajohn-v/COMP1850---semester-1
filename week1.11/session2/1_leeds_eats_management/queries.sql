-- ======================================================================
-- queries.sql: get each query working here before you put it in Python
--
-- Open the database in this folder:   sqlite3 leeds_eats.db
-- Run this file:                       .read queries.sql
--
-- Work on one query at a time!
--
-- Where Python will use a ?, put a real value here for testing, e.g.
-- WHERE cuisine = 'Thai'. Swap it for ? when you copy the query across.
--
-- To try an UPDATE, INSERT or DELETE without keeping the change, wrap it in a transaction:
--     BEGIN;
--     UPDATE ... ;
--     SELECT ... ;      -- check it did what you expected
--     ROLLBACK;         -- undo it
-- ======================================================================

.headers on
.mode column
PRAGMA foreign_keys = ON;

-- Write your own below, test them out, then put them in your python!
BEGIN;
SELECT order_id, driver_id FROM orders WHERE order_id = 10;
UPDATE orders SET driver_id = 7 WHERE order_id = 1001;
SELECT order_id, driver_id FROM orders WHERE order_id = 1001;
ROLLBACK;