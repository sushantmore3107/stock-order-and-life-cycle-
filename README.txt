Stock Order Lifecycle and Trade Failure Analysis System
SQL Server (T-SQL)

Run 01-09 in order on a fresh database. Run 10-21 to explore reports.
22 creates the view; 23-24 create indexes.
25 commits a change to sample order 1004, so run it after inspecting the reports.
26-27 require an existing database principal named support_user and sufficient permissions.
Run GRANT and REVOKE separately as needed; REVOKE removes the grant.
The SQL statements are extracted from the supplied guide; USE TradingDB and GO were added to each standalone file after 01.
Scripts have not been executed against a live SQL Server instance.
