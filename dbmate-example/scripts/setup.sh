#!/bin/bash

# Quick setup script for dbmate example

set -e

echo "🚀 Setting up dbmate example..."

# Check if dbmate is installed
if ! command -v dbmate &> /dev/null; then
    echo "❌ dbmate is not installed. Please install it first:"
    echo "   sudo curl -fsSL -o /usr/local/bin/dbmate https://github.com/amacneil/dbmate/releases/latest/download/dbmate-linux-amd64"
    echo "   sudo chmod +x /usr/local/bin/dbmate"
    exit 1
fi

echo "✅ dbmate found: $(dbmate --version)"

# Check if .env exists
if [ ! -f .env ]; then
    echo "📝 Creating .env file..."
    cp .env.example .env
    echo "⚠️  Please edit .env with your database credentials"
    exit 0
fi

# Load environment variables
export $(cat .env | xargs)

# Check if DATABASE_URL is set
if [ -z "$DATABASE_URL" ]; then
    echo "❌ DATABASE_URL is not set in .env"
    exit 1
fi

echo "✅ Environment loaded"

# Create database
echo "📦 Creating database..."
dbmate create || echo "Database already exists"

# Create migrations directory
mkdir -p db/migrations

echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Create a migration: dbmate new create_users_table"
echo "  2. Edit the migration file in db/migrations/"
echo "  3. Run migrations: dbmate up"
echo "  4. Check status: dbmate status"

