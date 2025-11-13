# dbmate Cheat Sheet

## Installation

```bash
# Linux (Ubuntu/Rocky Linux)
sudo curl -fsSL -o /usr/local/bin/dbmate https://github.com/amacneil/dbmate/releases/latest/download/dbmate-linux-amd64
sudo chmod +x /usr/local/bin/dbmate
```

## Configuration

```bash
# Set database URL (required)
export DATABASE_URL="postgres://user:password@localhost:5432/database?sslmode=disable"

# Optional: Set migrations directory (default: ./db/migrations)
export DBMATE_MIGRATIONS_DIR="./migrations"

# Optional: Set schema file location (default: ./db/schema.sql)
export DBMATE_SCHEMA_FILE="./db/schema.sql"

# Optional: Skip schema dump
export DBMATE_NO_DUMP_SCHEMA="true"
```

## Common Commands

### Database Management
```bash
dbmate create          # Create database
dbmate drop            # Drop database  
dbmate wait            # Wait for database to be ready
```

### Migration Commands
```bash
dbmate new NAME        # Create new migration file
dbmate up              # Run all pending migrations
dbmate rollback        # Rollback last migration
dbmate down            # Alias for rollback
dbmate migrate         # Rollback all, then run all migrations
dbmate status          # Show migration status
```

### Schema Management
```bash
dbmate dump            # Dump schema to schema file
```

## Migration File Structure

```sql
-- migrate:up
-- SQL statements to apply the migration
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

-- migrate:down
-- SQL statements to rollback the migration
DROP TABLE users;
```

## Connection String Format

```
postgres://username:password@host:port/database?sslmode=disable
```

### Examples
```bash
# Local database
postgres://postgres:postgres@localhost:5432/mydb?sslmode=disable

# With SSL
postgres://user:pass@host:5432/db?sslmode=require

# Unix socket
postgres://user:pass@/mydb?host=/var/run/postgresql

# With search path
postgres://user:pass@host:5432/db?search_path=myschema
```

## Common Patterns

### Create Table
```sql
-- migrate:up
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- migrate:down
DROP TABLE products;
```

### Add Column
```sql
-- migrate:up
ALTER TABLE users ADD COLUMN email VARCHAR(255);

-- migrate:down
ALTER TABLE users DROP COLUMN email;
```

### Add Foreign Key
```sql
-- migrate:up
ALTER TABLE orders 
    ADD COLUMN user_id INTEGER,
    ADD CONSTRAINT fk_orders_user 
        FOREIGN KEY (user_id) 
        REFERENCES users(id) 
        ON DELETE CASCADE;

-- migrate:down
ALTER TABLE orders 
    DROP CONSTRAINT fk_orders_user,
    DROP COLUMN user_id;
```

### Create Index
```sql
-- migrate:up
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_posts_published ON posts(published) WHERE published = true;

-- migrate:down
DROP INDEX idx_posts_published;
DROP INDEX idx_users_email;
```

### Add Unique Constraint
```sql
-- migrate:up
ALTER TABLE users ADD CONSTRAINT users_email_unique UNIQUE (email);

-- migrate:down
ALTER TABLE users DROP CONSTRAINT users_email_unique;
```

### Create Enum Type
```sql
-- migrate:up
CREATE TYPE user_role AS ENUM ('admin', 'user', 'guest');
ALTER TABLE users ADD COLUMN role user_role DEFAULT 'user';

-- migrate:down
ALTER TABLE users DROP COLUMN role;
DROP TYPE user_role;
```

## Workflow Examples

### Development Workflow
```bash
# 1. Create migration
dbmate new add_user_authentication

# 2. Edit migration file
nano db/migrations/20240101000000_add_user_authentication.sql

# 3. Apply migration
dbmate up

# 4. Check status
dbmate status

# 5. If there's an issue, rollback
dbmate rollback
```

### Production Deployment
```bash
# 1. Export production DATABASE_URL
export DATABASE_URL="postgres://..."

# 2. Wait for database
dbmate wait

# 3. Run migrations
dbmate up

# 4. Verify status
dbmate status
```

### Testing Migrations
```bash
# Test rollback
dbmate up          # Apply all
dbmate rollback    # Rollback last
dbmate up          # Apply again

# Test full cycle
dbmate migrate     # Rollback all + run all
```

## Tips & Best Practices

1. **Always test rollbacks** - Every migration should have a working `migrate:down`
2. **One logical change per migration** - Keep migrations focused
3. **Never modify applied migrations** - Create new migrations to fix issues
4. **Use transactions implicitly** - PostgreSQL migrations run in transactions by default
5. **Name migrations descriptively** - Use clear names: `add_user_email`, not `migration1`
6. **Version control** - Commit migration files to git
7. **Test on development first** - Never run untested migrations in production

## Troubleshooting

```bash
# Check connection
psql $DATABASE_URL -c "SELECT version();"

# View migration history
psql $DATABASE_URL -c "SELECT * FROM schema_migrations;"

# Manual rollback (if needed)
psql $DATABASE_URL -c "DELETE FROM schema_migrations WHERE version = '20240101000000';"

# Recreate database
dbmate drop && dbmate create && dbmate up
```

## Integration with CI/CD

```bash
# .gitlab-ci.yml or .github/workflows
script:
  - export DATABASE_URL="postgres://..."
  - dbmate wait
  - dbmate up
  - dbmate status
```

## Docker Integration

```yaml
# docker-compose.yml
services:
  app:
    environment:
      DATABASE_URL: postgres://postgres:postgres@postgres:5432/mydb?sslmode=disable
    depends_on:
      postgres:
        condition: service_healthy
    command: |
      dbmate wait && dbmate up && ./app
      
  postgres:
    image: postgres:15
    healthcheck:
      test: ["CMD-SHELL", "pg_isready"]
```

