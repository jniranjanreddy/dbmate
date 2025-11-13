-- migrate:up
ALTER TABLE users 
    ADD COLUMN bio TEXT,
    ADD COLUMN website VARCHAR(255),
    ADD COLUMN location VARCHAR(100),
    ADD COLUMN twitter_handle VARCHAR(50),
    ADD COLUMN github_username VARCHAR(100);

-- migrate:down
ALTER TABLE users 
    DROP COLUMN bio,
    DROP COLUMN website,
    DROP COLUMN location,
    DROP COLUMN twitter_handle,
    DROP COLUMN github_username;

