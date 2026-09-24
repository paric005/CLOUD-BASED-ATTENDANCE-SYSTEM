-- Seed Data for Cloud Attendance Management System

-- Departments
INSERT INTO departments (name, code, description) VALUES
('Engineering', 'ENG', 'Software Engineering, DevOps and Cloud Architecture'),
('Product & Design', 'PRD', 'UI/UX Design, Product Management and Research'),
('Human Resources', 'HR', 'People Operations and Talent Acquisition'),
('Sales & Marketing', 'MKT', 'Client Outreach and Growth Strategy'),
('Finance & Operations', 'OPS', 'Financial Accounting and Operations')
ON CONFLICT (code) DO NOTHING;

-- Geofence Zones (e.g. Headquarters & Tech Campus)
INSERT INTO geofence_zones (name, latitude, longitude, radius_meters, is_active) VALUES
('Headquarters Main Campus', 37.774929, -122.419416, 200, TRUE),
('East Wing Tech Hub', 37.779000, -122.414000, 150, TRUE),
('Remote Virtual Zone', 0.000000, 0.000000, 99999, TRUE)
ON CONFLICT DO NOTHING;

-- Sample Users (passwords hashed: bcrypt for 'Password123!')
-- Admin, Managers, and Employees
INSERT INTO users (employee_code, first_name, last_name, email, password_hash, role, department_id, designation, phone, avatar_s3_url, is_active) VALUES
('EMP-001', 'Sarah', 'Connor', 'sarah.admin@cloudattendance.io', '$2a$10$wN9iL6jG4FjPjQ7G0Dk4v.tKqO5RzZ9J8P7F3Q2W1E4R5T6Y7U8I9', 'admin', 1, 'Chief Technology Officer', '+1 (555) 019-2834', 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150', TRUE),
('EMP-002', 'Alex', 'Chen', 'alex.chen@cloudattendance.io', '$2a$10$wN9iL6jG4FjPjQ7G0Dk4v.tKqO5RzZ9J8P7F3Q2W1E4R5T6Y7U8I9', 'manager', 1, 'Engineering Lead', '+1 (555) 012-4491', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150', TRUE),
('EMP-003', 'Elena', 'Rostova', 'elena.hr@cloudattendance.io', '$2a$10$wN9iL6jG4FjPjQ7G0Dk4v.tKqO5RzZ9J8P7F3Q2W1E4R5T6Y7U8I9', 'manager', 3, 'HR Director', '+1 (555) 018-9932', 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150', TRUE),
('EMP-004', 'Marcus', 'Vance', 'marcus.v@cloudattendance.io', '$2a$10$wN9iL6jG4FjPjQ7G0Dk4v.tKqO5RzZ9J8P7F3Q2W1E4R5T6Y7U8I9', 'employee', 1, 'Full Stack Cloud Engineer', '+1 (555) 014-7721', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150', TRUE),
('EMP-005', 'Priya', 'Patel', 'priya.patel@cloudattendance.io', '$2a$10$wN9iL6jG4FjPjQ7G0Dk4v.tKqO5RzZ9J8P7F3Q2W1E4R5T6Y7U8I9', 'employee', 2, 'Senior UI/UX Designer', '+1 (555) 016-3382', 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150', TRUE),
('EMP-006', 'David', 'Kim', 'david.kim@cloudattendance.io', '$2a$10$wN9iL6jG4FjPjQ7G0Dk4v.tKqO5RzZ9J8P7F3Q2W1E4R5T6Y7U8I9', 'employee', 4, 'Growth Marketing Specialist', '+1 (555) 017-5519', 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=150', TRUE),
('EMP-007', 'Jessica', 'Taylor', 'jessica.t@cloudattendance.io', '$2a$10$wN9iL6jG4FjPjQ7G0Dk4v.tKqO5RzZ9J8P7F3Q2W1E4R5T6Y7U8I9', 'employee', 5, 'Financial Analyst', '+1 (555) 011-8843', 'https://images.unsplash.com/photo-1580489944761-15a19d654956?w=150', TRUE)
ON CONFLICT (email) DO NOTHING;

-- Sample Today's Attendance
INSERT INTO attendance_logs (user_id, attendance_date, check_in_time, check_out_time, check_in_lat, check_in_lng, verification_method, status, working_hours, notes) VALUES
(1, CURRENT_DATE, CURRENT_DATE + TIME '08:55:00', NULL, 37.774929, -122.419416, 'geofence', 'present', 4.5, 'On-time campus check-in'),
(2, CURRENT_DATE, CURRENT_DATE + TIME '09:02:00', NULL, 37.774930, -122.419420, 'qr_code', 'present', 4.4, 'QR scanned at Hub East'),
(4, CURRENT_DATE, CURRENT_DATE + TIME '09:42:00', NULL, 37.775010, -122.419350, 'web', 'late', 3.7, 'Traffic delay reported'),
(5, CURRENT_DATE, CURRENT_DATE + TIME '08:48:00', NULL, 37.774910, -122.419400, 'facial_recognition', 'present', 4.6, 'Kiosk face verified')
ON CONFLICT (user_id, attendance_date) DO NOTHING;

-- Sample Leave Requests
INSERT INTO leave_requests (user_id, leave_type, start_date, end_date, total_days, reason, status) VALUES
(6, 'annual', CURRENT_DATE + 3, CURRENT_DATE + 7, 5, 'Family vacation', 'pending'),
(7, 'sick', CURRENT_DATE, CURRENT_DATE + 1, 2, 'Severe flu and fever', 'approved')
ON CONFLICT DO NOTHING;
