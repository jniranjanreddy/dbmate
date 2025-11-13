# dbmate Quick Start Guide

## 5-Minute Tutorial

### Step 1: Install dbmate

**On Ubuntu:**
```bash
sudo curl -fsSL -o /usr/local/bin/dbmate https://github.com/amacneil/dbmate/releases/latest/download/dbmate-linux-amd64
sudo chmod +x /usr/local/bin/dbmate
dbmate --version
```

**On Rocky Linux:**
```bash
sudo curl -fsSL -o /usr/local/bin/dbmate https://github.com/amacneil/dbmate/releases/latest/download/dbmate-linux-amd64
sudo chmod +x /usr/local/bin/dbmate
dbmate --version
```

### Step 2: Start PostgreSQL (if using Docker)

```bash
cd dbmate-example
docker-compose up -d
```

Or use your existing PostgreSQL instance.

### Step 3: Configure Database Connection

```bash
# Already configured in .env file
export DATABASE_URL="postgres://postgres:postgres@localhost:5432/dbmate_example?sslmode=disable"

# Or edit .env with your credentials
nano .env
```

### Step 4: Create Database

```bash
dbmate create
```

Expected output:
```
Creating: dbmate_example
```

### Step 5: Create Your First Migration

```bash
dbmate new create_users_table
```

This creates a file like: `db/migrations/20241112123456_create_users_table.sql`

### Step 6: Edit the Migration

Open the newly created file and add:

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

### Step 7: Run the Migration

```bash
dbmate up
```

Expected output:
```
Applying: 20241112123456_create_users_table.sql
Writing: ./db/schema.sql
```

### Step 8: Verify

```bash
# Check migration status
dbmate status

# Connect to database and check table
psql $DATABASE_URL -c "\dt"
psql $DATABASE_URL -c "SELECT * FROM users;"
```

### Step 9: Try a Rollback

```bash
# Rollback the migration
dbmate rollback

# Run it again
dbmate up
```

## Next Steps

### Example 1: Add More Columns

```bash
dbmate new add_user_details
```

Edit the file:
```sql
-- migrate:up
ALTER TABLE users 
    ADD COLUMN bio TEXT,
    ADD COLUMN is_active BOOLEAN DEFAULT true;

-- migrate:down
ALTER TABLE users 
    DROP COLUMN bio,
    DROP COLUMN is_active;
```

Run:
```bash
dbmate up
```

### Example 2: Create Related Table

```bash
dbmate new create_posts_table
```

Edit:
```sql
-- migrate:up
CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_posts_user_id ON posts(user_id);

-- migrate:down
DROP TABLE posts;
```

Run:
```bash
dbmate up
```

### Example 3: Use Pre-made Examples

Copy example migrations:
```bash
# Copy all example migrations to db/migrations/
cp migrations-examples/*.sql db/migrations/

# Run them
dbmate up

# Check what was created
dbmate status
psql $DATABASE_URL -c "\dt"
```

## Common Commands Reference

```bash
# Database operations
dbmate create          # Create database
dbmate drop            # Drop database

# Migration operations
dbmate new NAME        # Create new migration
dbmate up              # Run pending migrations
dbmate rollback        # Undo last migration
dbmate migrate         # Rollback all + run all
dbmate status          # Show status

# Schema operations
dbmate dump            # Export schema
```

## Troubleshooting

### Database connection failed
```bash
# Test connection
psql $DATABASE_URL -c "SELECT version();"

# Check PostgreSQL is running
docker-compose ps    # if using Docker
sudo systemctl status postgresql    # if using system service
```

### Migration failed
```bash
# Check what went wrong
dbmate status

# Rollback and try again
dbmate rollback
# Fix the migration file
dbmate up
```

### Reset everything
```bash
# Drop and recreate database
dbmate drop
dbmate create
dbmate up
```

## Pro Tips

1. **Always test rollbacks** before deploying to production
2. **Use descriptive migration names**: `add_user_email` not `migration_1`
3. **One change per migration** - easier to debug and rollback
4. **Review schema.sql** after migrations to verify changes
5. **Commit migrations to git** along with your code changes

## Real-World Example Workflow

```bash
# Feature: Add user authentication

# 1. Create migration
dbmate new add_authentication_to_users

# 2. Edit migration
cat > db/migrations/*_add_authentication_to_users.sql << 'EOF'
-- migrate:up
ALTER TABLE users 
    ADD COLUMN password_hash VARCHAR(255),
    ADD COLUMN last_login TIMESTAMP,
    ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;

CREATE INDEX idx_users_last_login ON users(last_login);

-- migrate:down
ALTER TABLE users 
    DROP COLUMN password_hash,
    DROP COLUMN last_login,
    DROP COLUMN failed_login_attempts;

DROP INDEX IF EXISTS idx_users_last_login;
EOF

# 3. Test in development
dbmate up
# test your app
dbmate rollback  # make sure rollback works
dbmate up        # apply again

# 4. Commit
git add db/migrations
git commit -m "Add user authentication columns"

# 5. Deploy to production
# In production server:
export DATABASE_URL="postgres://..."
dbmate up
```

## Resources

- Check `CHEATSHEET.md` for command reference
- See `migrations-examples/` for more complex examples
- Read `README.md` for detailed documentation

