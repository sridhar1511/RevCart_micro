-- Add admin user to the database
USE user_service_db;

-- Clear existing users and add admin
DELETE FROM users;

INSERT INTO users (email, password, first_name, last_name, name, role, email_verified, is_verified, created_at, updated_at) VALUES
('admin@revcart.com', 'admin123', 'Admin', 'User', 'Admin', 'ADMIN', 1, 1, NOW(), NOW());

SELECT 'Admin user added to database!' as message;
SELECT * FROM users WHERE email = 'admin@revcart.com';