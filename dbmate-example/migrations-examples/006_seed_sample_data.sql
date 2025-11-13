-- migrate:up

-- Insert sample users
INSERT INTO users (email, name, bio, is_active) VALUES
    ('admin@example.com', 'Admin User', 'System administrator', true),
    ('john.doe@example.com', 'John Doe', 'Software engineer and tech enthusiast', true),
    ('jane.smith@example.com', 'Jane Smith', 'Data scientist and ML practitioner', true),
    ('bob.wilson@example.com', 'Bob Wilson', 'DevOps engineer', true);

-- Insert sample tags
INSERT INTO tags (name, slug) VALUES
    ('PostgreSQL', 'postgresql'),
    ('Python', 'python'),
    ('DevOps', 'devops'),
    ('Tutorial', 'tutorial'),
    ('Best Practices', 'best-practices');

-- Insert sample posts
INSERT INTO posts (user_id, title, slug, content, published, published_at) VALUES
    (2, 'Getting Started with PostgreSQL', 'getting-started-postgresql', 
     'This is a comprehensive guide to PostgreSQL...', true, CURRENT_TIMESTAMP),
    (2, 'Database Migrations with dbmate', 'database-migrations-dbmate',
     'Learn how to manage your database schema...', true, CURRENT_TIMESTAMP),
    (3, 'Python Best Practices', 'python-best-practices',
     'Collection of Python best practices...', true, CURRENT_TIMESTAMP),
    (4, 'DevOps Tools in 2024', 'devops-tools-2024',
     'An overview of modern DevOps tools...', false, NULL);

-- Link posts to tags
INSERT INTO post_tags (post_id, tag_id) VALUES
    (1, 1), (1, 4),  -- PostgreSQL Tutorial
    (2, 1), (2, 4), (2, 5),  -- PostgreSQL, Tutorial, Best Practices
    (3, 2), (3, 5),  -- Python, Best Practices
    (4, 3);  -- DevOps

-- Insert sample comments
INSERT INTO comments (post_id, user_id, content, is_approved) VALUES
    (1, 3, 'Great tutorial! Very helpful.', true),
    (1, 4, 'Thanks for sharing this.', true),
    (2, 3, 'dbmate is awesome!', true),
    (3, 2, 'Nice tips!', true);

-- migrate:down
DELETE FROM comments;
DELETE FROM post_tags;
DELETE FROM posts;
DELETE FROM tags;
DELETE FROM users WHERE email IN (
    'admin@example.com',
    'john.doe@example.com',
    'jane.smith@example.com',
    'bob.wilson@example.com'
);

