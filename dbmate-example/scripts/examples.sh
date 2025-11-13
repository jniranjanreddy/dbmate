#!/bin/bash

# Example dbmate workflows

set -e

# Load environment variables
if [ -f .env ]; then
    export $(cat .env | xargs)
fi

echo "📚 dbmate Example Workflows"
echo "============================"
echo ""

# Example 1: Create and run a simple migration
example_1() {
    echo "Example 1: Create users table"
    echo "------------------------------"
    
    # Create migration
    dbmate new create_users_table
    
    echo "✅ Migration file created!"
    echo "📝 Now edit the file in db/migrations/ with:"
    echo ""
    cat << 'EOF'
-- migrate:up
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- migrate:down
DROP TABLE users;
EOF
    echo ""
}

# Example 2: Create related tables
example_2() {
    echo "Example 2: Create posts table with foreign key"
    echo "----------------------------------------------"
    
    dbmate new create_posts_table
    
    echo "✅ Migration file created!"
    echo "📝 Edit with:"
    echo ""
    cat << 'EOF'
-- migrate:up
CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    published BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_posts_user_id ON posts(user_id);
CREATE INDEX idx_posts_published ON posts(published);

-- migrate:down
DROP TABLE posts;
EOF
    echo ""
}

# Example 3: Add a column
example_3() {
    echo "Example 3: Add avatar_url to users"
    echo "-----------------------------------"
    
    dbmate new add_avatar_to_users
    
    echo "✅ Migration file created!"
    echo "📝 Edit with:"
    echo ""
    cat << 'EOF'
-- migrate:up
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);

-- migrate:down
ALTER TABLE users DROP COLUMN avatar_url;
EOF
    echo ""
}

# Example 4: Create an index
example_4() {
    echo "Example 4: Add index to users email"
    echo "------------------------------------"
    
    dbmate new add_index_to_users_email
    
    echo "✅ Migration file created!"
    echo "📝 Edit with:"
    echo ""
    cat << 'EOF'
-- migrate:up
CREATE INDEX idx_users_email ON users(email);

-- migrate:down
DROP INDEX idx_users_email;
EOF
    echo ""
}

# Example 5: Seed data
example_5() {
    echo "Example 5: Seed initial data"
    echo "----------------------------"
    
    dbmate new seed_initial_users
    
    echo "✅ Migration file created!"
    echo "📝 Edit with:"
    echo ""
    cat << 'EOF'
-- migrate:up
INSERT INTO users (email, name) VALUES
    ('admin@example.com', 'Admin User'),
    ('john@example.com', 'John Doe'),
    ('jane@example.com', 'Jane Smith');

-- migrate:down
DELETE FROM users WHERE email IN ('admin@example.com', 'john@example.com', 'jane@example.com');
EOF
    echo ""
}

# Show menu
show_menu() {
    echo "Choose an example:"
    echo "  1) Create users table"
    echo "  2) Create posts table with foreign key"
    echo "  3) Add column to existing table"
    echo "  4) Add index"
    echo "  5) Seed data"
    echo "  6) Show migration status"
    echo "  7) Run all migrations"
    echo "  8) Rollback last migration"
    echo "  q) Quit"
    echo ""
}

# Main menu
while true; do
    show_menu
    read -p "Select option: " choice
    
    case $choice in
        1) example_1 ;;
        2) example_2 ;;
        3) example_3 ;;
        4) example_4 ;;
        5) example_5 ;;
        6) dbmate status ;;
        7) dbmate up ;;
        8) dbmate rollback ;;
        q) exit 0 ;;
        *) echo "Invalid option" ;;
    esac
    
    echo ""
    read -p "Press Enter to continue..."
    clear
done

