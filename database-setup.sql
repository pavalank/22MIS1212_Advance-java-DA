-- =====================================================
-- College Complaint Management System - Database Setup
-- =====================================================
-- This script creates the database and table structure
-- for the Spring Boot Complaint Management application.
-- 
-- Instructions:
-- 1. Open MySQL Workbench
-- 2. Connect to your MySQL server
-- 3. Run this script to create the database and table
-- 4. Update application.properties with your MySQL credentials
-- =====================================================

-- Create the database
CREATE DATABASE IF NOT EXISTS complaint_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- Use the database
USE complaint_db;

-- Create the complaints table
CREATE TABLE IF NOT EXISTS complaints (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    student_id VARCHAR(20) NOT NULL,
    department VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'PENDING',
    
    -- Add indexes for better performance
    INDEX idx_department (department),
    INDEX idx_category (category),
    INDEX idx_status (status),
    INDEX idx_created_at (created_at),
    INDEX idx_name (name),
    INDEX idx_student_id (student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert sample data for testing
INSERT INTO complaints (name, student_id, department, category, description, status) VALUES
('John Smith', 'CS001', 'Computer Science', 'Wi-Fi Issues', 'Wi-Fi connection is very slow in the library area. Cannot access online resources properly.', 'PENDING'),
('Sarah Johnson', 'EC002', 'Electronics', 'Maintenance', 'Air conditioning in lab room 205 is not working. It gets very hot during practical sessions.', 'IN_PROGRESS'),
('Mike Wilson', 'ME003', 'Mechanical', 'Mess Feedback', 'Food quality in the mess has deteriorated. Requesting better hygiene and taste.', 'PENDING'),
('Emily Davis', 'CE004', 'Civil', 'Library', 'Library computers are outdated and slow. Need faster systems for research work.', 'RESOLVED'),
('David Brown', 'EE005', 'Electrical', 'Hostel', 'Water supply issue in hostel block B. Water pressure is very low.', 'PENDING'),
('Lisa Anderson', 'IT006', 'Information Technology', 'Transport', 'College bus timing is not convenient. Need earlier departure time.', 'IN_PROGRESS'),
('Robert Taylor', 'MG007', 'Management', 'Academic', 'Course materials are not available online. Need better digital resources.', 'PENDING'),
('Jennifer White', 'CS008', 'Computer Science', 'Wi-Fi Issues', 'Network keeps disconnecting in computer lab. Affecting practical sessions.', 'PENDING'),
('Michael Garcia', 'EC009', 'Electronics', 'Maintenance', 'Projector in classroom 301 is not working properly. Colors are distorted.', 'RESOLVED'),
('Amanda Martinez', 'ME010', 'Mechanical', 'Mess Feedback', 'Vegetarian options are limited in the mess. Need more variety.', 'PENDING');

-- Create a view for complaint statistics
CREATE OR REPLACE VIEW complaint_stats AS
SELECT 
    department,
    category,
    status,
    COUNT(*) as count,
    DATE(created_at) as complaint_date
FROM complaints 
GROUP BY department, category, status, DATE(created_at);

-- Create a stored procedure to get complaint summary
DELIMITER //
CREATE PROCEDURE GetComplaintSummary()
BEGIN
    SELECT 
        'Total Complaints' as metric,
        COUNT(*) as value
    FROM complaints
    
    UNION ALL
    
    SELECT 
        'Pending Complaints' as metric,
        COUNT(*) as value
    FROM complaints 
    WHERE status = 'PENDING'
    
    UNION ALL
    
    SELECT 
        'Resolved Complaints' as metric,
        COUNT(*) as value
    FROM complaints 
    WHERE status = 'RESOLVED'
    
    UNION ALL
    
    SELECT 
        'In Progress Complaints' as metric,
        COUNT(*) as value
    FROM complaints 
    WHERE status = 'IN_PROGRESS';
END //
DELIMITER ;

-- Create a function to get resolution rate
DELIMITER //
CREATE FUNCTION GetResolutionRate() 
RETURNS DECIMAL(5,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE total_count INT;
    DECLARE resolved_count INT;
    DECLARE resolution_rate DECIMAL(5,2);
    
    SELECT COUNT(*) INTO total_count FROM complaints;
    SELECT COUNT(*) INTO resolved_count FROM complaints WHERE status = 'RESOLVED';
    
    IF total_count > 0 THEN
        SET resolution_rate = (resolved_count * 100.0) / total_count;
    ELSE
        SET resolution_rate = 0.00;
    END IF;
    
    RETURN resolution_rate;
END //
DELIMITER ;

-- Display success message
SELECT 'Database setup completed successfully!' as Status;
SELECT 'Sample data inserted. You can now run the Spring Boot application.' as Message;

-- Show the created table structure
DESCRIBE complaints;

-- Show sample data
SELECT * FROM complaints LIMIT 5;

-- Show statistics
CALL GetComplaintSummary();

-- Show resolution rate
SELECT CONCAT('Resolution Rate: ', GetResolutionRate(), '%') as Resolution_Rate;
