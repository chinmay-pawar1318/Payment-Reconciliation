-- Payment reconciliation (fictional sample data)

-- 1. Missing in bank (result: 25)
SELECT COUNT(*) FROM gateway g
LEFT JOIN bank b ON g.txn_id = b.txn_id
WHERE b.txn_id IS NULL;

-- 2. Duplicates in bank (result: 15 rows)
SELECT txn_id, COUNT(*) AS times FROM bank
GROUP BY txn_id HAVING COUNT(*) > 1;

-- 3. Amount mismatches (result: 25 rows)
SELECT g.txn_id, g.amount_inr, b.settled_amount_inr,
       g.amount_inr - b.settled_amount_inr AS difference
FROM gateway g JOIN bank b ON g.txn_id = b.txn_id
WHERE g.amount_inr - b.settled_amount_inr > 0;

-- 4. Settled after more than 2 days (result: 30)
SELECT COUNT(DISTINCT g.txn_id) AS delayed_count
FROM gateway g JOIN bank b ON g.txn_id = b.txn_id
WHERE julianday(b.settlement_date) - julianday(g.txn_date) > 2;
