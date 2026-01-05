create database freecamp;
use freecamp;
CREATE TABLE event_master (
  event_id INT PRIMARY KEY,
  event_name VARCHAR(100),
  event_type VARCHAR(50),
  organizer VARCHAR(100),
  district VARCHAR(50),
  location VARCHAR(100),
  date DATE,
  time VARCHAR(20),
  contact_person VARCHAR(50),
  contact_number VARCHAR(15),
  registration_link VARCHAR(200)
);
CREATE TABLE volunteer_details (
  volunteer_id INT PRIMARY KEY,
  name VARCHAR(100),
  age INT,
  gender VARCHAR(10),
  district VARCHAR(50),
  phone VARCHAR(15),
  event_id INT,
  FOREIGN KEY (event_id) REFERENCES event_master(event_id));
  CREATE TABLE participant_feedback (
  feedback_id INT PRIMARY KEY,
  event_id INT,
  rating INT CHECK (rating BETWEEN 1 AND 5),
  comments TEXT,
  district VARCHAR(50),
  FOREIGN KEY (event_id) REFERENCES event_master(event_id)
);
  INSERT INTO event_master VALUES
(1, 'Blood Donation Drive', 'Blood Donation', 'Red Cross', 'Chennai', 'Apollo Hospital', '2025-10-20', '10 AM - 4 PM', 'Dr. Ravi', '9876543210', 'https://redcross.in/register'),
(2, 'Free Food Camp', 'Free Food', 'TN Govt', 'Madurai', 'Anna Nagar Ground', '2025-10-22', '12 PM - 3 PM', 'Ms. Meena', '9845123456', NULL),
(3, 'Job Fair 2025', 'Job Fair', 'TNSDC', 'Coimbatore', 'Codissia Hall', '2025-10-25', '9 AM - 5 PM', 'Mr. Arjun', '9797979797', 'https://tnsdc.in/jobfair'),
(4, 'Sports Camp for Youth', 'Sports Camp', 'Local NGO', 'Salem', 'Nehru Stadium', '2025-10-28', '8 AM - 1 PM', 'Coach Bala', '9123456789', NULL),
(5, 'Health Awareness Camp', 'Blood Donation', 'Apollo Outreach', 'Trichy', 'City Clinic', '2025-11-02', '9 AM - 2 PM', 'Dr. Sangeetha', '9888888888', NULL),
(6, 'Free Meals for All', 'Free Food', 'Akshaya Trust', 'Tirunelveli', 'Main Bus Stand', '2025-11-05', '1 PM - 4 PM', 'Mr. Kumar', '9812345678', NULL),
(7, 'Career Expo', 'Job Fair', 'Infosys Foundation', 'Erode', 'Tech Park Hall', '2025-11-08', '10 AM - 5 PM', 'Ms. Anjali', '9876543211', 'https://careerexpo.com'),
(8, 'District Sports Meet', 'Sports Camp', 'Sports Authority TN', 'Thanjavur', 'Govt Stadium', '2025-11-10', '7 AM - 12 PM', 'Mr. Rajesh', '9000000001', NULL),
(9, 'Blood Camp at College', 'Blood Donation', 'Rotary Club', 'Vellore', 'VIT Campus', '2025-11-12', '10 AM - 3 PM', 'Dr. Nithya', '9000000002', NULL),
(10, 'Community Kitchen', 'Free Food', 'Local Panchayat', 'Dindigul', 'Market Area', '2025-11-15', '11 AM - 2 PM', 'Mr. Mani', '9000000003', NULL),
(11, 'Job Connect 2025', 'Job Fair', 'TN Skill Mission', 'Namakkal', 'Govt College Hall', '2025-11-18', '9 AM - 4 PM', 'Ms. Rekha', '9000000004', 'https://jobconnect.tn.gov.in'),
(12, 'Youth Sports Carnival', 'Sports Camp', 'College Union', 'Karur', 'College Grounds', '2025-11-20', '8 AM - 1 PM', 'Coach Arun', '9000000005', NULL),
(13, 'Blood Donation Awareness', 'Blood Donation', 'Lions Club', 'Theni', 'Govt Hospital', '2025-11-22', '10 AM - 2 PM', 'Dr. Priya', '9000000006', NULL),
(14, 'Free Food Distribution', 'Free Food', 'Sai Trust', 'Pudukkottai', 'Temple Street', '2025-11-25', '12 PM - 3 PM', 'Mr. Siva', '9000000007', NULL),
(15, 'Job Fair for Graduates', 'Job Fair', 'College Placement Cell', 'Tuticorin', 'Engineering College', '2025-11-28', '10 AM - 4 PM', 'Ms. Deepa', '9000000008', 'https://tuticorinjobfair.edu');
select * from event_master;
INSERT INTO volunteer_details VALUES
(1, 'Kavitha', 22, 'Female', 'Chennai', '9000000001', 1),
(2, 'Ramesh', 28, 'Male', 'Madurai', '9000000002', 2),
(3, 'Priya', 24, 'Female', 'Coimbatore', '9000000003', 3),
(4, 'Vikram', 30, 'Male', 'Salem', '9000000004', 4),
(5, 'Anu', 21, 'Female', 'Trichy', '9000000005', 5),
(6, 'Karthik', 27, 'Male', 'Tirunelveli', '9000000006', 6),
(7, 'Divya', 23, 'Female', 'Erode', '9000000007', 7),
(8, 'Suresh', 29, 'Male', 'Thanjavur', '9000000008', 8),
(9, 'Meena', 26, 'Female', 'Vellore', '9000000009', 9),
(10, 'Arun', 25, 'Male', 'Dindigul', '9000000010', 10),
(11, 'Lakshmi', 22, 'Female', 'Namakkal', '9000000011', 11),
(12, 'Bala', 28, 'Male', 'Karur', '9000000012', 12),
(13, 'Sneha', 24, 'Female', 'Theni', '9000000013', 13),
(14, 'Manoj', 30, 'Male', 'Pudukkottai', '9000000014', 14),
(15, 'Geetha', 23, 'Female', 'Tuticorin', '9000000015', 15);
select * from volunteer_details;
INSERT INTO participant_feedback VALUES
(1, 1, 5, 'Well organized and hygienic.', 'Chennai'),
(2, 2, 4, 'Food was good, crowd management could improve.', 'Madurai'),
(3, 3, 5, 'Great opportunity for freshers!', 'Coimbatore'),
(4, 4, 3, 'Fun activities but limited equipment.', 'Salem'),
(5, 5, 4, 'Good awareness session.', 'Trichy'),
(6, 6, 5, 'Very generous and well managed.', 'Tirunelveli'),
(7, 7, 4, 'Useful for job seekers.', 'Erode'),
(8, 8, 3, 'Energetic but needed more volunteers.', 'Thanjavur'),
(9, 9, 5, 'Excellent coordination.', 'Vellore'),
(10, 10, 4, 'Nice initiative by local leaders.', 'Dindigul'),
(11, 11, 5, 'Very professional and helpful.', 'Namakkal'),
(12, 12, 3, 'Good turnout, but few activities.', 'Karur'),
(13, 13, 4, 'Informative and well attended.', 'Theni'),
(14, 14, 5, 'Delicious food and great service.', 'Pudukkottai'),
(15, 15, 4, 'Helpful for graduates.', 'Tuticorin');
select * from participant_feedback;
select * from event_master;
-- Event Analysis Queries
-- 1. Events by District
SELECT district, COUNT(*) AS total_events
FROM event_master
GROUP BY district
ORDER BY total_events DESC;

-- 2. Most Common Event Type
select event_type ,count(*) as total
from event_master group by event_type
order by total;

-- 3. Events by Month
select date as month ,count(*) as total_event 
from event_master
group by date 
order by total_event;

-- 4. Upcoming Events in Chennai (Next 7 Days)
SELECT event_name, event_type, location, date, time
FROM event_master
WHERE district = 'Chennai'
  AND date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY)
ORDER BY date;
-- Event Type Distribution
SELECT event_type, COUNT(*) AS total_events
FROM event_master
GROUP BY event_type;

-- Volunteer & Participation Queries
-- Volunteer Count by District
select * from volunteer_details;
select district,count(*) as count
from volunteer_details 
group by district
order by count;
-- Volunteers per Event
SELECT e.event_name, COUNT(v.volunteer_id) AS volunteer_count
FROM event_master e
JOIN volunteer_details v ON e.event_id = v.event_id
GROUP BY e.event_name
ORDER BY volunteer_count DESC;
-- Feedback & Sentiment Queries
-- Average Rating by District
SELECT e.district, ROUND(AVG(p.rating), 2) AS avg_rating
FROM participant_feedback p
JOIN event_master e ON p.event_id = e.event_id
GROUP BY e.district
ORDER BY avg_rating DESC;
-- Top-Rated Events
SELECT e.event_name, ROUND(AVG(p.rating), 2) AS avg_rating
FROM participant_feedback p
JOIN event_master e ON p.event_id = e.event_id
GROUP BY e.event_name
ORDER BY avg_rating DESC
LIMIT 5;

-- Feedback Comments for Blood Donation Events
SELECT e.event_name, p.comments
FROM participant_feedback p
JOIN event_master e ON p.event_id = e.event_id
WHERE e.event_type = 'Blood Donation';
-- Districts with Fewer Than 2 Events
SELECT district
FROM event_master
GROUP BY district
HAVING COUNT(*) < 2;
