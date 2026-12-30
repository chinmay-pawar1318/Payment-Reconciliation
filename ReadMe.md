# Payment Reconciliation: Gateway vs Bank

**A practice project on 1,000 fictional transactions, using Excel and SQL.**

## The problem
A payment can show as successful at the gateway while the bank record is missing, repeated, short or late. Reconciliation finds these cases so they can be followed up.

## Results
| Check | Found |
|---|---|
| Missing in bank records | **25** (₹1,22,339) |
| Duplicate bank entries | **15** |
| Amount mismatches | **25** (₹1,045 short) |
| Settled after more than 2 days | **30** |

The counts matched in both Excel and SQL.

## Screenshots
### Excel results
![Excel results](excel_results.png)

### Missing transactions by merchant
![Pivot table](pivot_missing.png)

### SQL: delayed settlements
![SQL query](sql_delayed.png)

## How I did it
- **Excel:** COUNTIF, VLOOKUP, SUMIF and a PivotTable
- **SQL:** LEFT JOIN, JOIN, GROUP BY, HAVING and julianday

## What I would do next at work
| Finding | Next step |
|---|---|
| Missing | Check settlement timing and status, then raise it with the bank |
| Duplicate | Confirm whether money moved twice or only the record repeated |
| Mismatch | Check fees, refunds and adjustments, then escalate |
| Delayed | Check holidays and settlement terms, then follow up |

## Files
- `Payment Reconciliation.xlsx`: Excel working
- `reconciliation.sql`: SQL queries
- `gateway.csv`, `bank.csv`: sample data

*All data is made up. No real customer or company information is used.*
