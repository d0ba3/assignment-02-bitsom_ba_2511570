\## ETL Decisions



\### Decision 1 — Standardizing Date Formats



Problem: The raw data had multiple date formats like "29/08/2023", "12-12-2023", and "2023-02-05". This makes grouping by month or year unreliable.

Resolution: I converted all dates into a single format (YYYY-MM-DD). This ensures consistent time-based analysis and avoids errors in queries.



\### Decision 2 — Fixing Category Casing



Problem: Product categories appeared in different cases like "electronics", "Electronics", and "ELECTRONICS".
This would split the same category into multiple groups during analysis.

Resolution: I standardized all category values to proper case (e.g., "Electronics"). This ensures correct aggregation and cleaner reports.



\### Decision 3 — Handling Missing or Incomplete Values



Problem: Some fields had NULL or missing values, which could break calculations like total sales.

Resolution: I either removed incomplete records or filled missing values with reasonable defaults where possible.
This ensures calculations remain accurate and the dataset is usable.

