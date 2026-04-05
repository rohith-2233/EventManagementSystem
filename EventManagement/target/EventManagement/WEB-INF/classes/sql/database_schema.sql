-- Database creation script for Event Management Platform

-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS event_management;

-- Use the database
USE event_management;

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS rsvps;
DROP TABLE IF EXISTS events;

-- Create events table
CREATE TABLE events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    event_date DATETIME NOT NULL,
    location VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    event_type VARCHAR(50) NOT NULL,
    max_attendees INT NOT NULL DEFAULT 50,
    current_attendees INT NOT NULL DEFAULT 0,
    created_by VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- Indexes for faster queries
    INDEX idx_event_type (event_type),
    INDEX idx_event_date (event_date),
    INDEX idx_location (location(50))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create RSVPs table
CREATE TABLE rsvps (
    rsvp_id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    user_name VARCHAR(100) NOT NULL,
    user_email VARCHAR(100) NOT NULL,
    attendee_count INT NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign key constraints
    CONSTRAINT fk_rsvp_event FOREIGN KEY (event_id) 
        REFERENCES events(event_id) ON DELETE CASCADE,
    
    -- Enforce unique RSVP per email per event
    UNIQUE KEY unique_rsvp (event_id, user_email),
    
    -- Indexes
    INDEX idx_event_id (event_id),
    INDEX idx_user_email (user_email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert sample event types for demonstration
-- You can uncomment these if you want sample data

/*
-- Sample Conference Events
INSERT INTO events (event_name, event_date, location, description, event_type, max_attendees, created_by) VALUES
('Tech Innovation Summit', DATE_ADD(NOW(), INTERVAL 30 DAY), 'Convention Center, New York', 'Annual technology conference showcasing the latest innovations and trends in the tech industry.', 'Conference', 200, 'admin@example.com'),
('Healthcare Symposium', DATE_ADD(NOW(), INTERVAL 45 DAY), 'Medical Center, Boston', 'Join healthcare professionals to discuss advancements in medical technology and patient care.', 'Conference', 150, 'admin@example.com'),
('Business Leadership Forum', DATE_ADD(NOW(), INTERVAL 60 DAY), 'Grand Hotel, Chicago', 'Connect with business leaders and learn strategies for effective leadership in the modern workplace.', 'Conference', 100, 'admin@example.com');

-- Sample Wedding Events
INSERT INTO events (event_name, event_date, location, description, event_type, max_attendees, created_by) VALUES
('Smith & Johnson Wedding', DATE_ADD(NOW(), INTERVAL 90 DAY), 'Lakeside Garden, Miami', 'Join us in celebrating the union of Emily Smith and Michael Johnson. Reception to follow ceremony.', 'Wedding', 120, 'emily@example.com'),
('Garcia & Lee Celebration', DATE_ADD(NOW(), INTERVAL 100 DAY), 'Sunset Beach Resort, San Diego', 'Maria Garcia and David Lee invite you to their wedding ceremony and reception by the beach.', 'Wedding', 80, 'maria@example.com');

-- Sample Workshop Events
INSERT INTO events (event_name, event_date, location, description, event_type, max_attendees, created_by) VALUES
('Creative Writing Workshop', DATE_ADD(NOW(), INTERVAL 15 DAY), 'Public Library, Seattle', 'Develop your creative writing skills with guidance from published authors.', 'Workshop', 30, 'writer@example.com'),
('Digital Marketing Masterclass', DATE_ADD(NOW(), INTERVAL 25 DAY), 'Business Center, Atlanta', 'Learn the latest digital marketing strategies and tools to grow your business online.', 'Workshop', 50, 'marketer@example.com'),
('Photography Basics', DATE_ADD(NOW(), INTERVAL 20 DAY), 'Art Studio, Denver', 'Hands-on workshop covering the fundamentals of photography for beginners.', 'Workshop', 25, 'photo@example.com');

-- Sample Party Events
INSERT INTO events (event_name, event_date, location, description, event_type, max_attendees, created_by) VALUES
('Annual Company Gala', DATE_ADD(NOW(), INTERVAL 75 DAY), 'Luxury Hotel Ballroom, Las Vegas', 'Join us for a night of celebration, awards, and entertainment at our annual company gala.', 'Party', 150, 'events@company.com'),
('New Year Countdown', DATE_ADD(NOW(), INTERVAL 180 DAY), 'City Center Plaza, Los Angeles', 'Ring in the New Year with music, food, and a spectacular fireworks display.', 'Party', 500, 'cityevents@example.com'),
('Summer Beach Party', DATE_ADD(NOW(), INTERVAL 40 DAY), 'Oceanside Park, Miami', 'Celebrate summer with games, barbecue, and fun at our annual beach party.', 'Party', 200, 'parks@example.com');
*/
