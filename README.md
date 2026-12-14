# SQL Learning Guide

A practical introduction to SQL (Structured Query Language) for querying and managing relational databases.

## Table of Contents

- [Prerequisites](#prerequisites)
- [Core Concepts](#core-concepts)
- [Basic Queries](#basic-queries)
- [Filtering and Sorting](#filtering-and-sorting)
- [Joins](#joins)
- [Aggregation](#aggregation)
- [Data Modification](#data-modification)
- [Schema and Constraints](#schema-and-constraints)
- [Indexes](#indexes)
- [Transactions](#transactions)
- [Practice Resources](#practice-resources)
- [Next Steps](#next-steps)

## Prerequisites

No programming experience is required, but familiarity with tables, columns, and rows is helpful.

Popular SQL database engines include:

- PostgreSQL
- MySQL
- SQLite
- Microsoft SQL Server

For a lightweight setup, SQLite is a good choice:

```bash
sqlite3 example.db
```

## Core Concepts

| Concept | Description |
| --- | --- |
| Database | A container for tables and other database objects |
| Table | A structured collection of rows and columns |
| Row | A single record |
| Column | A named field in a table |
| Primary key | A unique identifier for each row |
| Foreign key | A reference to a primary key in another table |

## Basic Queries

Select all columns:

```sql
SELECT *
FROM users;
```

Select specific columns:

```sql
SELECT name, email
FROM users;
```

Remove duplicate values:

```sql
SELECT DISTINCT country
FROM users;
```

Limit results:

```sql
SELECT *
FROM users
LIMIT 10;
```

## Filtering and Sorting

```sql
SELECT *
FROM users
WHERE age >= 18
  AND country = 'India'
ORDER BY name ASC;
```

Common operators:

| Operator | Example |
| --- | --- |
| `=` | `country = 'India'` |
| `<>` or `!=` | `status != 'inactive'` |
| `AND`, `OR`, `NOT` | `age >= 18 AND active = true` |
| `BETWEEN` | `age BETWEEN 18 AND 30` |
| `IN` | `country IN ('India', 'USA')` |
| `LIKE` | `name LIKE 'A%'` |
| `IS NULL` | `email IS NULL` |

## Joins

Example tables:

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    user_id INTEGER,
    total DECIMAL(10, 2),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

Inner join:

```sql
SELECT users.name, orders.total
FROM users
INNER JOIN orders ON users.id = orders.user_id;
```

Left join:

```sql
SELECT users.name, orders.total
FROM users
LEFT JOIN orders ON users.id = orders.user_id;
```

## Aggregation

```sql
SELECT
    country,
    COUNT(*) AS user_count,
    AVG(age) AS average_age
FROM users
GROUP BY country
HAVING COUNT(*) > 5
ORDER BY user_count DESC;
```

Common aggregate functions:

- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`

## Data Modification

Insert rows:

```sql
INSERT INTO users (name, email)
VALUES ('Alice', 'alice@example.com');
```

Update rows:

```sql
UPDATE users
SET email = 'alice.updated@example.com'
WHERE name = 'Alice';
```

Delete rows:

```sql
DELETE FROM users
WHERE name = 'Alice';
```

Always test update and delete conditions with `SELECT` first.

## Schema and Constraints

```sql
CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    category_id INTEGER,
    UNIQUE (name),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
```

Common constraints:

- `PRIMARY KEY`
- `FOREIGN KEY`
- `NOT NULL`
- `UNIQUE`
- `CHECK`
- `DEFAULT`

## Indexes

Indexes improve lookup performance but add storage and write overhead.

```sql
CREATE INDEX idx_users_email
ON users(email);
```

Before creating an index, measure query performance and confirm that the column is frequently used in filters or joins.

## Transactions

Use transactions to make a group of changes atomic.

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE id = 1;

UPDATE accounts
SET balance = balance + 100
WHERE id = 2;

COMMIT;
```

Use `ROLLBACK` instead of `COMMIT` to cancel the transaction.

## Practice Resources

- SQLBolt: https://sqlbolt.com/
- SQLite Tutorial: https://www.sqlitetutorial.net/
- PostgreSQL Tutorial: https://www.postgresqltutorial.com/
- LeetCode SQL problems: https://leetcode.com/problemset/database/
- SQLZoo: https://sqlzoo.net/

## Next Steps

Continue with subqueries, window functions, views, stored procedures, query optimization, and database normalization.
