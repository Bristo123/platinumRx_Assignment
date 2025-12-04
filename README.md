# Data Analyst Assignment - Completed Project

## Structure
Data_Analyst_Assignment_Completed/
│
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql    # Table creation and sample data for Hotel
│   ├── 02_Hotel_Queries.sql         # Solutions for Hotel Part A (Questions 1-5)
│   ├── 03_Clinic_Schema_Setup.sql   # Table creation and sample data for Clinic
│   └── 04_Clinic_Queries.sql        # Solutions for Clinic Part B (Questions 1-5)
│
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx         # Workbook with ticket & feedback sheets, helper formulas, and instructions
│
├── Python/
│   ├── 01_Time_Converter.py         # convert_minutes implementation + CLI demo
│   └── 02_Remove_Duplicates.py      # remove_duplicates implementation + CLI demo
│
└── README.md

## How to use

### SQL
- Use the schema setup files to create tables and insert sample data in a PostgreSQL (or compatible) DB.
- Run the query files to get answers for each question. Files are standalone and contain comments.

### Spreadsheets
- Open `Ticket_Analysis.xlsx` in Excel (Office 365 recommended for XLOOKUP).
- 'ticket' sheet includes helper columns `same_day_flag` and `same_hour_flag` with formulas pre-populated.
- 'feedbacks' sheet includes `ticket_created_at` formula using XLOOKUP. If your Excel version lacks XLOOKUP, replace with INDEX/MATCH:
  `=INDEX(ticket!B:B, MATCH(A2, ticket!E:E, 0))`

### Python
- Run `python Python/01_Time_Converter.py 130` to see example output.
- Run `python Python/02_Remove_Duplicates.py "mississippi"` to see example output.

## Notes
- Date filtering in SQL uses EXTRACT(YEAR ...) or explicit date ranges (Postgres compatible).
- Adjust sample data as needed for larger testing.

