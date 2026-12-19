CREATE DATABASE university_dormitory_management;
USE university_dormitory_management;
SHOW DATABASES;
SELECT DATABASE();

USE university_dormitory_management;

CREATE TABLE Buildings (
    building_id INT AUTO_INCREMENT PRIMARY KEY,
    building_number VARCHAR(10) NOT NULL UNIQUE,
    building_name VARCHAR(100),
    building_type VARCHAR(50) NOT NULL,
    description TEXT
);

INSERT INTO Buildings
(building_number, building_name, building_type, description)
VALUES
('08', 'Staff Building', 'Staff',
 'Building for teachers and dormitory staff'),

('12', 'International Student Dormitory', 'International',
 'Dormitory for international students'),
 
('13', 'Chinese Student Dormitory 13', 'Chinese',
 'Dormitory for Chinese students'),

('14', 'Chinese Student Dormitory 14', 'Chinese',
 'Dormitory for Chinese students');
 
SELECT * FROM Buildings;

CREATE TABLE Floors (
    floor_id INT AUTO_INCREMENT PRIMARY KEY,
    building_id INT NOT NULL,
    floor_number INT NOT NULL,
    floor_gender ENUM('Male', 'Female') DEFAULT NULL,

    FOREIGN KEY (building_id)
        REFERENCES Buildings(building_id),

    UNIQUE (building_id, floor_number)
);

INSERT INTO Floors (building_id, floor_number, floor_gender)
SELECT
    building_id,
    floor_number,
    CASE
        WHEN floor_number <= 15 THEN 'Male'
        ELSE 'Female'
    END
FROM Buildings
CROSS JOIN (
    SELECT 1 AS floor_number UNION ALL
    SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL
    SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL
    SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10 UNION ALL
    SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL
    SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16 UNION ALL
    SELECT 17 UNION ALL SELECT 18 UNION ALL SELECT 19 UNION ALL
    SELECT 20 UNION ALL SELECT 21 UNION ALL SELECT 22 UNION ALL
    SELECT 23 UNION ALL SELECT 24 UNION ALL SELECT 25
) AS FloorNumbers
WHERE building_number = '12';

INSERT INTO Floors (building_id, floor_number, floor_gender)
SELECT building_id, 1, NULL
FROM Buildings
WHERE building_number = '08';

INSERT INTO Floors (building_id, floor_number, floor_gender)
SELECT building_id, 2, NULL
FROM Buildings
WHERE building_number = '08';

SELECT
    b.building_number,
    f.floor_number,
    f.floor_gender
FROM Floors f
JOIN Buildings b
    ON f.building_id = b.building_id
ORDER BY b.building_number, f.floor_number;

CREATE TABLE Apartments (
    apartment_id INT AUTO_INCREMENT PRIMARY KEY,
    floor_id INT NOT NULL,
    apartment_number VARCHAR(10) NOT NULL,
    maximum_capacity INT DEFAULT 5,
    apartment_status ENUM('Available', 'Occupied', 'Partially Occupied')
        DEFAULT 'Available',

    FOREIGN KEY (floor_id)
        REFERENCES Floors(floor_id),

    UNIQUE (floor_id, apartment_number)
);

INSERT INTO Apartments
(floor_id, apartment_number, maximum_capacity)
SELECT
    f.floor_id,
    CONCAT('12', LPAD(n.apartment_no, 2, '0')),
    5
FROM Floors f
JOIN Buildings b
    ON f.building_id = b.building_id
CROSS JOIN (
    SELECT 1 AS apartment_no
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
    UNION ALL SELECT 5
    UNION ALL SELECT 6
) n
WHERE b.building_number = '12';

SELECT COUNT(*) AS total_apartments
FROM Apartments;

SELECT
    b.building_number,
    f.floor_number,
    a.apartment_number,
    a.maximum_capacity
FROM Apartments a
JOIN Floors f ON a.floor_id = f.floor_id
JOIN Buildings b ON f.building_id = b.building_id
WHERE b.building_number = '12'
ORDER BY f.floor_number, a.apartment_number;

CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    apartment_id INT NOT NULL,
    room_name VARCHAR(50) NOT NULL,
    room_type ENUM('Double', 'Single') NOT NULL,
    maximum_capacity INT NOT NULL,
    room_status ENUM('Available', 'Occupied', 'Partially Occupied')
        DEFAULT 'Available',

    FOREIGN KEY (apartment_id)
        REFERENCES Apartments(apartment_id),

    UNIQUE (apartment_id, room_name)
);

INSERT INTO Rooms
(apartment_id, room_name, room_type, maximum_capacity)
SELECT
    a.apartment_id,
    r.room_name,
    r.room_type,
    r.maximum_capacity
FROM Apartments a
CROSS JOIN (
    SELECT 'Double A' AS room_name, 'Double' AS room_type, 2 AS maximum_capacity
    UNION ALL
    SELECT 'Double B', 'Double', 2
    UNION ALL
    SELECT 'Single', 'Single', 1
) r
JOIN Floors f
    ON a.floor_id = f.floor_id
JOIN Buildings b
    ON f.building_id = b.building_id
WHERE b.building_number = '12';

SELECT COUNT(*) AS total_rooms
FROM Rooms;

SELECT
    room_name,
    room_type,
    maximum_capacity,
    COUNT(*) AS total
FROM Rooms
GROUP BY room_name, room_type, maximum_capacity
ORDER BY room_name;

CREATE TABLE Countries (
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO Countries (country_name)
VALUES
('Bangladesh'), ('Pakistan'), ('India'), ('Nepal'), ('Sri Lanka'), ('Malaysia'),
('Indonesia'), ('Thailand'), ('Vietnam'), ('South Korea'), ('Egypt'), ('Nigeria'),
('Kenya'), ('Russia'), ('Turkey'), ('Uzbekistan'); 

SELECT * FROM Countries
ORDER BY country_name;

CREATE TABLE Majors (
    major_id INT AUTO_INCREMENT PRIMARY KEY,
    major_code VARCHAR(20) NOT NULL UNIQUE,
    major_name VARCHAR(150) NOT NULL
);

INSERT INTO Majors (major_code, major_name)
VALUES
('CST', 'Computer Science and Technology'),
('AI', 'Artificial Intelligence'),
('EIE', 'Electronic and Information Engineering');

SELECT * FROM Majors;

USE university_dormitory_management;

CREATE TABLE Students (
    student_id VARCHAR(30) PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    gender ENUM('Male', 'Female') NOT NULL,

    country_id INT NOT NULL,
    major_id INT NOT NULL,

    degree_level ENUM('Bachelor''s', 'Master''s') NOT NULL,
    study_year INT NOT NULL,

    enrollment_year YEAR NOT NULL,
    expected_graduation_year YEAR,

    student_status ENUM('Active', 'Graduated', 'Dropped')
        DEFAULT 'Active',

    FOREIGN KEY (country_id)
        REFERENCES Countries(country_id),

    FOREIGN KEY (major_id)
        REFERENCES Majors(major_id),

    CHECK (study_year BETWEEN 1 AND 3)
);

CREATE TABLE Languages (
    language_id INT AUTO_INCREMENT PRIMARY KEY,
    language_name VARCHAR(100) NOT NULL UNIQUE
);

SELECT * FROM Languages
ORDER BY language_name;INSERT INTO Languages (language_name)
VALUES
('Bengali'), ('English'), ('Urdu'), ('Hindi'), ('Nepali'), ('Sinhala'), ('Malay'), ('Indonesian'),
('Thai'), ('Vietnamese'), ('Korean'), ('Arabic'), ('Russian'), ('Turkish'), ('Uzbek');

SELECT * FROM Languages
ORDER BY language_name;
SELECT COUNT(*) AS total_languages
FROM Languages;

ALTER TABLE Students
ADD COLUMN language_id INT,
ADD CONSTRAINT fk_student_language
FOREIGN KEY (language_id)
REFERENCES Languages(language_id);

CREATE TABLE Accommodation_Preferences (
    preference_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(30) NOT NULL UNIQUE,

    religion VARCHAR(100) DEFAULT NULL,
    preferred_country_id INT DEFAULT NULL,

    cultural_preferences TEXT,
    religious_accommodation_preferences TEXT,
    roommate_preferences TEXT,

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (preferred_country_id)
        REFERENCES Countries(country_id)
);

USE university_dormitory_management;

CREATE TABLE Room_Allocations (
    allocation_id INT AUTO_INCREMENT PRIMARY KEY,

    student_id VARCHAR(30) NOT NULL,
    room_id INT NOT NULL,

    bed_number INT NOT NULL,

    check_in_date DATE NOT NULL,
    check_out_date DATE DEFAULT NULL,

    allocation_status ENUM(
        'Active',
        'Completed',
        'Cancelled'
    ) DEFAULT 'Active',

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (room_id)
        REFERENCES Rooms(room_id),

    UNIQUE (room_id, bed_number),

    CHECK (bed_number >= 1),

    CHECK (
        check_out_date IS NULL
        OR check_out_date >= check_in_date
    )
);

CREATE TABLE Room_Change_History (
    change_id INT AUTO_INCREMENT PRIMARY KEY,

    student_id VARCHAR(30) NOT NULL,

    old_allocation_id INT NOT NULL,
    new_allocation_id INT NOT NULL,

    change_date DATE NOT NULL,
    change_reason TEXT,

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (old_allocation_id)
        REFERENCES Room_Allocations(allocation_id),

    FOREIGN KEY (new_allocation_id)
        REFERENCES Room_Allocations(allocation_id)
);

USE university_dormitory_management;

CREATE TABLE Student_Status_History (
    history_id INT AUTO_INCREMENT PRIMARY KEY,

    student_id VARCHAR(30) NOT NULL,

    previous_status ENUM(
        'Active',
        'Graduated',
        'Dropped'
    ),

    new_status ENUM(
        'Active',
        'Graduated',
        'Dropped'
    ) NOT NULL,

    change_date DATE NOT NULL,
    remarks TEXT,

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id)
);

CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

INSERT INTO Departments (department_name, description)
VALUES
('Dormitory Management',
 'Responsible for dormitory administration and management'),

('Electrician Team',
 'Responsible for electrical maintenance'),

('Cleaning Team',
 'Responsible for building cleaning and hygiene'),

('Water Maintenance Team',
 'Responsible for water supply and plumbing maintenance'),

('Student Management Team',
 'Responsible for student-related administrative services'),

('CST Department',
 'Computer Science and Technology academic department'),

('AI Department',
 'Artificial Intelligence academic department'),

('EIE Department',
 'Electronic and Information Engineering academic department');

SELECT COUNT(*) AS total_departments
FROM Departments;

USE university_dormitory_management;

CREATE TABLE Staff_Positions (
    position_id INT AUTO_INCREMENT PRIMARY KEY,
    department_id INT NOT NULL,
    position_name VARCHAR(100) NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    UNIQUE (department_id, position_name)
);

INSERT INTO Staff_Positions (department_id, position_name)
SELECT department_id, 'Dormitory Manager'
FROM Departments
WHERE department_name = 'Dormitory Management';

INSERT INTO Staff_Positions (department_id, position_name)
SELECT department_id, 'Electrician'
FROM Departments
WHERE department_name = 'Electrician Team';

INSERT INTO Staff_Positions (department_id, position_name)
SELECT department_id, 'Cleaner'
FROM Departments
WHERE department_name = 'Cleaning Team';

INSERT INTO Staff_Positions (department_id, position_name)
SELECT department_id, 'Water Maintenance Technician'
FROM Departments
WHERE department_name = 'Water Maintenance Team';

INSERT INTO Staff_Positions (department_id, position_name)
SELECT department_id, 'Student Management Officer'
FROM Departments
WHERE department_name = 'Student Management Team';

INSERT INTO Staff_Positions (department_id, position_name)
SELECT department_id, 'Teacher'
FROM Departments
WHERE department_name IN (
    'CST Department',
    'AI Department',
    'EIE Department'
);

SELECT
    d.department_name,
    sp.position_name
FROM Staff_Positions sp
JOIN Departments d
    ON sp.department_id = d.department_id
ORDER BY d.department_id;

USE university_dormitory_management;

CREATE TABLE Offices (
    office_id INT AUTO_INCREMENT PRIMARY KEY,
    floor_id INT NOT NULL,
    office_name VARCHAR(100) NOT NULL,
    office_type ENUM('Staff Office', 'Teacher Office') NOT NULL,

    FOREIGN KEY (floor_id)
        REFERENCES Floors(floor_id),

    UNIQUE (floor_id, office_name)
);

INSERT INTO Offices (floor_id, office_name, office_type)
SELECT
    f.floor_id,
    'Staff Office',
    'Staff Office'
FROM Floors f
JOIN Buildings b
    ON f.building_id = b.building_id
WHERE b.building_number = '08'
AND f.floor_number = 1;

INSERT INTO Offices (floor_id, office_name, office_type)
SELECT
    f.floor_id,
    'Teacher Office',
    'Teacher Office'
FROM Floors f
JOIN Buildings b
    ON f.building_id = b.building_id
WHERE b.building_number = '08'
AND f.floor_number = 2;

SELECT
    b.building_number,
    f.floor_number,
    o.office_name,
    o.office_type
FROM Offices o
JOIN Floors f
    ON o.floor_id = f.floor_id
JOIN Buildings b
    ON f.building_id = b.building_id
WHERE b.building_number = '08';

USE university_dormitory_management;

CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_name VARCHAR(100) NOT NULL,
    gender ENUM('Male', 'Female') DEFAULT NULL,

    position_id INT NOT NULL,
    building_id INT NOT NULL,
    office_id INT DEFAULT NULL,

    employment_status ENUM(
        'Active',
        'Inactive'
    ) DEFAULT 'Active',

    FOREIGN KEY (position_id)
        REFERENCES Staff_Positions(position_id),

    FOREIGN KEY (building_id)
        REFERENCES Buildings(building_id),

    FOREIGN KEY (office_id)
        REFERENCES Offices(office_id)
);

USE university_dormitory_management;

CREATE TABLE Staff_Majors (
    staff_major_id INT AUTO_INCREMENT PRIMARY KEY,

    staff_id INT NOT NULL,
    major_id INT NOT NULL,

    FOREIGN KEY (staff_id)
        REFERENCES Staff(staff_id),

    FOREIGN KEY (major_id)
        REFERENCES Majors(major_id),

    UNIQUE (staff_id, major_id)
);

USE university_dormitory_management;

SHOW TABLES;
INSERT INTO Staff (staff_name, position_id, building_id, office_id)
SELECT
    'Mr Damien',
    sp.position_id,
    b.building_id,
    o.office_id
FROM Staff_Positions sp
JOIN Departments d ON sp.department_id = d.department_id
JOIN Buildings b ON b.building_number = '08'
JOIN Floors f ON f.building_id = b.building_id
    AND f.floor_number = 2
JOIN Offices o ON o.floor_id = f.floor_id
WHERE d.department_name = 'CST Department'
  AND sp.position_name = 'Teacher';
  
  INSERT INTO Staff (staff_name, position_id, building_id, office_id)
SELECT
    'Miss Meng',
    sp.position_id,
    b.building_id,
    o.office_id
FROM Staff_Positions sp
JOIN Departments d ON sp.department_id = d.department_id
JOIN Buildings b ON b.building_number = '08'
JOIN Floors f ON f.building_id = b.building_id
    AND f.floor_number = 2
JOIN Offices o ON o.floor_id = f.floor_id
WHERE d.department_name = 'AI Department'
  AND sp.position_name = 'Teacher';
  
UPDATE Staff
SET gender = 'Male'
WHERE staff_id = 1;

UPDATE Staff
SET gender = 'Female'
WHERE staff_id = 2;

SELECT staff_id, staff_name, gender
FROM Staff;

INSERT INTO Staff_Majors (staff_id, major_id)
SELECT s.staff_id, m.major_id
FROM Staff s
JOIN Majors m
WHERE
    (s.staff_name = 'Mr Damien' AND m.major_code = 'CST')
    OR
    (s.staff_name = 'Miss Meng' AND m.major_code IN ('AI', 'EIE'));
    
SELECT
    s.staff_name,
    m.major_code,
    m.major_name
FROM Staff_Majors sm
JOIN Staff s ON sm.staff_id = s.staff_id
JOIN Majors m ON sm.major_id = m.major_id;

INSERT INTO Staff (staff_name, position_id, building_id, office_id)
SELECT
    'Ayis',
    sp.position_id,
    b.building_id,
    o.office_id
FROM Staff_Positions sp
JOIN Departments d ON sp.department_id = d.department_id
JOIN Buildings b ON b.building_number = '08'
JOIN Floors f ON f.building_id = b.building_id
    AND f.floor_number = 1
JOIN Offices o ON o.floor_id = f.floor_id
WHERE d.department_name = 'Dormitory Management'
  AND sp.position_name = 'Dormitory Manager';
  
SELECT
    s.staff_id,
    s.staff_name,
    s.gender,
    b.building_number,
    d.department_name,
    sp.position_name,
    o.office_name,
    s.employment_status
FROM Staff s
JOIN Buildings b
    ON s.building_id = b.building_id
JOIN Staff_Positions sp
    ON s.position_id = sp.position_id
JOIN Departments d
    ON sp.department_id = d.department_id
LEFT JOIN Offices o
    ON s.office_id = o.office_id;

INSERT INTO Staff
    (staff_name, gender, position_id, building_id, office_id)

SELECT
    x.staff_name,
    x.gender,
    sp.position_id,
    b.building_id,
    o.office_id

FROM (
    SELECT 'Zhang Wei' AS staff_name, 'Male' AS gender,
           'Electrician Team' AS department_name,
           'Electrician' AS position_name

    UNION ALL

    SELECT 'Li Qiang', 'Male',
           'Electrician Team', 'Electrician'

    UNION ALL

    SELECT 'Wang Fang', 'Female',
           'Cleaning Team', 'Cleaner'

    UNION ALL

    SELECT 'Liu Mei', 'Female',
           'Cleaning Team', 'Cleaner'

    UNION ALL

    SELECT 'Chen Hao', 'Male',
           'Water Maintenance Team', 'Water Maintenance Technician'

    UNION ALL

    SELECT 'Zhao Lin', 'Female',
           'Water Maintenance Team', 'Water Maintenance Technician'

    UNION ALL

    SELECT 'Huang Jun', 'Male',
           'Student Management Team', 'Student Management Officer'

    UNION ALL

    SELECT 'Sun Yan', 'Female',
           'Student Management Team', 'Student Management Officer'
) AS x

JOIN Departments d
    ON d.department_name = x.department_name

JOIN Staff_Positions sp
    ON sp.department_id = d.department_id
    AND sp.position_name = x.position_name

JOIN Buildings b
    ON b.building_number = '08'

JOIN Floors f
    ON f.building_id = b.building_id
    AND f.floor_number = 1

JOIN Offices o
    ON o.floor_id = f.floor_id
    AND o.office_type = 'Staff Office';
    
SELECT * FROM Staff;

CREATE VIEW Staff_Complete_Profile AS
SELECT
    s.staff_id,
    s.staff_name,
    s.gender,
    b.building_number,
    d.department_name,
    sp.position_name,
    o.office_name,
    GROUP_CONCAT(
        DISTINCT m.major_code
        ORDER BY m.major_code
        SEPARATOR ', '
    ) AS teaching_majors,
    s.employment_status
FROM Staff s
JOIN Buildings b
    ON s.building_id = b.building_id
JOIN Staff_Positions sp
    ON s.position_id = sp.position_id
JOIN Departments d
    ON sp.department_id = d.department_id
LEFT JOIN Offices o
    ON s.office_id = o.office_id
LEFT JOIN Staff_Majors sm
    ON s.staff_id = sm.staff_id
LEFT JOIN Majors m
    ON sm.major_id = m.major_id
GROUP BY
    s.staff_id,
    s.staff_name,
    s.gender,
    b.building_number,
    d.department_name,
    sp.position_name,
    o.office_name,
    s.employment_status;
    
SELECT * FROM Staff_Complete_Profile;

CREATE VIEW Student_Complete_Profile AS
SELECT
    s.student_id,
    s.student_name,
    s.gender,
    c.country_name,
    l.language_name AS main_language,
    ap.religion,
    m.major_code,
    m.major_name,
    s.degree_level,
    s.study_year,
    s.enrollment_year,
    s.expected_graduation_year,
    s.student_status,
    pc.country_name AS preferred_roommate_country,
    ap.cultural_preferences,
    ap.religious_accommodation_preferences,
    ap.roommate_preferences,
    b.building_number,
    f.floor_number,
    a.apartment_number,
    r.room_name
FROM Students s
JOIN Countries c
    ON s.country_id = c.country_id
JOIN Majors m
    ON s.major_id = m.major_id
LEFT JOIN Languages l
    ON s.language_id = l.language_id
LEFT JOIN Accommodation_Preferences ap
    ON s.student_id = ap.student_id
LEFT JOIN Countries pc
    ON ap.preferred_country_id = pc.country_id
LEFT JOIN Room_Allocations ra
    ON s.student_id = ra.student_id
    AND ra.allocation_status = 'Active'
    AND ra.check_out_date IS NULL
LEFT JOIN Rooms r
    ON ra.room_id = r.room_id
LEFT JOIN Apartments a
    ON r.apartment_id = a.apartment_id
LEFT JOIN Floors f
    ON a.floor_id = f.floor_id
LEFT JOIN Buildings b
    ON f.building_id = b.building_id;

SELECT * FROM Student_Complete_Profile;

INSERT INTO Students (
    student_id, student_name, gender,
    country_id, language_id, major_id,
    degree_level, study_year,
    enrollment_year, expected_graduation_year,
    student_status
)
WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numbers WHERE n < 100
),
student_data AS (
    SELECT
        n,
        CONCAT(
            ELT(MOD(n-1,10)+1,
            'Daniel','Amina','Hassan','Maya','Yusuf',
            'Sara','Arman','Nadia','Min','Amir'),
            ' ',
            ELT(MOD(FLOOR((n-1)/10),10)+1,
            'Rahman','Khan','Patel','Silva','Ahmed',
            'Tan','Kim','Hassan','Yusuf','Chen')
        ) AS student_name,
        IF(MOD(n,2)=0,'Female','Male') AS gender,

        ELT(MOD(n-1,16)+1,
        'Bangladesh','Pakistan','India','Nepal',
        'Sri Lanka','Malaysia','Indonesia','Thailand',
        'Vietnam','South Korea','Egypt','Nigeria',
        'Kenya','Russia','Turkey','Uzbekistan') AS country_name,

        ELT(MOD(n-1,16)+1,
        'Bengali','Urdu','Hindi','Nepali',
        'Sinhala','Malay','Indonesian','Thai',
        'Vietnamese','Korean','Arabic','English',
        'English','Russian','Turkish','Uzbek') AS language_name,

        ELT(MOD(n-1,3)+1,'CST','AI','EIE') AS major_code,

        IF(MOD(n,3)=0,'Master''s','Bachelor''s') AS degree_level

    FROM numbers
)
SELECT
    CONCAT('20245308',LPAD(66+x.n,3,'0')),
    x.student_name,
    x.gender,
    c.country_id,
    l.language_id,
    m.major_id,
    x.degree_level,

    CASE
        WHEN x.degree_level='Master''s'
        THEN MOD(x.n-1,2)+1
        ELSE MOD(x.n-1,3)+1
    END,

    CASE
        WHEN x.degree_level='Master''s'
        THEN 2026-MOD(x.n-1,2)
        ELSE 2026-MOD(x.n-1,3)
    END,

    CASE
        WHEN x.degree_level='Master''s' THEN 2028
        ELSE 2029
    END,

    'Active'

FROM student_data x
JOIN Countries c ON c.country_name=x.country_name
JOIN Languages l ON l.language_name=x.language_name
JOIN Majors m ON m.major_code=x.major_code;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT
    s.student_id,
    s.student_name,
    s.gender,
    c.country_name,
    l.language_name AS main_language,
    m.major_code,
    m.major_name,
    s.degree_level,
    s.study_year,
    s.enrollment_year,
    s.expected_graduation_year,
    s.student_status
FROM Students s
LEFT JOIN Countries c ON s.country_id = c.country_id
LEFT JOIN Languages l ON s.language_id = l.language_id
LEFT JOIN Majors m ON s.major_id = m.major_id
ORDER BY s.student_id;

SELECT
    COUNT(*) AS total_students,
    SUM(gender = 'Male') AS male_students,
    SUM(gender = 'Female') AS female_students
FROM Students;

SELECT * FROM Students;
SELECT
    COUNT(*) AS total_students,
    COUNT(language_id) AS students_with_language
FROM Students;

SELECT student_id, student_name
FROM Students
ORDER BY student_id DESC
LIMIT 5;

SELECT
    COUNT(*) AS total_students,
    MAX(student_id) AS highest_student_id
FROM Students;

SELECT
    student_id,
    student_name,
    gender
FROM Students
WHERE student_id BETWEEN '20245308117' AND '20245308166'
ORDER BY student_id;

SELECT student_id, student_name
FROM Students
WHERE student_id BETWEEN '20245308167' AND '20245308216'
ORDER BY student_id;

SELECT
    s.student_id,
    s.student_name,
    s.gender,
    c.country_name,
    l.language_name,
    m.major_code,
    m.major_name,
    s.degree_level,
    s.study_year,
    s.enrollment_year,
    s.expected_graduation_year,
    s.student_status
FROM Students s
LEFT JOIN Countries c ON s.country_id = c.country_id
LEFT JOIN Languages l ON s.language_id = l.language_id
LEFT JOIN Majors m ON s.major_id = m.major_id
WHERE s.student_id BETWEEN '20245308117' AND '20245308166'
ORDER BY s.student_id;

SELECT COUNT(*) AS existing_ids
FROM Students
WHERE student_id BETWEEN '20245308167' AND '20245308216';

INSERT INTO Students (
    student_id, student_name, gender,
    country_id, language_id, major_id,
    degree_level, study_year,
    enrollment_year, expected_graduation_year,
    student_status
)
SELECT
    v.student_id, v.student_name, v.gender,
    c.country_id, l.language_id, m.major_id,
    v.degree_level, v.study_year,
    v.enrollment_year, v.expected_graduation_year,
    'Active'
FROM (
    SELECT '20245308217' student_id, 'Mahmudul Islam' student_name, 'Male' gender, 'Bangladesh' country, 'Bengali' lang, 'CST' major, 'Bachelor''s' degree_level, 1 study_year, 2026 enrollment_year, 2029 expected_graduation_year
    UNION ALL SELECT '20245308218', 'Farzana Akter', 'Female', 'Bangladesh', 'Bengali', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308219', 'Rafiq Uddin', 'Male', 'Bangladesh', 'Bengali', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308220', 'Samira Chowdhury', 'Female', 'Bangladesh', 'Bengali', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308221', 'Hamza Khalid', 'Male', 'Pakistan', 'Urdu', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308222', 'Hira Fatima', 'Female', 'Pakistan', 'Urdu', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308223', 'Aarav Patel', 'Male', 'India', 'Hindi', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308224', 'Meera Nair', 'Female', 'India', 'Hindi', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308225', 'Sagar Shrestha', 'Male', 'Nepal', 'Nepali', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308226', 'Anisha Poudel', 'Female', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308227', 'Dilan Wijesinghe', 'Male', 'Sri Lanka', 'Sinhala', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308228', 'Tharushi Senanayake', 'Female', 'Sri Lanka', 'Sinhala', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308229', 'Muhammad Faiz', 'Male', 'Malaysia', 'Malay', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308230', 'Aina Sofea', 'Female', 'Malaysia', 'Malay', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308231', 'Rizal Maulana', 'Male', 'Indonesia', 'Indonesian', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308232', 'Dewi Anggraini', 'Female', 'Indonesia', 'Indonesian', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308233', 'Kittipong Saeng', 'Male', 'Thailand', 'Thai', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308234', 'Pimchanok Suda', 'Female', 'Thailand', 'Thai', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308235', 'Le Hoang Nam', 'Male', 'Vietnam', 'Vietnamese', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308236', 'Ngoc Bich', 'Female', 'Vietnam', 'Vietnamese', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308237', 'Kim Do-yun', 'Male', 'South Korea', 'Korean', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308238', 'Yoon Ha-eun', 'Female', 'South Korea', 'Korean', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308239', 'Omar Mahmoud', 'Male', 'Egypt', 'Arabic', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308240', 'Salma Ibrahim', 'Female', 'Egypt', 'Arabic', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308241', 'Emeka Nwosu', 'Male', 'Nigeria', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308242', 'Chioma Okoye', 'Female', 'Nigeria', 'English', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308243', 'Samuel Kiptoo', 'Male', 'Kenya', 'English', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308244', 'Grace Wambui', 'Female', 'Kenya', 'English', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308245', 'Nikolai Sokolov', 'Male', 'Russia', 'Russian', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308246', 'Ekaterina Morozova', 'Female', 'Russia', 'Russian', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308247', 'Kerem Aydin', 'Male', 'Turkey', 'Turkish', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308248', 'Defne Arslan', 'Female', 'Turkey', 'Turkish', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308249', 'Jasur Tashpulatov', 'Male', 'Uzbekistan', 'Uzbek', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308250', 'Sevara Ismailova', 'Female', 'Uzbekistan', 'Uzbek', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308251', 'Arif Hossain', 'Male', 'Bangladesh', 'Bengali', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308252', 'Tania Sultana', 'Female', 'Bangladesh', 'Bengali', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308253', 'Saad Ahmed', 'Male', 'Pakistan', 'Urdu', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308254', 'Zara Iqbal', 'Female', 'Pakistan', 'Urdu', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308255', 'Dev Sharma', 'Male', 'India', 'Hindi', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308256', 'Kavya Singh', 'Female', 'India', 'Hindi', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308257', 'Prabin Rai', 'Male', 'Nepal', 'Nepali', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308258', 'Roshni Bista', 'Female', 'Nepal', 'Nepali', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308259', 'Akila Gunawardena', 'Male', 'Sri Lanka', 'Sinhala', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308260', 'Hansini Amarasinghe', 'Female', 'Sri Lanka', 'Sinhala', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308261', 'Daniel Lim', 'Male', 'Malaysia', 'Malay', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308262', 'Nur Amirah', 'Female', 'Malaysia', 'Malay', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308263', 'Bima Prakoso', 'Male', 'Indonesia', 'Indonesian', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308264', 'Lestari Putri', 'Female', 'Indonesia', 'Indonesian', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308265', 'Thanawat Kiet', 'Male', 'Thailand', 'Thai', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308266', 'Chutima Rattanakorn', 'Female', 'Thailand', 'Thai', 'AI', 'Master''s', 1, 2026, 2028
) AS v
JOIN Countries c ON c.country_name = v.country
JOIN Languages l ON l.language_name = v.lang
JOIN Majors m ON m.major_code = v.major;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT COUNT(*) AS existing_ids
FROM Students
WHERE student_id BETWEEN '20245308267' AND '20245308316';

INSERT INTO Students (
    student_id, student_name, gender,
    country_id, language_id, major_id,
    degree_level, study_year,
    enrollment_year, expected_graduation_year,
    student_status
)
SELECT
    v.student_id, v.student_name, v.gender,
    c.country_id, l.language_id, m.major_id,
    v.degree_level, v.study_year,
    v.enrollment_year, v.expected_graduation_year,
    'Active'
FROM (
    SELECT '20245308267' student_id, 'Sabbir Ahmed' student_name, 'Male' gender, 'Bangladesh' country, 'Bengali' lang, 'CST' major, 'Bachelor''s' degree_level, 1 study_year, 2026 enrollment_year, 2029 expected_graduation_year
    UNION ALL SELECT '20245308268', 'Jannatul Ferdous', 'Female', 'Bangladesh', 'Bengali', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308269', 'Noman Siddiqui', 'Male', 'Pakistan', 'Urdu', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308270', 'Maryam Sheikh', 'Female', 'Pakistan', 'Urdu', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308271', 'Vikram Joshi', 'Male', 'India', 'Hindi', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308272', 'Pooja Reddy', 'Female', 'India', 'Hindi', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308273', 'Nischal Basnet', 'Male', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308274', 'Sabina Maharjan', 'Female', 'Nepal', 'Nepali', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308275', 'Dinesh Kumara', 'Male', 'Sri Lanka', 'Sinhala', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308276', 'Ishara Madushani', 'Female', 'Sri Lanka', 'Sinhala', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308277', 'Hafiz Rahman', 'Male', 'Malaysia', 'Malay', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308278', 'Siti Hajar', 'Female', 'Malaysia', 'Malay', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308279', 'Fajar Nugroho', 'Male', 'Indonesia', 'Indonesian', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308280', 'Ayu Wulandari', 'Female', 'Indonesia', 'Indonesian', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308281', 'Somchai Prasert', 'Male', 'Thailand', 'Thai', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308282', 'Kamonwan Preecha', 'Female', 'Thailand', 'Thai', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308283', 'Pham Duc Anh', 'Male', 'Vietnam', 'Vietnamese', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308284', 'Hoang Lan Chi', 'Female', 'Vietnam', 'Vietnamese', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308285', 'Chung Min-seok', 'Male', 'South Korea', 'Korean', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308286', 'Kang Soo-jin', 'Female', 'South Korea', 'Korean', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308287', 'Youssef Farid', 'Male', 'Egypt', 'Arabic', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308288', 'Dina Samir', 'Female', 'Egypt', 'Arabic', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308289', 'Ibrahim Bello', 'Male', 'Nigeria', 'English', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308290', 'Aisha Balogun', 'Female', 'Nigeria', 'English', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308291', 'Peter Mwangi', 'Male', 'Kenya', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308292', 'Mercy Achieng', 'Female', 'Kenya', 'English', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308293', 'Alexei Morozov', 'Male', 'Russia', 'Russian', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308294', 'Natalia Orlova', 'Female', 'Russia', 'Russian', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308295', 'Burak Demir', 'Male', 'Turkey', 'Turkish', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308296', 'Selin Ozdemir', 'Female', 'Turkey', 'Turkish', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308297', 'Bekzod Usmonov', 'Male', 'Uzbekistan', 'Uzbek', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308298', 'Dilnoza Sobirova', 'Female', 'Uzbekistan', 'Uzbek', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308299', 'Shakil Ahmed', 'Male', 'Bangladesh', 'Bengali', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308300', 'Maliha Rahman', 'Female', 'Bangladesh', 'Bengali', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308301', 'Fahad Iqbal', 'Male', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308302', 'Amna Javed', 'Female', 'Pakistan', 'Urdu', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308303', 'Rohit Malhotra', 'Male', 'India', 'Hindi', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308304', 'Shreya Kapoor', 'Female', 'India', 'Hindi', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308305', 'Kiran Tamang', 'Male', 'Nepal', 'Nepali', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308306', 'Alisha Gurung', 'Female', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308307', 'Nuwan Jayasinghe', 'Male', 'Sri Lanka', 'Sinhala', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308308', 'Sachini Rodrigo', 'Female', 'Sri Lanka', 'Sinhala', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308309', 'Azlan Iskandar', 'Male', 'Malaysia', 'Malay', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308310', 'Farah Nadia', 'Female', 'Malaysia', 'Malay', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308311', 'Doni Kurniawan', 'Male', 'Indonesia', 'Indonesian', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308312', 'Rina Kartika', 'Female', 'Indonesia', 'Indonesian', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308313', 'Pongsakorn Chai', 'Male', 'Thailand', 'Thai', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308314', 'Nalin Suthida', 'Female', 'Thailand', 'Thai', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308315', 'Bui Thanh Long', 'Male', 'Vietnam', 'Vietnamese', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308316', 'Dang Ngoc Mai', 'Female', 'Vietnam', 'Vietnamese', 'AI', 'Bachelor''s', 1, 2026, 2029
) AS v
JOIN Countries c ON c.country_name = v.country
JOIN Languages l ON l.language_name = v.lang
JOIN Majors m ON m.major_code = v.major;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT COUNT(*) AS existing_ids
FROM Students
WHERE student_id BETWEEN '20245308317' AND '20245308366';

INSERT INTO Students (
    student_id,
    student_name,
    gender,
    country_id,
    major_id,
    degree_level,
    study_year,
    enrollment_year,
    expected_graduation_year,
    student_status,
    language_id
)
SELECT
    v.student_id,
    v.student_name,
    v.gender,
    c.country_id,
    m.major_id,
    v.degree_level,
    v.study_year,
    v.enrollment_year,
    v.expected_graduation_year,
    'Active',
    l.language_id
FROM (
    SELECT '20245308317' AS student_id, 'Arif Hossain' AS student_name, 'Male' AS gender, 'Bangladesh' AS country, 'Bengali' AS language, 'CST' AS major, 'Bachelor''s' AS degree_level, 1 AS study_year, 2026 AS enrollment_year, 2029 AS expected_graduation_year
    UNION ALL SELECT '20245308318', 'Usman Tariq', 'Male', 'Pakistan', 'Urdu', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308319', 'Ananya Kapoor', 'Female', 'India', 'Hindi', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308320', 'Sanjay Thapa', 'Male', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308321', 'Nimal Perera', 'Male', 'Sri Lanka', 'Sinhala', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308322', 'Nur Aisyah', 'Female', 'Malaysia', 'Malay', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308323', 'Dewi Anggraini', 'Female', 'Indonesia', 'Indonesian', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308324', 'Kittipong Srisai', 'Male', 'Thailand', 'Thai', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308325', 'Minh Quang Tran', 'Male', 'Vietnam', 'Vietnamese', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308326', 'Park Seo-yun', 'Female', 'South Korea', 'Korean', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308327', 'Omar Mahmoud', 'Male', 'Egypt', 'Arabic', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308328', 'Chinedu Okafor', 'Male', 'Nigeria', 'English', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308329', 'Wanjiku Njeri', 'Female', 'Kenya', 'English', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308330', 'Dmitri Volkov', 'Male', 'Russia', 'Russian', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308331', 'Elif Demir', 'Female', 'Turkey', 'Turkish', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308332', 'Azizbek Karimov', 'Male', 'Uzbekistan', 'Uzbek', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308333', 'Nusrat Jahan', 'Female', 'Bangladesh', 'Bengali', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308334', 'Bilal Ahmed', 'Male', 'Pakistan', 'Urdu', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308335', 'Rahul Mehta', 'Male', 'India', 'Hindi', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308336', 'Sushma Gurung', 'Female', 'Nepal', 'Nepali', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308337', 'Kasun Silva', 'Male', 'Sri Lanka', 'Sinhala', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308338', 'Farah Ismail', 'Female', 'Malaysia', 'Malay', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308339', 'Bima Saputra', 'Male', 'Indonesia', 'Indonesian', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308340', 'Pimchanok Rattan', 'Female', 'Thailand', 'Thai', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308341', 'Bao Anh Nguyen', 'Female', 'Vietnam', 'Vietnamese', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308342', 'Kim Ji-hoon', 'Male', 'South Korea', 'Korean', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308343', 'Youssef Adel', 'Male', 'Egypt', 'Arabic', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308344', 'Ngozi Eze', 'Female', 'Nigeria', 'English', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308345', 'Brian Kiptoo', 'Male', 'Kenya', 'English', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308346', 'Anastasia Petrova', 'Female', 'Russia', 'Russian', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308347', 'Mehmet Kaya', 'Male', 'Turkey', 'Turkish', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308348', 'Madina Tursunova', 'Female', 'Uzbekistan', 'Uzbek', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308349', 'Sabbir Rahman', 'Male', 'Bangladesh', 'Bengali', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308350', 'Areeba Khan', 'Female', 'Pakistan', 'Urdu', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308351', 'Vikram Singh', 'Male', 'India', 'Hindi', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308352', 'Prakash Rai', 'Male', 'Nepal', 'Nepali', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308353', 'Dilani Fernando', 'Female', 'Sri Lanka', 'Sinhala', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308354', 'Amirul Hakim', 'Male', 'Malaysia', 'Malay', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308355', 'Siti Maharani', 'Female', 'Indonesia', 'Indonesian', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308356', 'Thanawat Chai', 'Male', 'Thailand', 'Thai', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308357', 'Linh Pham', 'Female', 'Vietnam', 'Vietnamese', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308358', 'Choi Dong-hyun', 'Male', 'South Korea', 'Korean', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308359', 'Mariam Fathy', 'Female', 'Egypt', 'Arabic', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308360', 'Emeka Nwosu', 'Male', 'Nigeria', 'English', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308361', 'Amina Wambui', 'Female', 'Kenya', 'English', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308362', 'Ivan Smirnov', 'Male', 'Russia', 'Russian', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308363', 'Zeynep Arslan', 'Female', 'Turkey', 'Turkish', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308364', 'Sardor Iskandarov', 'Male', 'Uzbekistan', 'Uzbek', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308365', 'Maliha Chowdhury', 'Female', 'Bangladesh', 'Bengali', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308366', 'Hamza Raza', 'Male', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 3, 2024, 2027
) AS v
JOIN Countries c ON c.country_name = v.country
JOIN Languages l ON l.language_name = v.language
JOIN Majors m ON m.major_code = v.major;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT COUNT(*) AS existing_ids
FROM Students
WHERE student_id BETWEEN '20245308367' AND '20245308416';

INSERT INTO Students (
    student_id, student_name, gender, country_id, major_id,
    degree_level, study_year, enrollment_year,
    expected_graduation_year, student_status, language_id
)
SELECT
    v.student_id,
    v.student_name,
    v.gender,
    c.country_id,
    m.major_id,
    v.degree_level,
    v.study_year,
    v.enrollment_year,
    v.expected_graduation_year,
    'Active',
    l.language_id
FROM (
    SELECT '20245308367' AS student_id, 'Tanjim Ahmed' AS student_name, 'Male' AS gender, 'Bangladesh' AS country, 'Bengali' AS language, 'CST' AS major, 'Bachelor''s' AS degree_level, 1 AS study_year, 2026 AS enrollment_year, 2029 AS expected_graduation_year
    UNION ALL SELECT '20245308368', 'Hira Noor', 'Female', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308369', 'Karan Malhotra', 'Male', 'India', 'Hindi', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308370', 'Bikash Adhikari', 'Male', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308371', 'Tharushi Jayawardena', 'Female', 'Sri Lanka', 'Sinhala', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308372', 'Aiman Zulkifli', 'Male', 'Malaysia', 'Malay', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308373', 'Putri Lestari', 'Female', 'Indonesia', 'Indonesian', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308374', 'Nattapong Suksan', 'Male', 'Thailand', 'Thai', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308375', 'Hoang Duc Le', 'Male', 'Vietnam', 'Vietnamese', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308376', 'Lee Hae-won', 'Female', 'South Korea', 'Korean', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308377', 'Ahmed Samir', 'Male', 'Egypt', 'Arabic', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308378', 'Ifeoma Chukwu', 'Female', 'Nigeria', 'English', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308379', 'Daniel Mwangi', 'Male', 'Kenya', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308380', 'Nikolai Orlov', 'Male', 'Russia', 'Russian', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308381', 'Aylin Yilmaz', 'Female', 'Turkey', 'Turkish', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308382', 'Bekzod Rahimov', 'Male', 'Uzbekistan', 'Uzbek', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308383', 'Sadia Islam', 'Female', 'Bangladesh', 'Bengali', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308384', 'Saad Qureshi', 'Male', 'Pakistan', 'Urdu', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308385', 'Meera Nair', 'Female', 'India', 'Hindi', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308386', 'Rojina Karki', 'Female', 'Nepal', 'Nepali', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308387', 'Dinesh Kumara', 'Male', 'Sri Lanka', 'Sinhala', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308388', 'Nadia Hassan', 'Female', 'Malaysia', 'Malay', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308389', 'Agus Setiawan', 'Male', 'Indonesia', 'Indonesian', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308390', 'Siriporn Kanya', 'Female', 'Thailand', 'Thai', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308391', 'Ngoc Mai Bui', 'Female', 'Vietnam', 'Vietnamese', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308392', 'Jung Min-seok', 'Male', 'South Korea', 'Korean', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308393', 'Khaled Ibrahim', 'Male', 'Egypt', 'Arabic', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308394', 'Tunde Adeyemi', 'Male', 'Nigeria', 'English', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308395', 'Grace Atieno', 'Female', 'Kenya', 'English', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308396', 'Alexei Morozov', 'Male', 'Russia', 'Russian', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308397', 'Emre Aydin', 'Male', 'Turkey', 'Turkish', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308398', 'Gulnoza Saidova', 'Female', 'Uzbekistan', 'Uzbek', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308399', 'Rafiul Karim', 'Male', 'Bangladesh', 'Bengali', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308400', 'Maryam Siddiqui', 'Female', 'Pakistan', 'Urdu', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308401', 'Aditya Verma', 'Male', 'India', 'Hindi', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308402', 'Suman Shrestha', 'Male', 'Nepal', 'Nepali', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308403', 'Ishara Madushani', 'Female', 'Sri Lanka', 'Sinhala', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308404', 'Haziq Iskandar', 'Male', 'Malaysia', 'Malay', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308405', 'Rani Puspita', 'Female', 'Indonesia', 'Indonesian', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308406', 'Chayut Boonmee', 'Male', 'Thailand', 'Thai', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308407', 'Thanh Ha Do', 'Female', 'Vietnam', 'Vietnamese', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308408', 'Kang Yu-jin', 'Female', 'South Korea', 'Korean', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308409', 'Mostafa Nabil', 'Male', 'Egypt', 'Arabic', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308410', 'Chiamaka Obi', 'Female', 'Nigeria', 'English', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308411', 'Peter Otieno', 'Male', 'Kenya', 'English', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308412', 'Sergei Lebedev', 'Male', 'Russia', 'Russian', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308413', 'Selin Ozdemir', 'Female', 'Turkey', 'Turkish', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308414', 'Jasur Abdullayev', 'Male', 'Uzbekistan', 'Uzbek', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308415', 'Farzana Akter', 'Female', 'Bangladesh', 'Bengali', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308416', 'Zain Abbas', 'Male', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 3, 2024, 2027
) AS v
JOIN Countries c ON c.country_name = v.country
JOIN Languages l ON l.language_name = v.language
JOIN Majors m ON m.major_code = v.major;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT COUNT(*) AS existing_ids
FROM Students
WHERE student_id BETWEEN '20245308417' AND '20245308516';

INSERT INTO Students (
    student_id, student_name, gender, country_id, major_id,
    degree_level, study_year, enrollment_year,
    expected_graduation_year, student_status, language_id
)
SELECT
    v.student_id, v.student_name, v.gender,
    c.country_id, m.major_id, v.degree_level,
    v.study_year, v.enrollment_year,
    v.expected_graduation_year, 'Active', l.language_id
FROM (
    SELECT '20245308417' AS student_id, 'Mahmudul Hasan' AS student_name, 'Male' AS gender, 'Bangladesh' AS country, 'Bengali' AS language, 'CST' AS major, 'Bachelor''s' AS degree_level, 1 AS study_year, 2026 AS enrollment_year, 2029 AS expected_graduation_year
    UNION ALL SELECT '20245308418', 'Ayesha Siddiqui', 'Female', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308419', 'Rohan Desai', 'Male', 'India', 'Hindi', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308420', 'Sujan Poudel', 'Male', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308421', 'Amaya Peris', 'Female', 'Sri Lanka', 'Sinhala', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308422', 'Irfan Hakimi', 'Male', 'Malaysia', 'Malay', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308423', 'Dinda Maharani', 'Female', 'Indonesia', 'Indonesian', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308424', 'Phanupong Kiet', 'Male', 'Thailand', 'Thai', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308425', 'Duy Hoang Vu', 'Male', 'Vietnam', 'Vietnamese', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308426', 'Yoon Ha-rin', 'Female', 'South Korea', 'Korean', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308427', 'Tarek Hassan', 'Male', 'Egypt', 'Arabic', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308428', 'Samuel Adewale', 'Male', 'Nigeria', 'English', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308429', 'Mercy Wanjiru', 'Female', 'Kenya', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308430', 'Mikhail Sokolov', 'Male', 'Russia', 'Russian', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308431', 'Derya Celik', 'Female', 'Turkey', 'Turkish', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308432', 'Rustam Yusupov', 'Male', 'Uzbekistan', 'Uzbek', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308433', 'Imran Kabir', 'Male', 'Bangladesh', 'Bengali', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308434', 'Sana Malik', 'Female', 'Pakistan', 'Urdu', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308435', 'Kavya Joshi', 'Female', 'India', 'Hindi', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308436', 'Nabin Bista', 'Male', 'Nepal', 'Nepali', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308437', 'Ruwan Jayasuriya', 'Male', 'Sri Lanka', 'Sinhala', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308438', 'Alya Rahman', 'Female', 'Malaysia', 'Malay', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308439', 'Fajar Nugroho', 'Male', 'Indonesia', 'Indonesian', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308440', 'Kamonwan Suriya', 'Female', 'Thailand', 'Thai', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308441', 'My Linh Ho', 'Female', 'Vietnam', 'Vietnamese', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308442', 'Kim Tae-hyun', 'Male', 'South Korea', 'Korean', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308443', 'Amr Saeed', 'Male', 'Egypt', 'Arabic', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308444', 'Adaeze Nnamdi', 'Female', 'Nigeria', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308445', 'Kevin Mutua', 'Male', 'Kenya', 'English', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308446', 'Daria Ivanova', 'Female', 'Russia', 'Russian', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308447', 'Burak Sen', 'Male', 'Turkey', 'Turkish', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308448', 'Shahnoza Ergasheva', 'Female', 'Uzbekistan', 'Uzbek', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308449', 'Tanvir Mahmud', 'Male', 'Bangladesh', 'Bengali', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308450', 'Hassan Rauf', 'Male', 'Pakistan', 'Urdu', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308451', 'Ishita Rao', 'Female', 'India', 'Hindi', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308452', 'Prabin Tamang', 'Male', 'Nepal', 'Nepali', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308453', 'Sachini Silva', 'Female', 'Sri Lanka', 'Sinhala', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308454', 'Danish Faizal', 'Male', 'Malaysia', 'Malay', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308455', 'Rizka Amelia', 'Female', 'Indonesia', 'Indonesian', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308456', 'Wichai Prasert', 'Male', 'Thailand', 'Thai', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308457', 'Quynh Trang Ly', 'Female', 'Vietnam', 'Vietnamese', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308458', 'Park Ji-won', 'Female', 'South Korea', 'Korean', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308459', 'Yasin Farouk', 'Male', 'Egypt', 'Arabic', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308460', 'Oluwaseun Bello', 'Male', 'Nigeria', 'English', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308461', 'Faith Chebet', 'Female', 'Kenya', 'English', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308462', 'Andrei Kuznetsov', 'Male', 'Russia', 'Russian', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308463', 'Esra Koc', 'Female', 'Turkey', 'Turkish', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308464', 'Timur Rakhimov', 'Male', 'Uzbekistan', 'Uzbek', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308465', 'Shakil Ahmed', 'Male', 'Bangladesh', 'Bengali', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308466', 'Aqsa Javed', 'Female', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308467', 'Nikhil Patil', 'Male', 'India', 'Hindi', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308468', 'Anisha Ghimire', 'Female', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308469', 'Chamara Dissanayake', 'Male', 'Sri Lanka', 'Sinhala', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308470', 'Nurul Izzah', 'Female', 'Malaysia', 'Malay', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308471', 'Rangga Prakoso', 'Male', 'Indonesia', 'Indonesian', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308472', 'Ploydao Charoen', 'Female', 'Thailand', 'Thai', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308473', 'Minh Khoa Phan', 'Male', 'Vietnam', 'Vietnamese', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308474', 'Seo Ji-eun', 'Female', 'South Korea', 'Korean', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308475', 'Nour El Din', 'Male', 'Egypt', 'Arabic', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308476', 'Kelechi Okoro', 'Male', 'Nigeria', 'English', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308477', 'Janet Akinyi', 'Female', 'Kenya', 'English', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308478', 'Pavel Fedorov', 'Male', 'Russia', 'Russian', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308479', 'Merve Sahin', 'Female', 'Turkey', 'Turkish', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308480', 'Akmal Nurmatov', 'Male', 'Uzbekistan', 'Uzbek', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308481', 'Rashedul Islam', 'Male', 'Bangladesh', 'Bengali', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308482', 'Zoya Shah', 'Female', 'Pakistan', 'Urdu', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308483', 'Arjun Kulkarni', 'Male', 'India', 'Hindi', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308484', 'Sagar Lama', 'Male', 'Nepal', 'Nepali', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308485', 'Nethmi Gunasekara', 'Female', 'Sri Lanka', 'Sinhala', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308486', 'Hafiz Rahman', 'Male', 'Malaysia', 'Malay', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308487', 'Citra Wulandari', 'Female', 'Indonesia', 'Indonesian', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308488', 'Anurak Sombat', 'Male', 'Thailand', 'Thai', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308489', 'Bao Ngoc Truong', 'Female', 'Vietnam', 'Vietnamese', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308490', 'Lee Seung-ho', 'Male', 'South Korea', 'Korean', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308491', 'Hany Mostafa', 'Male', 'Egypt', 'Arabic', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308492', 'Bisi Afolabi', 'Female', 'Nigeria', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308493', 'Joseph Kipchoge', 'Male', 'Kenya', 'English', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308494', 'Svetlana Belova', 'Female', 'Russia', 'Russian', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308495', 'Okan Yildiz', 'Male', 'Turkey', 'Turkish', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308496', 'Dilshod Mamatov', 'Male', 'Uzbekistan', 'Uzbek', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308497', 'Nabila Sultana', 'Female', 'Bangladesh', 'Bengali', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308498', 'Fahad Iqbal', 'Male', 'Pakistan', 'Urdu', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308499', 'Pooja Mishra', 'Female', 'India', 'Hindi', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308500', 'Ramesh Khatri', 'Male', 'Nepal', 'Nepali', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308501', 'Malsha Rodrigo', 'Female', 'Sri Lanka', 'Sinhala', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308502', 'Syafiq Azman', 'Male', 'Malaysia', 'Malay', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308503', 'Dewangga Putra', 'Male', 'Indonesia', 'Indonesian', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308504', 'Kanya Chantarat', 'Female', 'Thailand', 'Thai', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308505', 'Thao Nguyen', 'Female', 'Vietnam', 'Vietnamese', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308506', 'Oh Min-ji', 'Female', 'South Korea', 'Korean', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308507', 'Karim Salah', 'Male', 'Egypt', 'Arabic', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308508', 'Femi Oladipo', 'Male', 'Nigeria', 'English', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308509', 'Lydia Naliaka', 'Female', 'Kenya', 'English', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308510', 'Roman Pavlov', 'Male', 'Russia', 'Russian', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308511', 'Berkay Acar', 'Male', 'Turkey', 'Turkish', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308512', 'Nargiza Aliyeva', 'Female', 'Uzbekistan', 'Uzbek', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308513', 'Mehedi Hasan' , 'Male', 'Bangladesh', 'Bengali', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308514', 'Saira Bukhari', 'Female', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308515', 'Harsh Vardhan', 'Male', 'India', 'Hindi', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308516', 'Kusum Rai', 'Female', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 2, 2025, 2028
) AS v
JOIN Countries c ON c.country_name = v.country
JOIN Languages l ON l.language_name = v.language
JOIN Majors m ON m.major_code = v.major;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT COUNT(*) AS existing_ids
FROM Students
WHERE student_id BETWEEN '20245308517' AND '20245308616';

INSERT INTO Students (
    student_id, student_name, gender, country_id, major_id,
    degree_level, study_year, enrollment_year,
    expected_graduation_year, student_status, language_id
)
SELECT
    v.student_id, v.student_name, v.gender,
    c.country_id, m.major_id, v.degree_level,
    v.study_year, v.enrollment_year,
    v.expected_graduation_year, 'Active', l.language_id
FROM (
    SELECT '20245308517' AS student_id, 'Sakib Mahmud' AS student_name, 'Male' AS gender, 'Bangladesh' AS country, 'Bengali' AS language, 'CST' AS major, 'Bachelor''s' AS degree_level, 1 AS study_year, 2026 AS enrollment_year, 2029 AS expected_graduation_year
    UNION ALL SELECT '20245308518', 'Amina Farooq', 'Female', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308519', 'Devansh Gupta', 'Male', 'India', 'Hindi', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308520', 'Niraj Basnet', 'Male', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308521', 'Hasini Perera', 'Female', 'Sri Lanka', 'Sinhala', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308522', 'Azlan Ibrahim', 'Male', 'Malaysia', 'Malay', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308523', 'Melati Kusuma', 'Female', 'Indonesia', 'Indonesian', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308524', 'Preecha Wong', 'Male', 'Thailand', 'Thai', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308525', 'Duc Minh Hoang', 'Male', 'Vietnam', 'Vietnamese', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308526', 'Han So-hee', 'Female', 'South Korea', 'Korean', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308527', 'Mahmoud Zaki', 'Male', 'Egypt', 'Arabic', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308528', 'Ibrahim Musa', 'Male', 'Nigeria', 'English', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308529', 'Winnie Achieng', 'Female', 'Kenya', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308530', 'Kirill Antonov', 'Male', 'Russia', 'Russian', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308531', 'Buse Yildirim', 'Female', 'Turkey', 'Turkish', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308532', 'Farrukh Sobirov', 'Male', 'Uzbekistan', 'Uzbek', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308533', 'Nayeem Hossain', 'Male', 'Bangladesh', 'Bengali', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308534', 'Maham Riaz', 'Female', 'Pakistan', 'Urdu', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308535', 'Ishaan Chatterjee', 'Male', 'India', 'Hindi', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308536', 'Srijana Thapa', 'Female', 'Nepal', 'Nepali', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308537', 'Thilini Abeysekara', 'Female', 'Sri Lanka', 'Sinhala', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308538', 'Faizal Nordin', 'Male', 'Malaysia', 'Malay', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308539', 'Dimas Pratama', 'Male', 'Indonesia', 'Indonesian', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308540', 'Nicha Saeng', 'Female', 'Thailand', 'Thai', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308541', 'Khanh Linh Vu', 'Female', 'Vietnam', 'Vietnamese', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308542', 'Shin Woo-jin', 'Male', 'South Korea', 'Korean', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308543', 'Youssef Kamal', 'Male', 'Egypt', 'Arabic', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308544', 'Chukwuemeka Nnamdi', 'Male', 'Nigeria', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308545', 'Esther Wanjala', 'Female', 'Kenya', 'English', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308546', 'Viktor Mikhailov', 'Male', 'Russia', 'Russian', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308547', 'Cemre Ates', 'Female', 'Turkey', 'Turkish', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308548', 'Oybek Tashpulatov', 'Male', 'Uzbekistan', 'Uzbek', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308549', 'Raihan Uddin', 'Male', 'Bangladesh', 'Bengali', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308550', 'Zainab Aslam', 'Female', 'Pakistan', 'Urdu', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308551', 'Siddharth Iyer', 'Male', 'India', 'Hindi', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308552', 'Aarav Shrestha', 'Male', 'Nepal', 'Nepali', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308553', 'Dinithi Senanayake', 'Female', 'Sri Lanka', 'Sinhala', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308554', 'Amir Danish', 'Male', 'Malaysia', 'Malay', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308555', 'Nabila Putri', 'Female', 'Indonesia', 'Indonesian', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308556', 'Krit Chaiyaporn', 'Male', 'Thailand', 'Thai', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308557', 'Bao Tram Nguyen', 'Female', 'Vietnam', 'Vietnamese', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308558', 'Jang Hyun-woo', 'Male', 'South Korea', 'Korean', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308559', 'Omar Fawzy', 'Male', 'Egypt', 'Arabic', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308560', 'Aisha Balogun', 'Female', 'Nigeria', 'English', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308561', 'Dennis Kiprono', 'Male', 'Kenya', 'English', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308562', 'Artem Sidorov', 'Male', 'Russia', 'Russian', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308563', 'Melis Gunes', 'Female', 'Turkey', 'Turkish', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308564', 'Sherzod Akbarov', 'Male', 'Uzbekistan', 'Uzbek', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308565', 'Fahim Rahman', 'Male', 'Bangladesh', 'Bengali', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308566', 'Laiba Jamil', 'Female', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308567', 'Aarohi Kulkarni', 'Female', 'India', 'Hindi', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308568', 'Bikram Gurung', 'Male', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308569', 'Sajith Fernando', 'Male', 'Sri Lanka', 'Sinhala', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308570', 'Nur Afiqah', 'Female', 'Malaysia', 'Malay', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308571', 'Yoga Pratama', 'Male', 'Indonesia', 'Indonesian', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308572', 'Chutima Kraisorn', 'Female', 'Thailand', 'Thai', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308573', 'Tuan Anh Do', 'Male', 'Vietnam', 'Vietnamese', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308574', 'Kwon Da-eun', 'Female', 'South Korea', 'Korean', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308575', 'Hossam Adel', 'Male', 'Egypt', 'Arabic', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308576', 'Ogechi Nwankwo', 'Female', 'Nigeria', 'English', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308577', 'Collins Barasa', 'Male', 'Kenya', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308578', 'Yegor Smirnov', 'Male', 'Russia', 'Russian', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308579', 'Aslihan Kurt', 'Female', 'Turkey', 'Turkish', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308580', 'Ulugbek Mirzaev', 'Male', 'Uzbekistan', 'Uzbek', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308581', 'Shuvo Das', 'Male', 'Bangladesh', 'Bengali', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308582', 'Hiba Nadeem', 'Female', 'Pakistan', 'Urdu', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308583', 'Manav Bhatia', 'Male', 'India', 'Hindi', 'CST', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308584', 'Nisha Koirala', 'Female', 'Nepal', 'Nepali', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308585', 'Kavindu Lakshan', 'Male', 'Sri Lanka', 'Sinhala', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308586', 'Syed Harith', 'Male', 'Malaysia', 'Malay', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308587', 'Ayu Safitri', 'Female', 'Indonesia', 'Indonesian', 'AI', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308588', 'Pattara Niran', 'Male', 'Thailand', 'Thai', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308589', 'Phuong Thao Le', 'Female', 'Vietnam', 'Vietnamese', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308590', 'Bae Ji-ho', 'Male', 'South Korea', 'Korean', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308591', 'Rami Nasser', 'Male', 'Egypt', 'Arabic', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308592', 'Tomiwa Ajayi', 'Male', 'Nigeria', 'English', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308593', 'Sheila Nyambura', 'Female', 'Kenya', 'English', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308594', 'Maxim Petrov', 'Male', 'Russia', 'Russian', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308595', 'Ece Yavuz', 'Female', 'Turkey', 'Turkish', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308596', 'Javlonbek Saidov', 'Male', 'Uzbekistan', 'Uzbek', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308597', 'Asif Chowdhury', 'Male', 'Bangladesh', 'Bengali', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308598', 'Rida Abbas', 'Female', 'Pakistan', 'Urdu', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308599', 'Nitin Sharma', 'Male', 'India', 'Hindi', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308600', 'Sushil Acharya', 'Male', 'Nepal', 'Nepali', 'EIE', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308601', 'Piumi Rathnayake', 'Female', 'Sri Lanka', 'Sinhala', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308602', 'Hakim Roslan', 'Male', 'Malaysia', 'Malay', 'AI', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308603', 'Intan Permata', 'Female', 'Indonesia', 'Indonesian', 'EIE', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308604', 'Thanakorn Preecha', 'Male', 'Thailand', 'Thai', 'CST', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308605', 'Mai Phuong Tran', 'Female', 'Vietnam', 'Vietnamese', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308606', 'Lim Seung-min', 'Male', 'South Korea', 'Korean', 'EIE', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308607', 'Bilal Mahmoud', 'Male', 'Egypt', 'Arabic', 'CST', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308608', 'Nneka Ekwueme', 'Female', 'Nigeria', 'English', 'AI', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308609', 'Patrick Kiplangat', 'Male', 'Kenya', 'English', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308610', 'Ilya Romanov', 'Male', 'Russia', 'Russian', 'CST', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308611', 'Deniz Aksoy', 'Male', 'Turkey', 'Turkish', 'AI', 'Master''s', 1, 2026, 2028
    UNION ALL SELECT '20245308612', 'Malika Khudoyberdieva', 'Female', 'Uzbekistan', 'Uzbek', 'EIE', 'Bachelor''s', 2, 2025, 2028
    UNION ALL SELECT '20245308613', 'Rifat Hossain', 'Male', 'Bangladesh', 'Bengali', 'CST', 'Bachelor''s', 1, 2026, 2029
    UNION ALL SELECT '20245308614', 'Areej Younis', 'Female', 'Pakistan', 'Urdu', 'AI', 'Bachelor''s', 3, 2024, 2027
    UNION ALL SELECT '20245308615', 'Parth Kulkarni', 'Male', 'India', 'Hindi', 'EIE', 'Master''s', 2, 2025, 2027
    UNION ALL SELECT '20245308616', 'Ritika Thapa', 'Female', 'Nepal', 'Nepali', 'CST', 'Bachelor''s', 1, 2026, 2029
) AS v
JOIN Countries c ON c.country_name = v.country
JOIN Languages l ON l.language_name = v.language
JOIN Majors m ON m.major_code = v.major;

SELECT COUNT(*) AS total_students
FROM Students;

SELECT COUNT(*) AS existing_ids
FROM Students
WHERE student_id BETWEEN '20245308617' AND '20245308716';

INSERT INTO Students
(student_id, student_name, gender, country_id, major_id, degree_level, study_year, enrollment_year, expected_graduation_year, student_status, language_id)
VALUES
('20245308617', 'Abdullah Karim', 'Male', 1, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 1),
('20245308618', 'Nusrat Jahan', 'Female', 1, 2, 'Master''s', 1, 2026, 2028, 'Active', 1),
('20245308619', 'Bilal Ahmed', 'Male', 2, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 3),
('20245308620', 'Areeba Khan', 'Female', 2, 1, 'Master''s', 2, 2025, 2027, 'Active', 3),
('20245308621', 'Rohan Mehta', 'Male', 3, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 4),
('20245308622', 'Ananya Iyer', 'Female', 3, 3, 'Master''s', 1, 2026, 2028, 'Active', 4),
('20245308623', 'Suman Thapa', 'Male', 4, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 5),
('20245308624', 'Prakriti Gurung', 'Female', 4, 2, 'Master''s', 2, 2025, 2027, 'Active', 5),
('20245308625', 'Kasun Perera', 'Male', 5, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 6),
('20245308626', 'Thilini Silva', 'Female', 5, 1, 'Master''s', 1, 2026, 2028, 'Active', 6),
('20245308627', 'Amir Hakim', 'Male', 6, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 7),
('20245308628', 'Nur Aisyah', 'Female', 6, 3, 'Master''s', 2, 2025, 2027, 'Active', 7),
('20245308629', 'Dimas Saputra', 'Male', 7, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 8),
('20245308630', 'Putri Lestari', 'Female', 7, 2, 'Master''s', 1, 2026, 2028, 'Active', 8),
('20245308631', 'Nattapong Srisai', 'Male', 8, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 9),
('20245308632', 'Kanya Chaiyaporn', 'Female', 8, 1, 'Master''s', 2, 2025, 2027, 'Active', 9),
('20245308633', 'Minh Quang Nguyen', 'Male', 9, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 10),
('20245308634', 'Linh Pham', 'Female', 9, 3, 'Master''s', 1, 2026, 2028, 'Active', 10),
('20245308635', 'Park Ji-hoon', 'Male', 10, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 11),
('20245308636', 'Choi Seo-yun', 'Female', 10, 2, 'Master''s', 2, 2025, 2027, 'Active', 11),
('20245308637', 'Omar Mahmoud', 'Male', 11, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 12),
('20245308638', 'Mariam Adel', 'Female', 11, 1, 'Master''s', 1, 2026, 2028, 'Active', 12),
('20245308639', 'Chinedu Okafor', 'Male', 12, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 2),
('20245308640', 'Amina Yusuf', 'Female', 12, 3, 'Master''s', 2, 2025, 2027, 'Active', 2),
('20245308641', 'Brian Mwangi', 'Male', 13, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 2),
('20245308642', 'Wanjiku Njeri', 'Female', 13, 2, 'Master''s', 1, 2026, 2028, 'Active', 2),
('20245308643', 'Ivan Petrov', 'Male', 14, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 13),
('20245308644', 'Anastasia Volkova', 'Female', 14, 1, 'Master''s', 2, 2025, 2027, 'Active', 13),
('20245308645', 'Emre Yilmaz', 'Male', 15, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 14),
('20245308646', 'Elif Demir', 'Female', 15, 3, 'Master''s', 1, 2026, 2028, 'Active', 14),
('20245308647', 'Azizbek Karimov', 'Male', 16, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 15),
('20245308648', 'Madina Tursunova', 'Female', 16, 2, 'Master''s', 2, 2025, 2027, 'Active', 15),
('20245308649', 'Tanvir Hossain', 'Male', 1, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 1),
('20245308650', 'Farzana Akter', 'Female', 1, 1, 'Master''s', 1, 2026, 2028, 'Active', 1),
('20245308651', 'Saad Raza', 'Male', 2, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 3),
('20245308652', 'Hiba Malik', 'Female', 2, 3, 'Master''s', 2, 2025, 2027, 'Active', 3),
('20245308653', 'Arjun Nair', 'Male', 3, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 4),
('20245308654', 'Kavya Rao', 'Female', 3, 2, 'Master''s', 1, 2026, 2028, 'Active', 4),
('20245308655', 'Bikash Adhikari', 'Male', 4, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 5),
('20245308656', 'Srijana Karki', 'Female', 4, 1, 'Master''s', 2, 2025, 2027, 'Active', 5),
('20245308657', 'Nimal Fernando', 'Male', 5, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 6),
('20245308658', 'Ishara Jayasinghe', 'Female', 5, 3, 'Master''s', 1, 2026, 2028, 'Active', 6),
('20245308659', 'Farid Iskandar', 'Male', 6, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 7),
('20245308660', 'Siti Rahma', 'Female', 6, 2, 'Master''s', 2, 2025, 2027, 'Active', 7),
('20245308661', 'Rafi Maulana', 'Male', 7, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 8),
('20245308662', 'Dewi Anggraini', 'Female', 7, 1, 'Master''s', 1, 2026, 2028, 'Active', 8),
('20245308663', 'Thanawat Kittipong', 'Male', 8, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 9),
('20245308664', 'Pimchanok Rattanakul', 'Female', 8, 3, 'Master''s', 2, 2025, 2027, 'Active', 9),
('20245308665', 'Bao Minh Tran', 'Male', 9, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 10),
('20245308666', 'Thao Le', 'Female', 9, 2, 'Master''s', 1, 2026, 2028, 'Active', 10),
('20245308667', 'Kim Do-yun', 'Male', 10, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 11),
('20245308668', 'Lee Ha-eun', 'Female', 10, 1, 'Master''s', 2, 2025, 2027, 'Active', 11),
('20245308669', 'Youssef Nabil', 'Male', 11, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 12),
('20245308670', 'Salma Fathy', 'Female', 11, 3, 'Master''s', 1, 2026, 2028, 'Active', 12),
('20245308671', 'Emeka Nwosu', 'Male', 12, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 2),
('20245308672', 'Zainab Bello', 'Female', 12, 2, 'Master''s', 2, 2025, 2027, 'Active', 2),
('20245308673', 'Peter Kiptoo', 'Male', 13, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 2),
('20245308674', 'Achieng Atieno', 'Female', 13, 1, 'Master''s', 1, 2026, 2028, 'Active', 2),
('20245308675', 'Dmitri Sokolov', 'Male', 14, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 13),
('20245308676', 'Irina Morozova', 'Female', 14, 3, 'Master''s', 2, 2025, 2027, 'Active', 13),
('20245308677', 'Mert Aydin', 'Male', 15, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 14),
('20245308678', 'Zeynep Kaya', 'Female', 15, 2, 'Master''s', 1, 2026, 2028, 'Active', 14),
('20245308679', 'Bekzod Islomov', 'Male', 16, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 15),
('20245308680', 'Sevara Usmanova', 'Female', 16, 1, 'Master''s', 2, 2025, 2027, 'Active', 15),
('20245308681', 'Mahmudul Islam', 'Male', 1, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 1),
('20245308682', 'Jannatul Ferdous', 'Female', 1, 3, 'Master''s', 1, 2026, 2028, 'Active', 1),
('20245308683', 'Usman Tariq', 'Male', 2, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 3),
('20245308684', 'Maham Noor', 'Female', 2, 2, 'Master''s', 2, 2025, 2027, 'Active', 3),
('20245308685', 'Kunal Desai', 'Male', 3, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 4),
('20245308686', 'Meera Joshi', 'Female', 3, 1, 'Master''s', 1, 2026, 2028, 'Active', 4),
('20245308687', 'Nabin Shrestha', 'Male', 4, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 5),
('20245308688', 'Anusha Basnet', 'Female', 4, 3, 'Master''s', 2, 2025, 2027, 'Active', 5),
('20245308689', 'Dilan Wickramasinghe', 'Male', 5, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 6),
('20245308690', 'Sachini Gunawardena', 'Female', 5, 2, 'Master''s', 1, 2026, 2028, 'Active', 6),
('20245308691', 'Haziq Rahman', 'Male', 6, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 7),
('20245308692', 'Alya Putri', 'Female', 6, 1, 'Master''s', 2, 2025, 2027, 'Active', 7),
('20245308693', 'Fajar Nugroho', 'Male', 7, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 8),
('20245308694', 'Nabila Sari', 'Female', 7, 3, 'Master''s', 1, 2026, 2028, 'Active', 8),
('20245308695', 'Phichai Wong', 'Male', 8, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 9),
('20245308696', 'Siriporn Saeng', 'Female', 8, 2, 'Master''s', 2, 2025, 2027, 'Active', 9),
('20245308697', 'Duc Anh Hoang', 'Male', 9, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 10),
('20245308698', 'Mai Anh Bui', 'Female', 9, 1, 'Master''s', 1, 2026, 2028, 'Active', 10),
('20245308699', 'Jung Hyeon', 'Male', 10, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 11),
('20245308700', 'Yoon Da-eun', 'Female', 10, 3, 'Master''s', 2, 2025, 2027, 'Active', 11),
('20245308701', 'Khaled Samir', 'Male', 11, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 12),
('20245308702', 'Hana Mostafa', 'Female', 11, 2, 'Master''s', 1, 2026, 2028, 'Active', 12),
('20245308703', 'Ikenna Eze', 'Male', 12, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 2),
('20245308704', 'Ngozi Umeh', 'Female', 12, 1, 'Master''s', 2, 2025, 2027, 'Active', 2),
('20245308705', 'Daniel Kiplangat', 'Male', 13, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 2),
('20245308706', 'Wambui Kamau', 'Female', 13, 3, 'Master''s', 1, 2026, 2028, 'Active', 2),
('20245308707', 'Alexei Ivanov', 'Male', 14, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 13),
('20245308708', 'Natalia Orlova', 'Female', 14, 2, 'Master''s', 2, 2025, 2027, 'Active', 13),
('20245308709', 'Kerem Sahin', 'Male', 15, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 14),
('20245308710', 'Esra Celik', 'Female', 15, 1, 'Master''s', 1, 2026, 2028, 'Active', 14),
('20245308711', 'Jasur Rakhimov', 'Male', 16, 2, 'Bachelor''s', 2, 2025, 2028, 'Active', 15),
('20245308712', 'Dilnoza Akbarova', 'Female', 16, 3, 'Master''s', 2, 2025, 2027, 'Active', 15),
('20245308713', 'Rashedul Hasan', 'Male', 1, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 1),
('20245308714', 'Sadia Islam', 'Female', 1, 2, 'Master''s', 1, 2026, 2028, 'Active', 1),
('20245308715', 'Hamza Shah', 'Male', 2, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 3),
('20245308716', 'Aditi Kulkarni', 'Female', 3, 1, 'Master''s', 2, 2025, 2027, 'Active', 4);

SELECT COUNT(*) AS total_students
FROM Students;

SELECT COUNT(*) AS existing_ids
FROM Students
WHERE student_id BETWEEN '20245308717' AND '20245308810';

INSERT INTO Students
(student_id, student_name, gender, country_id, major_id, degree_level, study_year, enrollment_year, expected_graduation_year, student_status, language_id)
VALUES
('20245308717', 'Imran Chowdhury', 'Male', 1, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 1),
('20245308718', 'Tanjila Rahman', 'Female', 1, 2, 'Master''s', 1, 2026, 2028, 'Active', 1),
('20245308719', 'Fahad Iqbal', 'Male', 2, 3, 'Bachelor''s', 2, 2025, 2028, 'Active', 3),
('20245308720', 'Mishal Fatima', 'Female', 2, 1, 'Master''s', 2, 2025, 2027, 'Active', 3),
('20245308721', 'Dev Patel', 'Male', 3, 2, 'Bachelor''s', 3, 2024, 2027, 'Active', 4),
('20245308722', 'Ishita Banerjee', 'Female', 3, 3, 'Master''s', 1, 2026, 2028, 'Active', 4),
('20245308723', 'Prabin Rai', 'Male', 4, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 5),
('20245308724', 'Roshani Lama', 'Female', 4, 2, 'Master''s', 2, 2025, 2027, 'Active', 5),
('20245308725', 'Dinesh Kumara', 'Male', 5, 3, 'Bachelor''s', 2, 2025, 2028, 'Active', 6),
('20245308726', 'Amaya Senanayake', 'Female', 5, 1, 'Master''s', 1, 2026, 2028, 'Active', 6),
('20245308727', 'Hakim Zulkifli', 'Male', 6, 2, 'Bachelor''s', 3, 2024, 2027, 'Active', 7),
('20245308728', 'Nurul Izzah', 'Female', 6, 3, 'Master''s', 2, 2025, 2027, 'Active', 7),
('20245308729', 'Aditya Wijaya', 'Male', 7, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 8),
('20245308730', 'Kartika Dewi', 'Female', 7, 2, 'Master''s', 1, 2026, 2028, 'Active', 8),
('20245308731', 'Kritsada Boonmee', 'Male', 8, 3, 'Bachelor''s', 2, 2025, 2028, 'Active', 9),
('20245308732', 'Ploydao Niran', 'Female', 8, 1, 'Master''s', 2, 2025, 2027, 'Active', 9),
('20245308733', 'Hoang Duc Long', 'Male', 9, 2, 'Bachelor''s', 3, 2024, 2027, 'Active', 10),
('20245308734', 'Ngoc Bich', 'Female', 9, 3, 'Master''s', 1, 2026, 2028, 'Active', 10),
('20245308735', 'Kang Seung-min', 'Male', 10, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 11),
('20245308736', 'Han Yu-jin', 'Female', 10, 2, 'Master''s', 2, 2025, 2027, 'Active', 11),
('20245308737', 'Mostafa Ibrahim', 'Male', 11, 3, 'Bachelor''s', 2, 2025, 2028, 'Active', 12),
('20245308738', 'Dina Ashraf', 'Female', 11, 1, 'Master''s', 1, 2026, 2028, 'Active', 12),
('20245308739', 'Obinna Chukwu', 'Male', 12, 2, 'Bachelor''s', 3, 2024, 2027, 'Active', 2),
('20245308740', 'Amara Eze', 'Female', 12, 3, 'Master''s', 2, 2025, 2027, 'Active', 2),
('20245308741', 'Samuel Kiprotich', 'Male', 13, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 2),
('20245308742', 'Grace Wanjiru', 'Female', 13, 2, 'Master''s', 1, 2026, 2028, 'Active', 2),
('20245308743', 'Nikolai Smirnov', 'Male', 14, 3, 'Bachelor''s', 2, 2025, 2028, 'Active', 13),
('20245308744', 'Ekaterina Belova', 'Female', 14, 1, 'Master''s', 2, 2025, 2027, 'Active', 13),
('20245308745', 'Burak Arslan', 'Male', 15, 2, 'Bachelor''s', 3, 2024, 2027, 'Active', 14),
('20245308746', 'Aylin Ozdemir', 'Female', 15, 3, 'Master''s', 1, 2026, 2028, 'Active', 14),
('20245308747', 'Sardor Mamatov', 'Male', 16, 1, 'Bachelor''s', 1, 2026, 2029, 'Active', 15),
('20245308748', 'Gulnoza Ergasheva', 'Female', 16, 2, 'Master''s', 2, 2025, 2027, 'Active', 15),
('20245308749', 'Sakib Mahmud', 'Male', 1, 3, 'Bachelor''s', 2, 2025, 2028, 'Active', 1),
('20245308750', 'Maliha Tasnim', 'Female', 1, 1, 'Master''s', 1, 2026, 2028, 'Active', 1),
('20245308751', 'Zubair Hussain', 'Male', 2, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 3),
('20245308752', 'Anum Siddiqui', 'Female', 2, 3, 'Master''s', 2, 2025, 2027, 'Active', 3),
('20245308753', 'Siddharth Verma', 'Male', 3, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 4),
('20245308754', 'Riya Mukherjee', 'Female', 3, 2, 'Master''s', 1, 2026, 2028, 'Active', 4),
('20245308755', 'Sujan Poudel', 'Male', 4, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 5),
('20245308756', 'Alisha Tamang', 'Female', 4, 1, 'Master''s', 2, 2025, 2027, 'Active', 5),
('20245308757', 'Chamika Rathnayake', 'Male', 5, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 6),
('20245308758', 'Dinithi Abeysekara', 'Female', 5, 3, 'Master''s', 1, 2026, 2028, 'Active', 6),
('20245308759', 'Azlan Ismail', 'Male', 6, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 7),
('20245308760', 'Farah Nabila', 'Female', 6, 2, 'Master''s', 2, 2025, 2027, 'Active', 7),
('20245308761', 'Bagus Setiawan', 'Male', 7, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 8),
('20245308762', 'Intan Permata', 'Female', 7, 1, 'Master''s', 1, 2026, 2028, 'Active', 8),
('20245308763', 'Niran Chantarat', 'Male', 8, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 9),
('20245308764', 'Suda Phanich', 'Female', 8, 3, 'Master''s', 2, 2025, 2027, 'Active', 9),
('20245308765', 'Thanh Phuc Do', 'Male', 9, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 10),
('20245308766', 'My Linh Vu', 'Female', 9, 2, 'Master''s', 1, 2026, 2028, 'Active', 10),
('20245308767', 'Shin Woo-jin', 'Male', 10, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 11),
('20245308768', 'Jang Soo-ah', 'Female', 10, 1, 'Master''s', 2, 2025, 2027, 'Active', 11),
('20245308769', 'Ahmed Fawzy', 'Male', 11, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 12),
('20245308770', 'Rana Tarek', 'Female', 11, 3, 'Master''s', 1, 2026, 2028, 'Active', 12),
('20245308771', 'Chukwudi Obi', 'Male', 12, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 2),
('20245308772', 'Adaeze Nnamdi', 'Female', 12, 2, 'Master''s', 2, 2025, 2027, 'Active', 2),
('20245308773', 'Joseph Kipchoge', 'Male', 13, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 2),
('20245308774', 'Miriam Chebet', 'Female', 13, 1, 'Master''s', 1, 2026, 2028, 'Active', 2),
('20245308775', 'Sergei Kuznetsov', 'Male', 14, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 13),
('20245308776', 'Polina Sidorova', 'Female', 14, 3, 'Master''s', 2, 2025, 2027, 'Active', 13),
('20245308777', 'Onur Kaplan', 'Male', 15, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 14),
('20245308778', 'Selin Guler', 'Female', 15, 2, 'Master''s', 1, 2026, 2028, 'Active', 14),
('20245308779', 'Akmal Yusupov', 'Male', 16, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 15),
('20245308780', 'Shahnoza Ruzieva', 'Female', 16, 1, 'Master''s', 2, 2025, 2027, 'Active', 15),
('20245308781', 'Arif Hossain', 'Male', 1, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 1),
('20245308782', 'Samira Sultana', 'Female', 1, 3, 'Master''s', 2, 2025, 2027, 'Active', 1),
('20245308783', 'Rameez Akhtar', 'Male', 2, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 3),
('20245308784', 'Sana Javed', 'Female', 2, 2, 'Master''s', 1, 2026, 2028, 'Active', 3),
('20245308785', 'Nikhil Sethi', 'Male', 3, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 4),
('20245308786', 'Aarohi Deshmukh', 'Female', 3, 1, 'Master''s', 2, 2025, 2027, 'Active', 4),
('20245308787', 'Roshan Koirala', 'Male', 4, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 5),
('20245308788', 'Manisha Bhandari', 'Female', 4, 3, 'Master''s', 1, 2026, 2028, 'Active', 5),
('20245308789', 'Tharindu Jayawardena', 'Male', 5, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 6),
('20245308790', 'Hansani Dissanayake', 'Female', 5, 2, 'Master''s', 2, 2025, 2027, 'Active', 6),
('20245308791', 'Rizal Hidayat', 'Male', 6, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 7),
('20245308792', 'Maya Safitri', 'Female', 6, 1, 'Master''s', 1, 2026, 2028, 'Active', 7),
('20245308793', 'Yoga Prakoso', 'Male', 7, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 8),
('20245308794', 'Citra Maharani', 'Female', 7, 3, 'Master''s', 2, 2025, 2027, 'Active', 8),
('20245308795', 'Apichat Saeng', 'Male', 8, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 9),
('20245308796', 'Nicha Komsan', 'Female', 8, 2, 'Master''s', 1, 2026, 2028, 'Active', 9),
('20245308797', 'Quoc Huy Phan', 'Male', 9, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 10),
('20245308798', 'Khanh Vy Nguyen', 'Female', 9, 1, 'Master''s', 2, 2025, 2027, 'Active', 10),
('20245308799', 'Bae Ji-won', 'Male', 10, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 11),
('20245308800', 'Kwon Min-seo', 'Female', 10, 3, 'Master''s', 1, 2026, 2028, 'Active', 11),
('20245308801', 'Tamer Hassan', 'Male', 11, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 12),
('20245308802', 'Nourhan Ali', 'Female', 11, 2, 'Master''s', 2, 2025, 2027, 'Active', 12),
('20245308803', 'Oluwaseun Adeyemi', 'Male', 12, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 2),
('20245308804', 'Ifeoma Okoye', 'Female', 12, 1, 'Master''s', 1, 2026, 2028, 'Active', 2),
('20245308805', 'Peter Mutua', 'Male', 13, 2, 'Bachelor''s', 1, 2026, 2029, 'Active', 2),
('20245308806', 'Faith Nyambura', 'Female', 13, 3, 'Master''s', 2, 2025, 2027, 'Active', 2),
('20245308807', 'Andrei Popov', 'Male', 14, 1, 'Bachelor''s', 2, 2025, 2028, 'Active', 13),
('20245308808', 'Viktoria Lebedeva', 'Female', 14, 2, 'Master''s', 1, 2026, 2028, 'Active', 13),
('20245308809', 'Murat Acar', 'Male', 15, 3, 'Bachelor''s', 3, 2024, 2027, 'Active', 14),
('20245308810', 'Derya Koc', 'Female', 15, 1, 'Master''s', 2, 2025, 2027, 'Active', 14);

SELECT COUNT(*) AS total_students
FROM Students;

SELECT
    COUNT(*) AS total_students,
    SUM(student_name IS NULL OR student_name = '') AS missing_names,
    SUM(gender IS NULL) AS missing_gender,
    SUM(country_id IS NULL) AS missing_country,
    SUM(language_id IS NULL) AS missing_language,
    SUM(major_id IS NULL) AS missing_major,
    SUM(degree_level IS NULL) AS missing_degree,
    SUM(study_year IS NULL) AS missing_study_year
FROM Students;

SELECT
    COUNT(*) AS total_rooms,
    SUM(room_type = 'Double') AS double_rooms,
    SUM(room_type = 'Single') AS single_rooms,
    SUM(maximum_capacity) AS total_bed_capacity
FROM Rooms;

SELECT
    COUNT(*) AS total_allocations,
    SUM(allocation_status = 'Active') AS active_allocations,
    SUM(allocation_status = 'Completed') AS completed_allocations
FROM Room_Allocations;

SELECT
    gender,
    COUNT(*) AS total_students
FROM Students
GROUP BY gender;

UPDATE Floors
SET floor_gender = 'Female'
WHERE floor_number = 15
AND building_id = (
    SELECT building_id
    FROM Buildings
    WHERE building_number = '12'
);

SELECT
    f.floor_number,
    f.floor_gender
FROM Floors f
JOIN Buildings b ON f.building_id = b.building_id
WHERE b.building_number = '12'
AND f.floor_number IN (14, 15, 16);

SELECT
    f.floor_gender,
    COUNT(DISTINCT f.floor_id) AS total_floors,
    COUNT(r.room_id) AS total_rooms,
    SUM(r.maximum_capacity) AS total_beds
FROM Buildings b
JOIN Floors f ON b.building_id = f.building_id
JOIN Apartments a ON f.floor_id = a.floor_id
JOIN Rooms r ON a.apartment_id = r.apartment_id
WHERE b.building_number = '12'
GROUP BY f.floor_gender;

SHOW CREATE TABLE Room_Allocations;

SHOW INDEX FROM Room_Allocations;

ALTER TABLE Room_Allocations
DROP INDEX room_id,
ADD COLUMN active_bed_number INT
GENERATED ALWAYS AS (
    CASE
        WHEN allocation_status = 'Active' THEN bed_number
        ELSE NULL
    END
) STORED,
ADD UNIQUE KEY uq_active_room_bed
(room_id, active_bed_number);

SHOW INDEX FROM Room_Allocations;

SELECT
    gender,
    degree_level,
    COUNT(*) AS total_students
FROM Students
WHERE student_status = 'Active'
GROUP BY gender, degree_level
ORDER BY gender, degree_level;

SELECT
    f.floor_gender,
    COUNT(r.room_id) AS single_rooms,
    SUM(r.maximum_capacity) AS single_room_beds
FROM Buildings b
JOIN Floors f ON b.building_id = f.building_id
JOIN Apartments a ON f.floor_id = a.floor_id
JOIN Rooms r ON a.apartment_id = r.apartment_id
WHERE b.building_number = '12'
AND r.room_type = 'Single'
GROUP BY f.floor_gender;

ALTER TABLE Room_Allocations
ADD COLUMN active_student_id VARCHAR(30)
GENERATED ALWAYS AS (
    CASE
        WHEN allocation_status = 'Active' THEN student_id
        ELSE NULL
    END
) STORED,
ADD UNIQUE KEY uq_active_student (active_student_id);

SHOW INDEX FROM Room_Allocations;

DROP TEMPORARY TABLE IF EXISTS Randomized_Room_Allocation_Plan;

CREATE TEMPORARY TABLE Randomized_Room_Allocation_Plan AS

WITH Student_Order AS (
    SELECT
        student_id,
        gender,
        degree_level,
        ROW_NUMBER() OVER (
            PARTITION BY gender
            ORDER BY
                CASE
                    WHEN degree_level = 'Master''s' THEN 0
                    ELSE 1
                END,
                RAND()
        ) AS allocation_order
    FROM Students
    WHERE student_status = 'Active'
),

Room_Beds AS (
    SELECT
        r.room_id,
        f.floor_gender AS gender,
        r.room_type,
        bed_numbers.bed_number
    FROM Buildings b
    JOIN Floors f ON b.building_id = f.building_id
    JOIN Apartments a ON f.floor_id = a.floor_id
    JOIN Rooms r ON a.apartment_id = r.apartment_id
    CROSS JOIN (
        SELECT 1 AS bed_number
        UNION ALL
        SELECT 2
    ) AS bed_numbers
    WHERE b.building_number = '12'
      AND bed_numbers.bed_number <= r.maximum_capacity
),

Bed_Order AS (
    SELECT
        room_id,
        gender,
        bed_number,
        ROW_NUMBER() OVER (
            PARTITION BY gender
            ORDER BY
                CASE
                    WHEN room_type = 'Single' THEN 0
                    ELSE 1
                END,
                RAND()
        ) AS allocation_order
    FROM Room_Beds
)

SELECT
    s.student_id,
    b.room_id,
    b.bed_number,
    CURRENT_DATE() AS check_in_date
FROM Student_Order s
JOIN Bed_Order b
    ON s.gender = b.gender
   AND s.allocation_order = b.allocation_order;
   
 SELECT
    COUNT(*) AS total_assignments,
    COUNT(DISTINCT student_id) AS unique_students,
    COUNT(DISTINCT room_id) AS rooms_used
FROM Randomized_Room_Allocation_Plan; 

SELECT
    COUNT(*) AS total_assignments,
    SUM(s.gender <> f.floor_gender) AS gender_mismatches
FROM Randomized_Room_Allocation_Plan p
JOIN Students s ON p.student_id = s.student_id
JOIN Rooms r ON p.room_id = r.room_id
JOIN Apartments a ON r.apartment_id = a.apartment_id
JOIN Floors f ON a.floor_id = f.floor_id;

SELECT
    p.room_id,
    r.room_type,
    r.maximum_capacity,
    COUNT(*) AS assigned_students
FROM Randomized_Room_Allocation_Plan p
JOIN Rooms r ON p.room_id = r.room_id
GROUP BY
    p.room_id,
    r.room_type,
    r.maximum_capacity
HAVING COUNT(*) > r.maximum_capacity;

SELECT
    s.gender,
    s.degree_level,
    r.room_type,
    COUNT(*) AS total_students
FROM Randomized_Room_Allocation_Plan p
JOIN Students s ON p.student_id = s.student_id
JOIN Rooms r ON p.room_id = r.room_id
GROUP BY
    s.gender,
    s.degree_level,
    r.room_type
ORDER BY
    s.gender,
    r.room_type,
    s.degree_level;
    
    SELECT
    s.student_id,
    s.student_name,
    s.gender,
    s.degree_level,
    b.building_number,
    f.floor_number,
    a.apartment_number,
    r.room_name,
    r.room_type,
    p.bed_number
FROM Randomized_Room_Allocation_Plan p
JOIN Students s ON p.student_id = s.student_id
JOIN Rooms r ON p.room_id = r.room_id
JOIN Apartments a ON r.apartment_id = a.apartment_id
JOIN Floors f ON a.floor_id = f.floor_id
JOIN Buildings b ON f.building_id = b.building_id
ORDER BY RAND()
LIMIT 20;

INSERT INTO Room_Allocations (
    student_id,
    room_id,
    bed_number,
    check_in_date,
    allocation_status
)
SELECT
    student_id,
    room_id,
    bed_number,
    check_in_date,
    'Active'
FROM Randomized_Room_Allocation_Plan;

SELECT
    COUNT(*) AS total_allocations,
    COUNT(DISTINCT student_id) AS unique_students,
    COUNT(DISTINCT room_id) AS rooms_used,
    SUM(allocation_status = 'Active') AS active_allocations
FROM Room_Allocations;

UPDATE Rooms r
JOIN Apartments a ON r.apartment_id = a.apartment_id
JOIN Floors f ON a.floor_id = f.floor_id
JOIN Buildings b ON f.building_id = b.building_id
LEFT JOIN (
    SELECT
        room_id,
        COUNT(*) AS occupants
    FROM Room_Allocations
    WHERE allocation_status = 'Active'
    GROUP BY room_id
) occupancy ON r.room_id = occupancy.room_id
SET r.room_status =
    CASE
        WHEN COALESCE(occupancy.occupants, 0) = 0
            THEN 'Available'
        WHEN occupancy.occupants >= r.maximum_capacity
            THEN 'Occupied'
        ELSE 'Partially Occupied'
    END
WHERE b.building_number = '12';

UPDATE Apartments a
JOIN Floors f ON a.floor_id = f.floor_id
JOIN Buildings b ON f.building_id = b.building_id
LEFT JOIN (
    SELECT
        r.apartment_id,
        COUNT(ra.allocation_id) AS occupants
    FROM Rooms r
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    GROUP BY r.apartment_id
) occupancy ON a.apartment_id = occupancy.apartment_id
SET a.apartment_status =
    CASE
        WHEN COALESCE(occupancy.occupants, 0) = 0
            THEN 'Available'
        WHEN occupancy.occupants >= a.maximum_capacity
            THEN 'Occupied'
        ELSE 'Partially Occupied'
    END
WHERE b.building_number = '12';

SELECT
    apartment_status,
    COUNT(*) AS total_apartments
FROM Apartments a
JOIN Floors f ON a.floor_id = f.floor_id
JOIN Buildings b ON f.building_id = b.building_id
WHERE b.building_number = '12'
GROUP BY apartment_status;

CREATE OR REPLACE VIEW Student_Dormitory_Allocation AS
SELECT
    s.student_id,
    s.student_name,
    s.gender,
    c.country_name,
    l.language_name AS main_language,
    m.major_code,
    m.major_name,
    s.degree_level,
    s.study_year,
    s.enrollment_year,
    s.expected_graduation_year,
    s.student_status,
    b.building_number,
    f.floor_number,
    a.apartment_number,
    r.room_name,
    r.room_type,
    ra.bed_number,
    ra.check_in_date,
    ra.allocation_status,
    ap.religion
FROM Students s
LEFT JOIN Countries c ON s.country_id = c.country_id
LEFT JOIN Languages l ON s.language_id = l.language_id
LEFT JOIN Majors m ON s.major_id = m.major_id
LEFT JOIN Accommodation_Preferences ap ON s.student_id = ap.student_id
LEFT JOIN Room_Allocations ra
    ON s.student_id = ra.student_id
    AND ra.allocation_status = 'Active'
LEFT JOIN Rooms r ON ra.room_id = r.room_id
LEFT JOIN Apartments a ON r.apartment_id = a.apartment_id
LEFT JOIN Floors f ON a.floor_id = f.floor_id
LEFT JOIN Buildings b ON f.building_id = b.building_id;

SELECT *
FROM Student_Dormitory_Allocation
LIMIT 20;

SELECT
    r.room_id,
    a.apartment_number,
    r.room_name,
    r.maximum_capacity,
    COUNT(ra.allocation_id) AS current_students
FROM Rooms r
JOIN Apartments a
    ON r.apartment_id = a.apartment_id
LEFT JOIN Room_Allocations ra
    ON r.room_id = ra.room_id
    AND ra.allocation_status = 'Active'
GROUP BY
    r.room_id,
    a.apartment_number,
    r.room_name,
    r.maximum_capacity
HAVING COUNT(ra.allocation_id) > r.maximum_capacity;

SELECT
    s.student_id,
    s.student_name,
    s.gender,
    b.building_number,
    f.floor_number,
    f.floor_gender
FROM Room_Allocations ra
JOIN Students s
    ON ra.student_id = s.student_id
JOIN Rooms r
    ON ra.room_id = r.room_id
JOIN Apartments a
    ON r.apartment_id = a.apartment_id
JOIN Floors f
    ON a.floor_id = f.floor_id
JOIN Buildings b
    ON f.building_id = b.building_id
WHERE ra.allocation_status = 'Active'
AND b.building_number = '12'
AND s.gender <> f.floor_gender;

SELECT
    student_id,
    COUNT(*) AS active_allocations
FROM Room_Allocations
WHERE allocation_status = 'Active'
GROUP BY student_id
HAVING COUNT(*) > 1;

SELECT
    room_id,
    bed_number,
    COUNT(*) AS students_on_bed
FROM Room_Allocations
WHERE allocation_status = 'Active'
GROUP BY room_id, bed_number
HAVING COUNT(*) > 1;

SELECT
    s.student_id,
    s.student_name,
    s.gender,
    s.student_status
FROM Students s
LEFT JOIN Room_Allocations ra
    ON s.student_id = ra.student_id
    AND ra.allocation_status = 'Active'
WHERE s.student_status = 'Active'
AND ra.allocation_id IS NULL;

SELECT
    ra.allocation_id,
    ra.student_id,
    r.room_name,
    r.room_type,
    r.maximum_capacity,
    ra.bed_number
FROM Room_Allocations ra
JOIN Rooms r
    ON ra.room_id = r.room_id
WHERE ra.allocation_status = 'Active'
AND ra.bed_number > r.maximum_capacity;

SELECT
    a.apartment_id,
    a.apartment_number,
    a.apartment_status,
    COUNT(ra.allocation_id) AS current_students,
    a.maximum_capacity
FROM Apartments a
JOIN Floors f
    ON a.floor_id = f.floor_id
JOIN Buildings b
    ON f.building_id = b.building_id
LEFT JOIN Rooms r
    ON a.apartment_id = r.apartment_id
LEFT JOIN Room_Allocations ra
    ON r.room_id = ra.room_id
    AND ra.allocation_status = 'Active'
WHERE b.building_number = '12'
GROUP BY
    a.apartment_id,
    a.apartment_number,
    a.apartment_status,
    a.maximum_capacity
HAVING
    (a.apartment_status = 'Available' AND COUNT(ra.allocation_id) > 0)
    OR
    (a.apartment_status = 'Occupied' AND COUNT(ra.allocation_id) < a.maximum_capacity)
    OR
    (a.apartment_status = 'Partially Occupied'
        AND (COUNT(ra.allocation_id) = 0
             OR COUNT(ra.allocation_id) >= a.maximum_capacity));
             
SELECT
    r.room_id,
    r.room_name,
    r.room_status,
    r.maximum_capacity,
    COUNT(ra.allocation_id) AS current_students
FROM Rooms r
LEFT JOIN Room_Allocations ra
    ON r.room_id = ra.room_id
    AND ra.allocation_status = 'Active'
GROUP BY
    r.room_id,
    r.room_name,
    r.room_status,
    r.maximum_capacity
HAVING
    (r.room_status = 'Available' AND COUNT(ra.allocation_id) > 0)
    OR
    (r.room_status = 'Occupied' AND COUNT(ra.allocation_id) < r.maximum_capacity)
    OR
    (r.room_status = 'Partially Occupied'
        AND (COUNT(ra.allocation_id) = 0
             OR COUNT(ra.allocation_id) >= r.maximum_capacity));
             
SELECT
    s.student_id,
    s.student_name,
    s.student_status,
    ra.allocation_id,
    ra.allocation_status
FROM Students s
JOIN Room_Allocations ra
    ON s.student_id = ra.student_id
WHERE ra.allocation_status = 'Active'
AND s.student_status <> 'Active';

SELECT
    COUNT(*) AS total_active_allocations,
    COUNT(DISTINCT student_id) AS unique_students,
    (SELECT COUNT(*)
     FROM Students
     WHERE student_status = 'Active') AS total_active_students
FROM Room_Allocations
WHERE allocation_status = 'Active';

DELIMITER //

CREATE TRIGGER after_room_allocation_insert
AFTER INSERT ON Room_Allocations
FOR EACH ROW
BEGIN
    UPDATE Rooms
    SET room_status =
        CASE
            WHEN (
                SELECT COUNT(*)
                FROM Room_Allocations
                WHERE room_id = NEW.room_id
                AND allocation_status = 'Active'
            ) = 0 THEN 'Available'

            WHEN (
                SELECT COUNT(*)
                FROM Room_Allocations
                WHERE room_id = NEW.room_id
                AND allocation_status = 'Active'
            ) >= maximum_capacity THEN 'Occupied'

            ELSE 'Partially Occupied'
        END
    WHERE room_id = NEW.room_id;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER after_room_allocation_insert_apartment
AFTER INSERT ON Room_Allocations
FOR EACH ROW
BEGIN
    UPDATE Apartments
    SET apartment_status =
        CASE
            WHEN (
                SELECT COUNT(*)
                FROM Rooms r
                JOIN Room_Allocations ra
                    ON r.room_id = ra.room_id
                WHERE r.apartment_id = Apartments.apartment_id
                AND ra.allocation_status = 'Active'
            ) = 0 THEN 'Available'

            WHEN (
                SELECT COUNT(*)
                FROM Rooms r
                JOIN Room_Allocations ra
                    ON r.room_id = ra.room_id
                WHERE r.apartment_id = Apartments.apartment_id
                AND ra.allocation_status = 'Active'
            ) >= maximum_capacity THEN 'Occupied'

            ELSE 'Partially Occupied'
        END
    WHERE apartment_id = (
        SELECT apartment_id
        FROM Rooms
        WHERE room_id = NEW.room_id
    );
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER after_room_allocation_update
AFTER UPDATE ON Room_Allocations
FOR EACH ROW
BEGIN
    UPDATE Rooms
    SET room_status =
        CASE
            WHEN (
                SELECT COUNT(*)
                FROM Room_Allocations
                WHERE room_id = OLD.room_id
                AND allocation_status = 'Active'
            ) = 0 THEN 'Available'
            WHEN (
                SELECT COUNT(*)
                FROM Room_Allocations
                WHERE room_id = OLD.room_id
                AND allocation_status = 'Active'
            ) >= maximum_capacity THEN 'Occupied'
            ELSE 'Partially Occupied'
        END
    WHERE room_id = OLD.room_id;

    UPDATE Rooms
    SET room_status =
        CASE
            WHEN (
                SELECT COUNT(*)
                FROM Room_Allocations
                WHERE room_id = NEW.room_id
                AND allocation_status = 'Active'
            ) = 0 THEN 'Available'
            WHEN (
                SELECT COUNT(*)
                FROM Room_Allocations
                WHERE room_id = NEW.room_id
                AND allocation_status = 'Active'
            ) >= maximum_capacity THEN 'Occupied'
            ELSE 'Partially Occupied'
        END
    WHERE room_id = NEW.room_id;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER after_room_allocation_update_apartment
AFTER UPDATE ON Room_Allocations
FOR EACH ROW
BEGIN
    UPDATE Apartments
    SET apartment_status =
        CASE
            WHEN (
                SELECT COUNT(*)
                FROM Rooms r
                JOIN Room_Allocations ra
                    ON r.room_id = ra.room_id
                WHERE r.apartment_id = Apartments.apartment_id
                AND ra.allocation_status = 'Active'
            ) = 0 THEN 'Available'

            WHEN (
                SELECT COUNT(*)
                FROM Rooms r
                JOIN Room_Allocations ra
                    ON r.room_id = ra.room_id
                WHERE r.apartment_id = Apartments.apartment_id
                AND ra.allocation_status = 'Active'
            ) >= maximum_capacity THEN 'Occupied'

            ELSE 'Partially Occupied'
        END
    WHERE apartment_id IN (
        SELECT apartment_id
        FROM Rooms
        WHERE room_id IN (OLD.room_id, NEW.room_id)
    );
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER after_room_allocation_delete
AFTER DELETE ON Room_Allocations
FOR EACH ROW
BEGIN
    UPDATE Rooms
    SET room_status =
        CASE
            WHEN (
                SELECT COUNT(*)
                FROM Room_Allocations
                WHERE room_id = OLD.room_id
                AND allocation_status = 'Active'
            ) = 0 THEN 'Available'

            WHEN (
                SELECT COUNT(*)
                FROM Room_Allocations
                WHERE room_id = OLD.room_id
                AND allocation_status = 'Active'
            ) >= maximum_capacity THEN 'Occupied'

            ELSE 'Partially Occupied'
        END
    WHERE room_id = OLD.room_id;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER after_room_allocation_delete_apartment
AFTER DELETE ON Room_Allocations
FOR EACH ROW
BEGIN
    UPDATE Apartments
    SET apartment_status =
        CASE
            WHEN (
                SELECT COUNT(*)
                FROM Rooms r
                JOIN Room_Allocations ra
                    ON r.room_id = ra.room_id
                WHERE r.apartment_id = Apartments.apartment_id
                AND ra.allocation_status = 'Active'
            ) = 0 THEN 'Available'

            WHEN (
                SELECT COUNT(*)
                FROM Rooms r
                JOIN Room_Allocations ra
                    ON r.room_id = ra.room_id
                WHERE r.apartment_id = Apartments.apartment_id
                AND ra.allocation_status = 'Active'
            ) >= maximum_capacity THEN 'Occupied'

            ELSE 'Partially Occupied'
        END
    WHERE apartment_id = (
        SELECT apartment_id
        FROM Rooms
        WHERE room_id = OLD.room_id
    );
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER before_room_allocation_insert_gender
BEFORE INSERT ON Room_Allocations
FOR EACH ROW
BEGIN
    DECLARE v_student_gender VARCHAR(10);
    DECLARE v_floor_gender VARCHAR(10);

    SELECT gender
    INTO v_student_gender
    FROM Students
    WHERE student_id = NEW.student_id;

    SELECT f.floor_gender
    INTO v_floor_gender
    FROM Rooms r
    JOIN Apartments a ON r.apartment_id = a.apartment_id
    JOIN Floors f ON a.floor_id = f.floor_id
    WHERE r.room_id = NEW.room_id;

    IF v_floor_gender IS NOT NULL
       AND v_student_gender <> v_floor_gender THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Error: Student gender does not match floor restriction.';
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER before_room_allocation_insert_bed
BEFORE INSERT ON Room_Allocations
FOR EACH ROW
BEGIN
    DECLARE v_maximum_capacity INT;

    SELECT maximum_capacity
    INTO v_maximum_capacity
    FROM Rooms
    WHERE room_id = NEW.room_id;

    IF NEW.bed_number > v_maximum_capacity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Error: This bed number does not exist in the selected room.';
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER before_room_allocation_update_gender
BEFORE UPDATE ON Room_Allocations
FOR EACH ROW
BEGIN
    DECLARE v_student_gender VARCHAR(10);
    DECLARE v_floor_gender VARCHAR(10);

    SELECT gender
    INTO v_student_gender
    FROM Students
    WHERE student_id = NEW.student_id;

    SELECT f.floor_gender
    INTO v_floor_gender
    FROM Rooms r
    JOIN Apartments a ON r.apartment_id = a.apartment_id
    JOIN Floors f ON a.floor_id = f.floor_id
    WHERE r.room_id = NEW.room_id;

    IF v_floor_gender IS NOT NULL
       AND v_student_gender <> v_floor_gender THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Error: Student gender does not match floor restriction.';
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER before_room_allocation_update_bed
BEFORE UPDATE ON Room_Allocations
FOR EACH ROW
BEGIN
    DECLARE v_maximum_capacity INT;

    SELECT maximum_capacity
    INTO v_maximum_capacity
    FROM Rooms
    WHERE room_id = NEW.room_id;

    IF NEW.bed_number > v_maximum_capacity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Error: This bed number does not exist in the selected room.';
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER before_room_allocation_insert_capacity
BEFORE INSERT ON Room_Allocations
FOR EACH ROW
BEGIN
    DECLARE v_maximum_capacity INT;
    DECLARE v_current_occupants INT;

    IF NEW.allocation_status = 'Active' THEN

        SELECT maximum_capacity
        INTO v_maximum_capacity
        FROM Rooms
        WHERE room_id = NEW.room_id;

        SELECT COUNT(*)
        INTO v_current_occupants
        FROM Room_Allocations
        WHERE room_id = NEW.room_id
        AND allocation_status = 'Active';

        IF v_current_occupants >= v_maximum_capacity THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
                'Error: This room is already at maximum capacity.';
        END IF;

    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER before_room_allocation_update_capacity
BEFORE UPDATE ON Room_Allocations
FOR EACH ROW
BEGIN
    DECLARE v_maximum_capacity INT;
    DECLARE v_current_occupants INT;

    IF NEW.allocation_status = 'Active' THEN

        SELECT maximum_capacity
        INTO v_maximum_capacity
        FROM Rooms
        WHERE room_id = NEW.room_id;

        SELECT COUNT(*)
        INTO v_current_occupants
        FROM Room_Allocations
        WHERE room_id = NEW.room_id
        AND allocation_status = 'Active';

        IF OLD.allocation_status = 'Active'
           AND OLD.room_id = NEW.room_id THEN
            SET v_current_occupants = v_current_occupants - 1;
        END IF;

        IF v_current_occupants >= v_maximum_capacity THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
                'Error: This room is already at maximum capacity.';
        END IF;

    END IF;
END //

DELIMITER ;

SHOW TRIGGERS
FROM university_dormitory_management;

SELECT
    s.student_id,
    s.student_name,
    s.gender,
    r.room_id,
    a.apartment_number,
    f.floor_number,
    f.floor_gender
FROM Students s
CROSS JOIN Buildings b
JOIN Floors f ON b.building_id = f.building_id
JOIN Apartments a ON f.floor_id = a.floor_id
JOIN Rooms r ON a.apartment_id = r.apartment_id
WHERE s.gender = 'Male'
AND s.student_status = 'Active'
AND b.building_number = '12'
AND f.floor_gender = 'Female'
LIMIT 1;

INSERT INTO Room_Allocations (
    student_id,
    room_id,
    bed_number,
    check_in_date,
    allocation_status
)
VALUES (
    '20245308002',
    450,
    1,
    CURDATE(),
    'Active'
);

SELECT *
FROM Room_Allocations
WHERE student_id = '20245308002'
AND room_id = 450
AND allocation_status = 'Active';

SELECT
    s.student_id,
    s.student_name,
    s.gender,
    r.room_id,
    r.room_name,
    r.maximum_capacity,
    f.floor_number
FROM Students s
JOIN Floors f
    ON s.gender = f.floor_gender
JOIN Apartments a
    ON f.floor_id = a.floor_id
JOIN Rooms r
    ON a.apartment_id = r.apartment_id
JOIN Buildings b
    ON f.building_id = b.building_id
WHERE s.student_status = 'Active'
AND b.building_number = '12'
AND r.room_type = 'Single'
LIMIT 1;

SELECT
    r.room_id,
    r.room_name,
    r.maximum_capacity,
    f.floor_number
FROM Rooms r
JOIN Apartments a ON r.apartment_id = a.apartment_id
JOIN Floors f ON a.floor_id = f.floor_id
JOIN Buildings b ON f.building_id = b.building_id
LEFT JOIN Room_Allocations ra
    ON r.room_id = ra.room_id
    AND ra.allocation_status = 'Active'
WHERE b.building_number = '12'
AND f.floor_gender = 'Female'
AND r.room_type = 'Single'
AND ra.allocation_id IS NULL
LIMIT 1;

UPDATE Room_Allocations
SET bed_number = 2
WHERE student_id = '20245308001'
AND room_id = 450
AND allocation_status = 'Active';

SELECT
    s.student_id,
    s.student_name,
    ra.allocation_id,
    ra.room_id,
    ra.bed_number,
    r.room_name,
    r.maximum_capacity
FROM Students s
JOIN Room_Allocations ra
    ON s.student_id = ra.student_id
JOIN Rooms r
    ON ra.room_id = r.room_id
WHERE s.student_id = '20245308001'
AND ra.allocation_status = 'Active';

UPDATE Room_Allocations
SET bed_number = 3
WHERE allocation_id = 536;

SELECT
    student_id,
    room_id,
    bed_number,
    allocation_status
FROM Room_Allocations
WHERE allocation_id = 536;

SELECT
    r.room_id,
    r.room_name,
    r.maximum_capacity,
    COUNT(ra.allocation_id) AS current_students
FROM Rooms r
JOIN Apartments a ON r.apartment_id = a.apartment_id
JOIN Floors f ON a.floor_id = f.floor_id
JOIN Buildings b ON f.building_id = b.building_id
JOIN Room_Allocations ra
    ON r.room_id = ra.room_id
    AND ra.allocation_status = 'Active'
WHERE b.building_number = '12'
AND r.room_type = 'Double'
GROUP BY r.room_id, r.room_name, r.maximum_capacity
HAVING COUNT(ra.allocation_id) = r.maximum_capacity
LIMIT 1;

SELECT
    s.student_id,
    s.student_name,
    s.gender
FROM Students s
LEFT JOIN Room_Allocations ra
    ON s.student_id = ra.student_id
    AND ra.allocation_status = 'Active'
WHERE s.student_status = 'Active'
AND ra.allocation_id IS NULL
LIMIT 1;

SELECT
    s.student_id,
    s.student_name,
    s.gender,
    ra.allocation_id,
    ra.room_id,
    f.floor_gender
FROM Students s
JOIN Room_Allocations ra
    ON s.student_id = ra.student_id
JOIN Rooms r
    ON ra.room_id = r.room_id
JOIN Apartments a
    ON r.apartment_id = a.apartment_id
JOIN Floors f
    ON a.floor_id = f.floor_id
JOIN Rooms target_room
    ON target_room.room_id = 1
JOIN Apartments target_apartment
    ON target_room.apartment_id = target_apartment.apartment_id
JOIN Floors target_floor
    ON target_apartment.floor_id = target_floor.floor_id
WHERE ra.allocation_status = 'Active'
AND s.gender = target_floor.floor_gender
AND ra.room_id <> 1
LIMIT 1;

UPDATE Room_Allocations
SET room_id = 1,
    bed_number = 1
WHERE allocation_id = 29;

SELECT
    student_id,
    room_id,
    bed_number,
    allocation_status
FROM Room_Allocations
WHERE allocation_id = 29;

SELECT
    r.room_id,
    r.room_name,
    r.room_status,
    r.maximum_capacity,
    COUNT(ra.allocation_id) AS current_students
FROM Rooms r
LEFT JOIN Room_Allocations ra
    ON r.room_id = ra.room_id
    AND ra.allocation_status = 'Active'
WHERE r.room_type = 'Double'
GROUP BY
    r.room_id,
    r.room_name,
    r.room_status,
    r.maximum_capacity
HAVING COUNT(ra.allocation_id) = 1
LIMIT 1;

SELECT
    allocation_id,
    student_id,
    room_id,
    bed_number,
    allocation_status
FROM Room_Allocations
WHERE room_id = 7
AND allocation_status = 'Active';

UPDATE Room_Allocations
SET allocation_status = 'Completed'
WHERE allocation_id = 272;

SELECT
    room_id,
    room_status
FROM Rooms
WHERE room_id = 7;

UPDATE Room_Allocations
SET allocation_status = 'Active'
WHERE allocation_id = 272;

SELECT
    ra.allocation_id,
    ra.student_id,
    ra.room_id,
    ra.allocation_status,
    r.room_status
FROM Room_Allocations ra
JOIN Rooms r ON ra.room_id = r.room_id
WHERE ra.allocation_id = 272;

SELECT
    a.apartment_id,
    a.apartment_number,
    a.apartment_status,
    COUNT(ra.allocation_id) AS current_students,
    a.maximum_capacity
FROM Apartments a
JOIN Rooms r ON a.apartment_id = r.apartment_id
JOIN Room_Allocations ra ON r.room_id = ra.room_id
JOIN Floors f ON a.floor_id = f.floor_id
JOIN Buildings b ON f.building_id = b.building_id
WHERE b.building_number = '12'
AND ra.allocation_status = 'Active'
GROUP BY
    a.apartment_id,
    a.apartment_number,
    a.apartment_status,
    a.maximum_capacity
HAVING COUNT(ra.allocation_id) = a.maximum_capacity
LIMIT 1;

SELECT
    ra.allocation_id,
    ra.student_id,
    ra.room_id,
    ra.bed_number,
    ra.allocation_status
FROM Room_Allocations ra
JOIN Rooms r ON ra.room_id = r.room_id
WHERE r.apartment_id = 4
AND ra.allocation_status = 'Active'
LIMIT 1;

UPDATE Room_Allocations
SET allocation_status = 'Completed'
WHERE allocation_id = 140;

SELECT
    apartment_id,
    apartment_number,
    apartment_status,
    maximum_capacity
FROM Apartments
WHERE apartment_id = 4;

UPDATE Room_Allocations
SET allocation_status = 'Active'
WHERE allocation_id = 140;

SELECT
    ra.allocation_id,
    ra.student_id,
    ra.allocation_status,
    a.apartment_number,
    a.apartment_status
FROM Room_Allocations ra
JOIN Rooms r ON ra.room_id = r.room_id
JOIN Apartments a ON r.apartment_id = a.apartment_id
WHERE ra.allocation_id = 140;

SELECT
    COUNT(*) AS total_active_allocations,
    COUNT(DISTINCT student_id) AS unique_students
FROM Room_Allocations
WHERE allocation_status = 'Active';

DELIMITER //

CREATE PROCEDURE Search_Student_By_ID(
    IN p_student_id VARCHAR(30)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE student_id = p_student_id;
END //

DELIMITER ;

CALL Search_Student_By_ID('20245308001');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Name(
    IN p_student_name VARCHAR(100)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE student_name LIKE CONCAT('%', p_student_name, '%');
END //

DELIMITER ;

CALL Search_Student_By_Name('Ayesha');

CALL Search_Student_By_Name('Muhammad');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Country(
    IN p_country_name VARCHAR(100)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE country_name LIKE CONCAT('%', p_country_name, '%')
    ORDER BY student_name;
END //

DELIMITER ;

CALL Search_Student_By_Country('Bangladesh');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Major(
    IN p_major_code VARCHAR(20)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE major_code = p_major_code
    ORDER BY student_name;
END //

DELIMITER ;

CALL Search_Student_By_Major('CST');

CALL Search_Student_By_Major('AI');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Room(
    IN p_apartment_number VARCHAR(10),
    IN p_room_name VARCHAR(50)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE apartment_number = p_apartment_number
      AND room_name = p_room_name
      AND allocation_status = 'Active'
    ORDER BY bed_number;
END //

DELIMITER ;

CALL Search_Student_By_Room('1201', 'Double A');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Religion(
    IN p_religion VARCHAR(100)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE religion LIKE CONCAT('%', p_religion, '%')
    ORDER BY student_name;
END //

DELIMITER 

CALL Search_Student_By_Religion('Islam');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Degree(
    IN p_degree_level VARCHAR(20)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE degree_level = p_degree_level
    ORDER BY student_name;
END //

DELIMITER ;

CALL Search_Student_By_Degree('Master''s');

CALL Search_Student_By_Degree('Bachelor''s');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Gender(
    IN p_gender VARCHAR(10)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE gender = p_gender
    ORDER BY student_name;
END //

DELIMITER ;

CALL Search_Student_By_Gender('Female');

CALL Search_Student_By_Gender('Male');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Study_Year(
    IN p_study_year INT
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE study_year = p_study_year
    ORDER BY student_name;
END //

DELIMITER ;

CALL Search_Student_By_Study_Year(1);
CALL Search_Student_By_Study_Year(2);
CALL Search_Student_By_Study_Year(3);

DELIMITER //

CREATE PROCEDURE Search_Student_By_Enrollment_Year(
    IN p_enrollment_year YEAR
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE enrollment_year = p_enrollment_year
    ORDER BY student_name;
END //

DELIMITER ;

CALL Search_Student_By_Enrollment_Year(2026);
CALL Search_Student_By_Enrollment_Year(2025);
CALL Search_Student_By_Enrollment_Year(2024);

DELIMITER //

CREATE PROCEDURE Search_Student_By_Status(
    IN p_student_status VARCHAR(20)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE student_status = p_student_status
    ORDER BY student_name;
END //

DELIMITER ;

CALL Search_Student_By_Status('Active');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Floor(
    IN p_floor_number INT
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE floor_number = p_floor_number
      AND allocation_status = 'Active'
    ORDER BY apartment_number, room_name, bed_number;
END //

DELIMITER ;

CALL Search_Student_By_Floor(15);

DELIMITER //

CREATE PROCEDURE Search_Student_By_Building(
    IN p_building_number VARCHAR(10)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE building_number = p_building_number
      AND allocation_status = 'Active'
    ORDER BY floor_number, apartment_number, room_name, bed_number;
END //

DELIMITER 

CALL Search_Student_By_Building('12');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Graduation_Year(
    IN p_graduation_year YEAR
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE expected_graduation_year = p_graduation_year
    ORDER BY student_name;
END //

DELIMITER ;

CALL Search_Student_By_Graduation_Year(2028);

DELIMITER //

CREATE PROCEDURE Search_Student_By_Language(
    IN p_language_name VARCHAR(100)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE main_language LIKE CONCAT('%', p_language_name, '%')
    ORDER BY student_name;
END //

DELIMITER ;

CALL Search_Student_By_Language('Bengali');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Apartment(
    IN p_apartment_number VARCHAR(10)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE apartment_number = p_apartment_number
      AND allocation_status = 'Active'
    ORDER BY floor_number, room_name, bed_number;
END //

DELIMITER ;

CALL Search_Student_By_Apartment('1201');

DELIMITER //

CREATE PROCEDURE Search_Student_By_Room_Type(
    IN p_room_type VARCHAR(20)
)
BEGIN
    SELECT *
    FROM Student_Dormitory_Allocation
    WHERE room_type = p_room_type
      AND allocation_status = 'Active'
    ORDER BY floor_number, apartment_number, room_name, bed_number;
END //

DELIMITER ;

CALL Search_Student_By_Room_Type('Single');
CALL Search_Student_By_Room_Type('Double');

DELIMITER //

CREATE PROCEDURE View_Available_Rooms()
BEGIN
    SELECT
        b.building_number,
        f.floor_number,
        a.apartment_number,
        r.room_id,
        r.room_name,
        r.room_type,
        r.maximum_capacity,
        COUNT(ra.allocation_id) AS occupied_beds,
        r.maximum_capacity - COUNT(ra.allocation_id) AS available_beds,
        r.room_status
    FROM Rooms r
    JOIN Apartments a ON r.apartment_id = a.apartment_id
    JOIN Floors f ON a.floor_id = f.floor_id
    JOIN Buildings b ON f.building_id = b.building_id
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    GROUP BY
        b.building_number,
        f.floor_number,
        a.apartment_number,
        r.room_id,
        r.room_name,
        r.room_type,
        r.maximum_capacity,
        r.room_status
    HAVING available_beds > 0
    ORDER BY f.floor_number, a.apartment_number, r.room_name;
END //

DELIMITER ;

CALL View_Available_Rooms();

DELIMITER //

CREATE PROCEDURE View_Fully_Available_Rooms()
BEGIN
    SELECT
        b.building_number,
        f.floor_number,
        a.apartment_number,
        r.room_id,
        r.room_name,
        r.room_type,
        r.maximum_capacity,
        r.room_status
    FROM Rooms r
    JOIN Apartments a ON r.apartment_id = a.apartment_id
    JOIN Floors f ON a.floor_id = f.floor_id
    JOIN Buildings b ON f.building_id = b.building_id
    WHERE r.room_status = 'Available'
    ORDER BY f.floor_number, a.apartment_number, r.room_name;
END //

DELIMITER ;

CALL View_Fully_Available_Rooms();

DELIMITER //

CREATE PROCEDURE View_Room_Occupancy()
BEGIN
    SELECT
        b.building_number,
        f.floor_number,
        a.apartment_number,
        r.room_id,
        r.room_name,
        r.room_type,
        r.maximum_capacity,
        COUNT(ra.allocation_id) AS occupied_beds,
        r.maximum_capacity - COUNT(ra.allocation_id) AS available_beds,
        r.room_status
    FROM Rooms r
    JOIN Apartments a ON r.apartment_id = a.apartment_id
    JOIN Floors f ON a.floor_id = f.floor_id
    JOIN Buildings b ON f.building_id = b.building_id
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    GROUP BY
        b.building_number,
        f.floor_number,
        a.apartment_number,
        r.room_id,
        r.room_name,
        r.room_type,
        r.maximum_capacity,
        r.room_status
    ORDER BY f.floor_number, a.apartment_number, r.room_name;
END //

DELIMITER ;

CALL View_Room_Occupancy();

DELIMITER //

CREATE PROCEDURE View_Available_Beds()
BEGIN
    SELECT
        b.building_number,
        f.floor_number,
        f.floor_gender,
        a.apartment_number,
        r.room_id,
        r.room_name,
        r.room_type,
        beds.bed_number
    FROM Rooms r
    JOIN Apartments a ON r.apartment_id = a.apartment_id
    JOIN Floors f ON a.floor_id = f.floor_id
    JOIN Buildings b ON f.building_id = b.building_id
    JOIN (
        SELECT 1 AS bed_number
        UNION ALL SELECT 2
    ) beds
        ON beds.bed_number <= r.maximum_capacity
    LEFT JOIN Room_Allocations ra
        ON ra.room_id = r.room_id
        AND ra.bed_number = beds.bed_number
        AND ra.allocation_status = 'Active'
    WHERE ra.allocation_id IS NULL
    ORDER BY f.floor_number, a.apartment_number, r.room_name, beds.bed_number;
END //

DELIMITER ;

CALL View_Available_Beds();

DELIMITER //

CREATE PROCEDURE View_Student_Count_By_Floor()
BEGIN
    SELECT
        b.building_number,
        f.floor_number,
        f.floor_gender,
        COUNT(ra.allocation_id) AS total_students
    FROM Floors f
    JOIN Buildings b ON f.building_id = b.building_id
    LEFT JOIN Apartments a ON f.floor_id = a.floor_id
    LEFT JOIN Rooms r ON a.apartment_id = r.apartment_id
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    WHERE b.building_number = '12'
    GROUP BY
        b.building_number,
        f.floor_number,
        f.floor_gender
    ORDER BY f.floor_number;
END //

DELIMITER ;

CALL View_Student_Count_By_Floor();

DELIMITER //

CREATE PROCEDURE View_Student_Count_By_Apartment(
    IN p_floor_number INT
)
BEGIN
    SELECT
        b.building_number,
        f.floor_number,
        a.apartment_number,
        a.maximum_capacity,
        COUNT(ra.allocation_id) AS total_students,
        a.maximum_capacity - COUNT(ra.allocation_id) AS available_capacity,
        a.apartment_status
    FROM Apartments a
    JOIN Floors f ON a.floor_id = f.floor_id
    JOIN Buildings b ON f.building_id = b.building_id
    LEFT JOIN Rooms r ON a.apartment_id = r.apartment_id
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    WHERE b.building_number = '12'
      AND f.floor_number = p_floor_number
    GROUP BY
        b.building_number,
        f.floor_number,
        a.apartment_number,
        a.maximum_capacity,
        a.apartment_status
    ORDER BY a.apartment_number;
END //

DELIMITER ;

CALL View_Student_Count_By_Apartment(15);

DELIMITER //

CREATE PROCEDURE View_Student_Count_By_Major()
BEGIN
    SELECT
        m.major_code,
        m.major_name,
        COUNT(s.student_id) AS total_students,
        SUM(CASE WHEN s.degree_level = 'Bachelor''s'
            THEN 1 ELSE 0 END) AS bachelor_students,
        SUM(CASE WHEN s.degree_level = 'Master''s'
            THEN 1 ELSE 0 END) AS master_students
    FROM Majors m
    LEFT JOIN Students s
        ON m.major_id = s.major_id
        AND s.student_status = 'Active'
    GROUP BY m.major_id, m.major_code, m.major_name
    ORDER BY m.major_code;
END //

DELIMITER ;

CALL View_Student_Count_By_Major();

DELIMITER //

CREATE PROCEDURE View_Student_Count_By_Country()
BEGIN
    SELECT
        c.country_name,
        COUNT(s.student_id) AS total_students
    FROM Countries c
    LEFT JOIN Students s
        ON c.country_id = s.country_id
        AND s.student_status = 'Active'
    GROUP BY c.country_id, c.country_name
    ORDER BY total_students DESC, c.country_name;
END //

DELIMITER ;


CALL View_Student_Count_By_Country();

DELIMITER //

CREATE PROCEDURE View_Dormitory_Summary()
BEGIN
    SELECT
        (SELECT COUNT(*)
         FROM Floors f
         JOIN Buildings b ON f.building_id = b.building_id
         WHERE b.building_number = '12') AS total_floors,

        (SELECT COUNT(*)
         FROM Apartments a
         JOIN Floors f ON a.floor_id = f.floor_id
         JOIN Buildings b ON f.building_id = b.building_id
         WHERE b.building_number = '12') AS total_apartments,

        (SELECT COUNT(*)
         FROM Rooms r
         JOIN Apartments a ON r.apartment_id = a.apartment_id
         JOIN Floors f ON a.floor_id = f.floor_id
         JOIN Buildings b ON f.building_id = b.building_id
         WHERE b.building_number = '12') AS total_rooms,

        (SELECT SUM(r.maximum_capacity)
         FROM Rooms r
         JOIN Apartments a ON r.apartment_id = a.apartment_id
         JOIN Floors f ON a.floor_id = f.floor_id
         JOIN Buildings b ON f.building_id = b.building_id
         WHERE b.building_number = '12') AS total_bed_capacity,

        (SELECT COUNT(*)
         FROM Room_Allocations ra
         JOIN Rooms r ON ra.room_id = r.room_id
         JOIN Apartments a ON r.apartment_id = a.apartment_id
         JOIN Floors f ON a.floor_id = f.floor_id
         JOIN Buildings b ON f.building_id = b.building_id
         WHERE b.building_number = '12'
         AND ra.allocation_status = 'Active') AS occupied_beds,

        (SELECT SUM(r.maximum_capacity)
         FROM Rooms r
         JOIN Apartments a ON r.apartment_id = a.apartment_id
         JOIN Floors f ON a.floor_id = f.floor_id
         JOIN Buildings b ON f.building_id = b.building_id
         WHERE b.building_number = '12')
        -
        (SELECT COUNT(*)
         FROM Room_Allocations ra
         JOIN Rooms r ON ra.room_id = r.room_id
         JOIN Apartments a ON r.apartment_id = a.apartment_id
         JOIN Floors f ON a.floor_id = f.floor_id
         JOIN Buildings b ON f.building_id = b.building_id
         WHERE b.building_number = '12'
         AND ra.allocation_status = 'Active') AS available_beds,

        (SELECT COUNT(*)
         FROM Students
         WHERE student_status = 'Active') AS total_active_students,

        (SELECT COUNT(*)
         FROM Students
         WHERE student_status = 'Active'
         AND gender = 'Male') AS male_students,

        (SELECT COUNT(*)
         FROM Students
         WHERE student_status = 'Active'
         AND gender = 'Female') AS female_students;
END //

DELIMITER ;

CALL View_Dormitory_Summary();

DELIMITER //

CREATE PROCEDURE Add_New_Student(
    IN p_student_id VARCHAR(30),
    IN p_student_name VARCHAR(100),
    IN p_gender VARCHAR(10),
    IN p_country_name VARCHAR(100),
    IN p_language_name VARCHAR(100),
    IN p_major_code VARCHAR(20),
    IN p_degree_level VARCHAR(20),
    IN p_study_year INT,
    IN p_enrollment_year YEAR,
    IN p_expected_graduation_year YEAR
)
BEGIN
    INSERT INTO Students (
        student_id,
        student_name,
        gender,
        country_id,
        language_id,
        major_id,
        degree_level,
        study_year,
        enrollment_year,
        expected_graduation_year,
        student_status
    )
    VALUES (
        p_student_id,
        p_student_name,
        p_gender,
        (SELECT country_id FROM Countries
         WHERE country_name = p_country_name),
        (SELECT language_id FROM Languages
         WHERE language_name = p_language_name),
        (SELECT major_id FROM Majors
         WHERE major_code = p_major_code),
        p_degree_level,
        p_study_year,
        p_enrollment_year,
        p_expected_graduation_year,
        'Active'
    );
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE Assign_Student_To_Room(
    IN p_student_id VARCHAR(30),
    IN p_room_id INT,
    IN p_bed_number INT,
    IN p_check_in_date DATE
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Students
        WHERE student_id = p_student_id
          AND student_status = 'Active'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student not found or not active';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM Room_Allocations
        WHERE student_id = p_student_id
          AND allocation_status = 'Active'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student already has an active room allocation';
    END IF;

    INSERT INTO Room_Allocations (
        student_id,
        room_id,
        bed_number,
        check_in_date,
        allocation_status
    )
    VALUES (
        p_student_id,
        p_room_id,
        p_bed_number,
        p_check_in_date,
        'Active'
    );
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE Change_Student_Room(
    IN p_student_id VARCHAR(30),
    IN p_new_room_id INT,
    IN p_new_bed_number INT,
    IN p_change_reason TEXT
)
BEGIN
    DECLARE v_old_allocation_id INT;
    DECLARE v_new_allocation_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (
        SELECT 1
        FROM Room_Allocations
        WHERE student_id = p_student_id
          AND allocation_status = 'Active'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student has no active room allocation';
    END IF;

    SELECT allocation_id
    INTO v_old_allocation_id
    FROM Room_Allocations
    WHERE student_id = p_student_id
      AND allocation_status = 'Active';

    UPDATE Room_Allocations
    SET allocation_status = 'Completed',
        check_out_date = CURDATE()
    WHERE allocation_id = v_old_allocation_id;

    INSERT INTO Room_Allocations (
        student_id,
        room_id,
        bed_number,
        check_in_date,
        allocation_status
    )
    VALUES (
        p_student_id,
        p_new_room_id,
        p_new_bed_number,
        CURDATE(),
        'Active'
    );

    SET v_new_allocation_id = LAST_INSERT_ID();

    INSERT INTO Room_Change_History (
        student_id,
        old_allocation_id,
        new_allocation_id,
        change_date,
        change_reason
    )
    VALUES (
        p_student_id,
        v_old_allocation_id,
        v_new_allocation_id,
        CURDATE(),
        p_change_reason
    );

    COMMIT;
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE Check_Out_Student(
    IN p_student_id VARCHAR(30)
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Room_Allocations
        WHERE student_id = p_student_id
          AND allocation_status = 'Active'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No active room allocation found for this student';
    END IF;

    UPDATE Room_Allocations
    SET allocation_status = 'Completed',
        check_out_date = CURDATE()
    WHERE student_id = p_student_id
      AND allocation_status = 'Active';
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE View_Room_Change_History(
    IN p_student_id VARCHAR(30)
)
BEGIN
    SELECT
        s.student_id,
        s.student_name,

        old_b.building_number AS old_building,
        old_f.floor_number AS old_floor,
        old_a.apartment_number AS old_apartment,
        old_r.room_name AS old_room,
        old_ra.bed_number AS old_bed,

        new_b.building_number AS new_building,
        new_f.floor_number AS new_floor,
        new_a.apartment_number AS new_apartment,
        new_r.room_name AS new_room,
        new_ra.bed_number AS new_bed,

        h.change_date,
        h.change_reason

    FROM Room_Change_History h
    JOIN Students s
        ON h.student_id = s.student_id

    JOIN Room_Allocations old_ra
        ON h.old_allocation_id = old_ra.allocation_id
    JOIN Rooms old_r
        ON old_ra.room_id = old_r.room_id
    JOIN Apartments old_a
        ON old_r.apartment_id = old_a.apartment_id
    JOIN Floors old_f
        ON old_a.floor_id = old_f.floor_id
    JOIN Buildings old_b
        ON old_f.building_id = old_b.building_id

    JOIN Room_Allocations new_ra
        ON h.new_allocation_id = new_ra.allocation_id
    JOIN Rooms new_r
        ON new_ra.room_id = new_r.room_id
    JOIN Apartments new_a
        ON new_r.apartment_id = new_a.apartment_id
    JOIN Floors new_f
        ON new_a.floor_id = new_f.floor_id
    JOIN Buildings new_b
        ON new_f.building_id = new_b.building_id

    WHERE h.student_id = p_student_id
    ORDER BY h.change_date DESC;
END //

DELIMITER ;

CALL View_Room_Change_History('20245308001');

DELIMITER //

CREATE PROCEDURE View_Student_Status_History(
    IN p_student_id VARCHAR(30)
)
BEGIN
    SELECT
        s.student_id,
        s.student_name,
        h.previous_status,
        h.new_status,
        h.change_date,
        h.remarks
    FROM Student_Status_History h
    JOIN Students s
        ON h.student_id = s.student_id
    WHERE h.student_id = p_student_id
    ORDER BY h.change_date DESC, h.history_id DESC;
END //

DELIMITER ;

CALL View_Student_Status_History('20245308001');

DELIMITER //

CREATE PROCEDURE Update_Student_Status(
    IN p_student_id VARCHAR(30),
    IN p_new_status VARCHAR(20),
    IN p_remarks TEXT
)
BEGIN
    DECLARE v_previous_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT student_status
    INTO v_previous_status
    FROM Students
    WHERE student_id = p_student_id
    FOR UPDATE;

    IF p_new_status NOT IN ('Active', 'Graduated', 'Dropped') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid student status';
    END IF;

    IF v_previous_status = p_new_status THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student already has this status';
    END IF;

    IF p_new_status IN ('Graduated', 'Dropped')
       AND EXISTS (
           SELECT 1
           FROM Room_Allocations
           WHERE student_id = p_student_id
             AND allocation_status = 'Active'
       ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Check out student before changing status';
    END IF;

    UPDATE Students
    SET student_status = p_new_status
    WHERE student_id = p_student_id;

    INSERT INTO Student_Status_History (
        student_id,
        previous_status,
        new_status,
        change_date,
        remarks
    )
    VALUES (
        p_student_id,
        v_previous_status,
        p_new_status,
        CURDATE(),
        p_remarks
    );

    COMMIT;
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE View_Staff_By_Department(
    IN p_department_name VARCHAR(100)
)
BEGIN
    SELECT
        staff_id,
        staff_name,
        gender,
        department_name,
        position_name,
        building_number,
        office_name,
        employment_status
    FROM Staff_Complete_Profile
    WHERE department_name LIKE CONCAT('%', p_department_name, '%')
    ORDER BY staff_name;
END //

DELIMITER ;

CALL View_Staff_By_Department('Electrician');

CALL View_Staff_By_Department('Cleaning');

DELIMITER //

CREATE PROCEDURE Search_Staff_By_Name(
    IN p_staff_name VARCHAR(100)
)
BEGIN
    SELECT *
    FROM Staff_Complete_Profile
    WHERE staff_name LIKE CONCAT('%', p_staff_name, '%')
    ORDER BY staff_name;
END //

DELIMITER ;

CALL Search_Staff_By_Name('Meng');

DELIMITER //

CREATE PROCEDURE View_Dormitory_Occupancy_Report()
BEGIN
    SELECT
        f.floor_number,
        f.floor_gender,
        SUM(r.maximum_capacity) AS total_beds,
        COUNT(ra.allocation_id) AS occupied_beds,
        SUM(r.maximum_capacity) - COUNT(ra.allocation_id)
            AS available_beds,
        ROUND(
            COUNT(ra.allocation_id) * 100.0 /
            NULLIF(SUM(r.maximum_capacity), 0),
            2
        ) AS occupancy_percentage
    FROM Floors f
    JOIN Buildings b
        ON f.building_id = b.building_id
    JOIN Apartments a
        ON f.floor_id = a.floor_id
    JOIN Rooms r
        ON a.apartment_id = r.apartment_id
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    WHERE b.building_number = '12'
    GROUP BY f.floor_number, f.floor_gender
    ORDER BY f.floor_number;
END //

DELIMITER ;

CALL View_Dormitory_Occupancy_Report();

DELIMITER //

CREATE PROCEDURE View_Language_Wise_Student_Report()
BEGIN
    SELECT
        l.language_name,
        COUNT(s.student_id) AS total_students,
        SUM(CASE
            WHEN s.gender = 'Male' THEN 1
            ELSE 0
        END) AS male_students,
        SUM(CASE
            WHEN s.gender = 'Female' THEN 1
            ELSE 0
        END) AS female_students
    FROM Languages l
    LEFT JOIN Students s
        ON l.language_id = s.language_id
        AND s.student_status = 'Active'
    GROUP BY l.language_id, l.language_name
    ORDER BY total_students DESC, l.language_name;
END //

DELIMITER ;

CALL View_Language_Wise_Student_Report();

DELIMITER //

CREATE PROCEDURE View_Gender_Wise_Room_Report()
BEGIN
    SELECT
        f.floor_gender,
        COUNT(DISTINCT f.floor_id) AS total_floors,
        SUM(r.maximum_capacity) AS total_beds,
        COUNT(ra.allocation_id) AS occupied_beds,
        SUM(r.maximum_capacity) - COUNT(ra.allocation_id)
            AS available_beds,
        COUNT(DISTINCT CASE
            WHEN ra.allocation_id IS NOT NULL
            THEN ra.student_id
        END) AS total_students
    FROM Floors f
    JOIN Buildings b
        ON f.building_id = b.building_id
    JOIN Apartments a
        ON f.floor_id = a.floor_id
    JOIN Rooms r
        ON a.apartment_id = r.apartment_id
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    WHERE b.building_number = '12'
    GROUP BY f.floor_gender
    ORDER BY f.floor_gender;
END //

DELIMITER ;

CALL View_Gender_Wise_Room_Report();

CREATE INDEX idx_student_name
ON Students(student_name);

CREATE INDEX idx_student_country
ON Students(country_id);

CREATE INDEX idx_student_major
ON Students(major_id);

CREATE INDEX idx_student_language
ON Students(language_id);

CREATE INDEX idx_student_status
ON Students(student_status);

CREATE INDEX idx_student_enrollment
ON Students(enrollment_year);

CREATE INDEX idx_student_graduation
ON Students(expected_graduation_year);

CREATE INDEX idx_room_allocation_status
ON Room_Allocations(allocation_status);

CREATE INDEX idx_room_allocation_room
ON Room_Allocations(room_id);

CREATE INDEX idx_staff_name
ON Staff(staff_name);

SELECT
    COUNT(*) AS total_students,
    SUM(student_status = 'Active') AS active_students,
    SUM(student_status = 'Graduated') AS graduated_students,
    SUM(student_status = 'Dropped') AS dropped_students
FROM Students;

SELECT
    COUNT(*) AS total_allocations,
    COUNT(DISTINCT student_id) AS unique_allocated_students
FROM Room_Allocations
WHERE allocation_status = 'Active';

SELECT
    COUNT(*) AS total_rooms,
    SUM(maximum_capacity) AS total_bed_capacity
FROM Rooms;

SELECT
    COUNT(*) AS occupied_beds
FROM Room_Allocations
WHERE allocation_status = 'Active';

SELECT
    COUNT(*) AS overcrowded_rooms
FROM (
    SELECT
        r.room_id,
        r.maximum_capacity,
        COUNT(ra.allocation_id) AS occupied_beds
    FROM Rooms r
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    GROUP BY r.room_id, r.maximum_capacity
    HAVING occupied_beds > r.maximum_capacity
) AS overcrowded;

SELECT COUNT(*) AS gender_floor_mismatches
FROM Room_Allocations ra
JOIN Students s ON ra.student_id = s.student_id
JOIN Rooms r ON ra.room_id = r.room_id
JOIN Apartments a ON r.apartment_id = a.apartment_id
JOIN Floors f ON a.floor_id = f.floor_id
WHERE ra.allocation_status = 'Active'
AND s.gender <> f.floor_gender;

SELECT COUNT(*) AS incorrect_room_statuses
FROM Rooms r
LEFT JOIN Room_Allocations ra
    ON r.room_id = ra.room_id
    AND ra.allocation_status = 'Active'
GROUP BY r.room_id, r.room_status, r.maximum_capacity
HAVING r.room_status <>
    CASE
        WHEN COUNT(ra.allocation_id) = 0 THEN 'Available'
        WHEN COUNT(ra.allocation_id) = r.maximum_capacity THEN 'Occupied'
        ELSE 'Partially Occupied'
    END;
    
SELECT COUNT(*) AS incorrect_room_statuses
FROM (
    SELECT
        r.room_id,
        r.room_status,
        CASE
            WHEN COUNT(ra.allocation_id) = 0 THEN 'Available'
            WHEN COUNT(ra.allocation_id) = r.maximum_capacity THEN 'Occupied'
            ELSE 'Partially Occupied'
        END AS expected_status
    FROM Rooms r
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    GROUP BY r.room_id, r.room_status, r.maximum_capacity
) AS room_check
WHERE room_status <> expected_status;

SELECT COUNT(*) AS incorrect_apartment_statuses
FROM (
    SELECT
        a.apartment_id,
        a.apartment_status,
        CASE
            WHEN COUNT(ra.allocation_id) = 0 THEN 'Available'
            WHEN COUNT(ra.allocation_id) = a.maximum_capacity THEN 'Occupied'
            ELSE 'Partially Occupied'
        END AS expected_status
    FROM Apartments a
    LEFT JOIN Rooms r ON a.apartment_id = r.apartment_id
    LEFT JOIN Room_Allocations ra
        ON r.room_id = ra.room_id
        AND ra.allocation_status = 'Active'
    GROUP BY a.apartment_id, a.apartment_status, a.maximum_capacity
) AS apartment_check
WHERE apartment_status <> expected_status;

SELECT
    (SELECT COUNT(*) FROM Students) AS total_students,
    (SELECT COUNT(*) FROM Student_Complete_Profile) AS complete_profiles,
    (SELECT COUNT(*) FROM Student_Dormitory_Allocation) AS dormitory_records,
    (SELECT COUNT(*)
     FROM Room_Allocations
     WHERE allocation_status = 'Active') AS active_allocations;
     
SELECT COUNT(*) AS total_triggers
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'university_dormitory_management';

SELECT COUNT(*) AS total_procedures
FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA = 'university_dormitory_management'
AND ROUTINE_TYPE = 'PROCEDURE';

SHOW INDEX FROM Students;

CREATE INDEX idx_student_name
ON Students(student_name);

CREATE INDEX idx_student_status
ON Students(student_status);

CREATE INDEX idx_student_enrollment
ON Students(enrollment_year);

CREATE INDEX idx_student_graduation
ON Students(expected_graduation_year);

SHOW INDEX FROM Students;

CREATE INDEX idx_student_name
ON Students(student_name);

CREATE INDEX idx_student_enrollment
ON Students(enrollment_year);

SELECT
    (SELECT COUNT(*) FROM Buildings) AS total_buildings,
    (SELECT COUNT(*) FROM Floors) AS total_floors,
    (SELECT COUNT(*) FROM Apartments) AS total_apartments,
    (SELECT COUNT(*) FROM Rooms) AS total_rooms,
    (SELECT COUNT(*) FROM Students) AS total_students,
    (SELECT COUNT(*) FROM Room_Allocations
     WHERE allocation_status = 'Active') AS active_allocations,
    (SELECT COUNT(*) FROM Staff) AS total_staff,
    (SELECT COUNT(*) FROM information_schema.TRIGGERS
     WHERE TRIGGER_SCHEMA = DATABASE()) AS total_triggers,
    (SELECT COUNT(*) FROM information_schema.ROUTINES
     WHERE ROUTINE_SCHEMA = DATABASE()
     AND ROUTINE_TYPE = 'PROCEDURE') AS total_procedures;