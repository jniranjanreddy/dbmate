# dbmate Hands-On Example with PostgreSQL

This is a practical example to get started with dbmate for database migrations.

## What is dbmate?

dbmate is a database migration tool that keeps your database schema in sync across different environments. It supports PostgreSQL, MySQL, SQLite, and ClickHouse.

## Project Structure

```
dbmate-example/
├── .env.example          # Environment variables template
├── db/
│   ├── migrations/       # Migration files go here
│   └── schema.sql        # Auto-generated schema (after migrations)
├── docker-compose.yml    # PostgreSQL setup (optional)
├── README.md
└── scripts/
    ├── setup.sh          # Quick setup script
    └── examples.sh       # Example commands
```

## Quick Start

### 1. Setup Environment

```bash
# Copy environment file
cp .env.example .env

# Edit .env with your PostgreSQL credentials
nano .env
```

### 2. Create Database

```bash
# Source the environment variables
export $(cat .env | xargs)

# Create the database
dbmate create
```

### 3. Create Your First Migration

```bash
# Create a migration for users table
dbmate new create_users_table

# This creates a timestamped file in db/migrations/
```

### 4. Edit the Migration

Open the created migration file and add SQL:

```sql
-- migrate:up
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- migrate:down
DROP TABLE users;
```

### 5. Run Migrations

```bash
# Apply all pending migrations
dbmate up

# Check status
dbmate status
```

## Common Commands

```bash
# Create database
dbmate create

# Drop database
dbmate drop

# Create a new migration
dbmate new migration_name

# Run all pending migrations
dbmate up

# Rollback the last migration
dbmate rollback

# Show migration status
dbmate status

# Dump schema to db/schema.sql
dbmate dump

# Rollback all migrations and run them again
dbmate migrate

# Wait for database to be ready
dbmate wait
```

## Using with Docker

If you don't have PostgreSQL installed locally, use the included docker-compose.yml:

```bash
# Start PostgreSQL
docker-compose up -d

# Your DATABASE_URL should be:
# postgres://postgres:postgres@localhost:5432/dbmate_example?sslmode=disable

# Stop PostgreSQL
docker-compose down
```

## Environment Variables

- `DATABASE_URL`: PostgreSQL connection string (required)
- `DBMATE_MIGRATIONS_DIR`: Directory for migrations (default: ./db/migrations)
- `DBMATE_SCHEMA_FILE`: Schema file location (default: ./db/schema.sql)
- `DBMATE_NO_DUMP_SCHEMA`: Set to "true" to skip schema dump (default: false)

## Migration File Format

```sql
-- migrate:up
-- SQL for applying the migration
CREATE TABLE example (
    id SERIAL PRIMARY KEY
);

-- migrate:down
-- SQL for rolling back the migration
DROP TABLE example;
```

## Tips

1. **Always write rollback logic** in `migrate:down` section
2. **Test your migrations** on a development database first
3. **Keep migrations focused** - one logical change per migration
4. **Use descriptive names** for migrations
5. **Never modify existing migrations** that have been applied in production

## Next Steps

Check out the `scripts/` directory for example workflows and common patterns.

