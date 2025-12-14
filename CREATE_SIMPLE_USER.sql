-- Create a simple user for testing
USE user_service_db;

-- Clear existing users first
DELETE FROM users;

-- Insert a simple test user (password is 'admin' hashed with bcrypt)
INSERT INTO users (id, email, password, first_name, last_name, name, role, email_verified, is_verified, created_at, updated_at) VALUES
(1, 'admin@test.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTGJmKV6d8NhcRvWvQ/cxrMzkg6TAui2', 'Admin', 'User', 'Admin User', 'ADMIN', 1, 1, NOW(), NOW());

SELECT 'Simple user created!' as message;
SELECT * FROM users;