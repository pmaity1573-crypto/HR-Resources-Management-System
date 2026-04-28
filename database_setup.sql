-- HR Management System - MySQL Database Schema
-- Run this script in MySQL Workbench to create the database

-- Create database
CREATE DATABASE IF NOT EXISTS hr_management;
USE hr_management;

-- Workers table
CREATE TABLE IF NOT EXISTS workers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    phone VARCHAR(20),
    role VARCHAR(50) DEFAULT 'housekeeping',
    department VARCHAR(50) DEFAULT 'housekeeping',
    hire_date DATE,
    status VARCHAR(20) DEFAULT 'active',
    hourly_rate FLOAT DEFAULT 0.0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Jobs table
CREATE TABLE IF NOT EXISTS jobs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    location VARCHAR(200),
    priority VARCHAR(20) DEFAULT 'normal',
    status VARCHAR(20) DEFAULT 'pending',
    scheduled_date DATE,
    scheduled_time TIME,
    start_time DATETIME,
    end_time DATETIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (worker_id) REFERENCES workers(id) ON DELETE CASCADE
);

-- Schedules table
CREATE TABLE IF NOT EXISTS schedules (
    id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    date DATE NOT NULL,
    shift_start TIME NOT NULL,
    shift_end TIME NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (worker_id) REFERENCES workers(id) ON DELETE CASCADE
);

-- Performance table
CREATE TABLE IF NOT EXISTS performance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL,
    job_id INT,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    jobs_completed INT DEFAULT 0,
    jobs_on_time INT DEFAULT 0,
    quality_score FLOAT DEFAULT 0.0,
    attendance_score FLOAT DEFAULT 0.0,
    efficiency_score FLOAT DEFAULT 0.0,
    overall_score FLOAT DEFAULT 0.0,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (worker_id) REFERENCES workers(id) ON DELETE CASCADE,
    FOREIGN KEY (job_id) REFERENCES jobs(id) ON DELETE SET NULL
);

-- Worker locations table
CREATE TABLE IF NOT EXISTS worker_locations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    worker_id INT NOT NULL UNIQUE,
    latitude FLOAT NOT NULL,
    longitude FLOAT NOT NULL,
    address VARCHAR(500),
    location_name VARCHAR(200),
    location_type VARCHAR(50),
    uploaded_image VARCHAR(500),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (worker_id) REFERENCES workers(id) ON DELETE CASCADE
);

-- Create indexes for better performance
CREATE INDEX idx_workers_status ON workers(status);
CREATE INDEX idx_workers_department ON workers(department);
CREATE INDEX idx_jobs_worker_id ON jobs(worker_id);
CREATE INDEX idx_jobs_status ON jobs(status);
CREATE INDEX idx_jobs_scheduled_date ON jobs(scheduled_date);
CREATE INDEX idx_schedules_worker_id ON schedules(worker_id);
CREATE INDEX idx_schedules_date ON schedules(date);
CREATE INDEX idx_performance_worker_id ON performance(worker_id);
CREATE INDEX idx_performance_period ON performance(period_start, period_end);

-- Insert sample data
INSERT INTO workers (name, email, phone, role, department, hire_date, status, hourly_rate) VALUES
('John Smith', 'john.smith@hotel.com', '+1-555-0101', 'Senior Housekeeper', 'housekeeping', '2023-01-15', 'active', 25.00),
('Maria Garcia', 'maria.garcia@hotel.com', '+1-555-0102', 'Housekeeper', 'housekeeping', '2023-03-20', 'active', 20.00),
('David Johnson', 'david.johnson@hotel.com', '+1-555-0103', 'Housekeeper', 'housekeeping', '2023-06-10', 'active', 20.00),
('Sarah Williams', 'sarah.williams@hotel.com', '+1-555-0104', 'Supervisor', 'housekeeping', '2022-08-01', 'active', 30.00),
('Michael Brown', 'michael.brown@hotel.com', '+1-555-0105', 'Housekeeper', 'housekeeping', '2024-01-05', 'on_leave', 20.00);

INSERT INTO jobs (worker_id, title, description, location, priority, status, scheduled_date, scheduled_time) VALUES
(1, 'Room 101 Cleaning', 'Deep cleaning of deluxe room', 'Floor 1, Room 101', 'high', 'completed', '2026-04-24', '09:00:00'),
(2, 'Room 205 Cleaning', 'Standard cleaning of standard room', 'Floor 2, Room 205', 'normal', 'completed', '2026-04-24', '10:00:00'),
(3, 'Room 301 Cleaning', 'Deep cleaning of suite', 'Floor 3, Room 301', 'high', 'in_progress', '2026-04-25', '09:00:00'),
(1, 'Lobby Area Cleaning', 'Main lobby and reception area', 'Ground Floor', 'urgent', 'pending', '2026-04-25', '14:00:00'),
(4, 'Floor 3 Common Area', 'Corridors and elevator area', 'Floor 3', 'normal', 'pending', '2026-04-25', '11:00:00');

INSERT INTO schedules (worker_id, date, shift_start, shift_end, is_active, notes) VALUES
(1, '2026-04-25', '08:00:00', '16:00:00', TRUE, 'Morning shift'),
(2, '2026-04-25', '09:00:00', '17:00:00', TRUE, 'Morning shift'),
(3, '2026-04-25', '08:00:00', '16:00:00', TRUE, 'Morning shift'),
(4, '2026-04-25', '07:00:00', '15:00:00', TRUE, 'Supervisor shift'),
(1, '2026-04-26', '08:00:00', '16:00:00', TRUE, 'Morning shift'),
(2, '2026-04-26', '09:00:00', '17:00:00', TRUE, 'Morning shift');

INSERT INTO performance (worker_id, period_start, period_end, jobs_completed, jobs_on_time, quality_score, attendance_score, efficiency_score, overall_score, notes) VALUES
(1, '2026-04-01', '2026-04-15', 45, 42, 92.5, 95.0, 93.3, 93.6, 'Excellent performance'),
(2, '2026-04-01', '2026-04-15', 38, 35, 88.0, 90.0, 92.1, 90.0, 'Good performance'),
(3, '2026-04-01', '2026-04-15', 40, 38, 90.0, 88.0, 95.0, 91.0, 'Very good performance'),
(4, '2026-04-01', '2026-04-15', 25, 24, 95.0, 98.0, 96.0, 96.3, 'Outstanding supervision'),
(1, '2026-04-16', '2026-04-24', 30, 28, 91.0, 100.0, 93.3, 94.8, 'Excellent'),
(2, '2026-04-16', '2026-04-24', 25, 23, 87.0, 92.0, 92.0, 90.3, 'Good');

-- Sample locations (using placeholder coordinates - replace with actual locations)
INSERT INTO worker_locations (worker_id, latitude, longitude, address, location_name, location_type) VALUES
(1, 40.7128, -74.0060, '123 Main Street, New York', 'Worker Home', 'home'),
(2, 40.7580, -73.9855, '456 Park Avenue, New York', 'Worker Home', 'home'),
(3, 40.7484, -73.9857, '789 Fifth Avenue, New York', 'Worker Home', 'home'),
(4, 40.7614, -73.9776, 'Hotel Grand Central, New York', 'Work Location', 'work');

-- View for worker performance summary
CREATE OR REPLACE VIEW worker_performance_summary AS
SELECT 
    w.id as worker_id,
    w.name as worker_name,
    w.department,
    COUNT(p.id) as performance_periods,
    SUM(p.jobs_completed) as total_jobs,
    SUM(p.jobs_on_time) as total_on_time,
    AVG(p.overall_score) as avg_overall_score,
    AVG(p.quality_score) as avg_quality_score,
    AVG(p.efficiency_score) as avg_efficiency_score
FROM workers w
LEFT JOIN performance p ON w.id = p.worker_id
WHERE w.status = 'active'
GROUP BY w.id, w.name, w.department;

-- View for today's job status
CREATE OR REPLACE VIEW today_job_status AS
SELECT 
    j.id as job_id,
    j.title,
    j.status,
    j.priority,
    j.scheduled_time,
    w.name as worker_name,
    j.location
FROM jobs j
JOIN workers w ON j.worker_id = w.id
WHERE j.scheduled_date = CURDATE();

SELECT 'Database setup complete!' as status;