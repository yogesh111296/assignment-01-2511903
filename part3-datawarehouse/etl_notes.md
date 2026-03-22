\## ETL Decisions



\### Decision 1 — Standardizing Date Formats

Problem: The raw dataset had inconsistent date formats such as DD-MM-YYYY and MM/DD/YYYY, making it difficult to analyze data by time.

Resolution: All dates were converted into a standard YYYY-MM-DD format and stored in the dim\_date table with separate month and year fields for easier querying.



\### Decision 2 — Handling NULL Values

Problem: Some records had NULL values in important fields like quantity and total\_amount, which could affect analysis results.

Resolution: NULL values were either removed or replaced with default values (e.g., 0 for quantity) to ensure consistency and avoid calculation errors.



\### Decision 3 — Fixing Category Inconsistencies

Problem: Product categories were written in different formats such as "electronics", "ELECTRONICS", and "Electronics".

Resolution: All category values were standardized to proper case (e.g., "Electronics", "Clothing", "Groceries") to maintain consistency in reporting.

