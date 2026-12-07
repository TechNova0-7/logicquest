# LogicQuest – Supabase Database Migration

## 1. Overview

LogicQuest is a gamified Python learning platform.

The project's PostgreSQL database was initially developed and tested locally using PostgreSQL and pgAdmin 4.

The database has now been successfully migrated to Supabase PostgreSQL.

### Database Information

- **Local database name:** `logicquest_db`
- **Local PostgreSQL version:** 19
- **Hosted database name:** `postgres`
- **Hosted database:** Supabase PostgreSQL
- **Hosted PostgreSQL version:** 17.12
- **Supabase project:** `logicquest`
- **Region:** Mumbai, India (`ap-south-1`)
- **Connection method:** Session Pooler (IPv4)
- **SSL:** Required

**Important:** `logicquest_db` is the database name used in the local PostgreSQL installation. The hosted Supabase database name is `postgres`. These are two different database names in two different environments.

This document describes the database architecture, migration process, connection configuration, verification results, and instructions for the backend team.

## 2. Database Architecture

The database uses the PostgreSQL `public` schema.

It contains seven tables:

| Table | Records | Description |
|---|---:|---|
| subjects | 1 | Learning subjects |
| phases | 6 | Learning phases |
| levels | 29 | Levels within phases |
| challenges | 290 | Python programming challenges |
| challenge_examples | 190 | Challenge input/output examples |
| test_cases | 873 | Challenge evaluation test cases |
| hints | 580 | Hints for challenges |
| **Total** | **1,969** | |

### Table Relationships

The main learning hierarchy is:

`subjects → phases → levels → challenges`

Supporting tables:

- `challenge_examples` stores challenge examples.
- `test_cases` stores evaluation test cases.
- `hints` stores challenge hints.

The examples, test cases, and hints tables have foreign keys referencing challenges with `ON DELETE CASCADE`.

Other foreign key relationships use restrictive deletion behaviour.

### Database Constraints

The database contains:

- 7 primary key constraints.
- 6 foreign key constraints.
- 7 unique constraints.
- 2 check constraints.

Check constraints:

- Challenge status: `draft`, `review`, `published`.
- Difficulty: `Easy`, `Medium`, `Hard`, or `NULL`.

### Defaults and Sequences

The database uses serial sequences and the following defaults:

- Status: `draft`
- Created timestamp: `CURRENT_TIMESTAMP`
- Hidden test case flag: `false`

## 3. Supabase Connection Configuration

The hosted LogicQuest database is named `postgres` in Supabase.

Connection method: Session Pooler.

Connection parameters:

| Parameter | Value |
|---|---|
| Host | `aws-0-ap-south-1.pooler.supabase.com` |
| Port | `5432` |
| Database | `postgres` |
| Username | `postgres.tdxhtgrhzgqgkzqmmnyc` |
| SSL mode | `require` |

The database password must be supplied securely through an environment variable.

Never commit database credentials to GitHub.

### DATABASE_URL Format

```env
DATABASE_URL=postgresql+psycopg://postgres.tdxhtgrhzgqgkzqmmnyc:YOUR_PASSWORD@aws-0-ap-south-1.pooler.supabase.com:5432/postgres?sslmode=require
```

Replace `YOUR_PASSWORD` with the actual database password in your local environment configuration.

Do not put the real password in this documentation.

## 4. Local Database Backup

The local PostgreSQL database `logicquest_db` was backed up using PostgreSQL `pg_dump`.

Backup file:

`logicquest_db.backup`

Backup location used:

`C:\Users\arock\Downloads\logicquest_db.backup`

Command:

```bash
pg_dump -h localhost -p 5432 -U postgres -d logicquest_db -Fc --no-owner --no-privileges -f logicquest_db.backup
```

The backup was created in PostgreSQL custom format.

The backup was checked and contained:

- 7 table data entries.
- 7 sequence set entries.
- 6 foreign key entries.

## 5. Restoring the Database to Supabase

The local database backup was restored into the empty `public` schema of the hosted Supabase database named `postgres`.

The restore used:

```bash
pg_restore --no-owner --no-privileges --single-transaction --exit-on-error -h aws-0-ap-south-1.pooler.supabase.com -p 5432 -U postgres.tdxhtgrhzgqgkzqmmnyc -d postgres logicquest_db.backup
```

The database password was supplied securely when prompted.

The initial restore completed successfully.

A subsequent restore attempt reported that objects already existed. This was expected because the first restore had already populated the database.

Do not rerun the restore against an already populated database without checking the target first.

## 6. Migration Verification Results

The migration was verified on 5 December 2026.

### Row Counts

| Table | Verified records |
|---|---:|
| subjects | 1 |
| phases | 6 |
| levels | 29 |
| challenges | 290 |
| challenge_examples | 190 |
| test_cases | 873 |
| hints | 580 |

### Constraint Verification

| Constraint | Verified count |
|---|---:|
| Primary keys | 7 |
| Foreign keys | 6 |
| Unique constraints | 7 |
| Check constraints | 2 |

### Sequence Verification

All seven sequences were checked:

- subjects
- phases
- levels
- challenges
- challenge_examples
- test_cases
- hints

Verified sequence values included:

- subjects: 1
- phases: 6
- levels: 29
- challenges: 290
- challenge_examples: 197
- test_cases: 876
- hints: 580

### Default Verification

All 10 expected defaults were verified.

### CRUD and Relationship Testing

The following operations were tested using a self-rolling-back database test:

- INSERT
- SELECT
- UPDATE
- DELETE
- Foreign key enforcement
- Unique constraint enforcement
- Check constraint enforcement
- Cascade deletion
- Restrict deletion

All tests passed.

The transaction was rolled back, so the original database records remained unchanged.

## 7. Database Security

Row Level Security (RLS) was enabled on all seven tables.

No RLS policies have been created yet.

The database owner role is `postgres`.

Security verification:

- SSL connection tested successfully.
- TLS version: TLS 1.3.
- PostgreSQL owner access verified.
- Anonymous role access to `test_cases` denied as intended.
- Hidden test cases are not granted to the anonymous role.

Never grant anonymous users direct access to hidden test cases.

The backend team must implement appropriate authentication and authorization before exposing database operations.

## 8. Instructions for the Backend Team

The backend team can connect to the hosted Supabase PostgreSQL database named `postgres` through the `DATABASE_URL` environment variable.

Example `.env`:

```env
DATABASE_URL=postgresql+psycopg://USERNAME:PASSWORD@HOST:5432/postgres?sslmode=require
```

For a SQLAlchemy backend using psycopg 3, an example connection setup is:

```python
import os

from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

DATABASE_URL = os.getenv("DATABASE_URL")

engine = create_engine(
    DATABASE_URL,
    pool_pre_ping=True,
)

SessionLocal = sessionmaker(
    autocommit=False,
    autoflush=False,
    bind=engine,
)
```

Install the required packages if they are not already installed:

```bash
pip install sqlalchemy "psycopg[binary]"
```

Important instructions:

1. Read the database URL from environment variables.
2. Never hardcode credentials.
3. Use the existing database schema and relationships.
4. Do not automatically drop or recreate existing tables.
5. Do not run `Base.metadata.create_all()` as a production schema initialization strategy.
6. Do not automatically insert duplicate seed data.
7. Use database sessions properly.
8. Keep hidden test case access restricted to trusted backend operations.
9. Use the Session Pooler connection details provided above.
10. Do not expose the database URL to the React frontend.
11. Use a dedicated database role for the backend application with only the permissions it requires. Avoid using the PostgreSQL owner account as the application's regular database user.
The backend is not yet implemented. These are integration instructions for the backend team.

## 9. Common Errors and Solutions

| Error | Possible solution |
|---|---|
| Connection timeout | Check network access and use Session Pooler |
| IPv6 connection failure | Use the IPv4-compatible Session Pooler |
| Password authentication failed | Verify the Supabase database password |
| SSL required | Add `sslmode=require` |
| Relation already exists | Check whether the database was already restored |
| Permission denied | Review PostgreSQL grants and RLS policies |
| Duplicate key error | Check sequence values and existing records |

## 10. Known Future Database Issue

The following issue is separate from the Supabase migration:

- `challenge_examples` currently contains 190 records for 290 challenges.
- Challenges 191–290 do not currently have examples.
- Some existing examples contradict their corresponding test case formats or expected outputs.

Examples requiring future review include:

- Q39: Example output discrepancy (275 versus 850).
- Q82: Example output discrepancy (58 versus 57).
- Q100: Pattern-related example.
- Q108: Example output discrepancy (8 versus 13).
- Input format differences involving newlines and space-separated values.

These issues should be reviewed and corrected in a separate database content update.

## 11. Migration Status

**Supabase database migration: COMPLETED AND VERIFIED**

Completed:

- Local PostgreSQL backup.
- Supabase project creation.
- Database restoration.
- Table and record verification.
- Constraint and sequence verification.
- Default verification.
- CRUD testing.
- Foreign key and deletion behaviour testing.
- RLS enablement.
- SSL connectivity verification.
- Hidden test case access verification.

The backend integration remains a separate task for the backend development team.

---

**Database documentation maintained by:** LogicQuest Database Team Member

**Migration date:** 5 December 2026