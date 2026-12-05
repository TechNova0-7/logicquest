# LogicQuest Database

## Database Information
- **Database Name:** `logicquest_db`
- **Database:** PostgreSQL 19
- **Backup Format:** Plain SQL
- **Backup File:** `logicquest_backup.sql`

## Database Tables

The database contains seven tables:

1. `subjects` – Stores learning subjects.
2. `phases` – Stores learning phases under each subject.
3. `levels` – Stores levels under each phase.
4. `challenges` – Stores Python programming questions.
5. `challenge_examples` – Stores sample inputs and expected outputs.
6. `test_cases` – Stores test cases used to evaluate submitted code.
7. `hints` – Stores hints for programming challenges.

## Database Content
- 1 subject
- 6 phases
- 29 levels
- 290 Python challenges
- 290 sample examples
- 873 test cases
- Hints table created and populated: 580 hints (2 progressive hints for each of the 290 challenges)

## Backup and Restore

The SQL backup is available in this folder:

`logicquest_backup.sql`

To restore the database, first create a PostgreSQL database named `logicquest_db`, then execute the backup using:

```bash
psql -U postgres -d logicquest_db -f logicquest_backup.sql
```

## Notes
- Challenge difficulty is currently left NULL because it was not specified in the source PDF.
- Challenge status is set to `draft`.
- Sample examples and test cases are proposed based on the problem statements and should be reviewed by the team.

## Hosted Database – Supabase

The LogicQuest PostgreSQL database is hosted on Supabase.

For hosted database connection details, migration instructions, backup and restore steps, security information, and verification results, refer to:

[Supabase Migration Guide](SUPABASE_MIGRATION.md)

The backend team should connect using the Supabase Session Pooler. Store the database connection string in a local `.env` file and never commit credentials to GitHub.