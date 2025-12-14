-- Insert test users into user_service_db
USE user_service_db;

-- Insert test users with bcrypt hashed passwords
-- Password for all users is: password123
INSERT INTO users (email, password, name, role, email_verified, is_verified, created_at, updated_at) VALUES
('user@test.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Test User', 'USER', true, true, NOW(), NOW()),
('admin@test.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Admin User', 'ADMIN', true, true, NOW(), NOW()),
('john@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'John Doe', 'USER', true, true, NOW(), NOW()),
('jane@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Jane Smith', 'USER', true, true, NOW(), NOW());

SELECT 'Test users inserted successfully!' as message;
SELECT email, name, role FROM users WHERE email IN ('user@test.com', 'admin@test.com', 'john@example.com', 'jane@example.com');