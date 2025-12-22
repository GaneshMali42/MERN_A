CREATE TABLE users(
    email VARCHAR(20),
    password VARCHAR(10),
    role ENUM("student",'admin')
);

CREATE TABLE student(
    reg_no INT PRIMARY KEY AUTO_INCREMENT ,
    name VARCHAR(10),
    email VARCHAR(20),
    course_id INT,
    mobile_no INT,
    profile_pic BLOB,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE courses(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(20),
    description VARCHAR(20),
    fees DOUBLE,
    start_date DATE,
    end_date DATE,
    video_expire_days INT
);




CREATE TABLE videos(
     video_id INT PRIMARY KEY AUTO_INCREMENT,
     course_id INT,
     title VARCHAR(100),
     description VARCHAR(100),
     youtube_url VARCHAR(100),
     added_at DATE DEFAULT(CURRENT_DATE),
     FOREIGN KEY (course_id) REFERENCES courses(course_id)
     );



INSERT INTO users(email,password,role) VALUES
    ("yash@gmail.com","Pass1","student"),
    ("ramesh@gmail.com","Pass@","student"),
    ("admin@gmail.com","Pass1","admin");

INSERT INTO courses (course_name, description, fees, start_date, end_date, video_expire_days) VALUES
    ('Full Stack Web Development', 'MERN stack course', 15000, '2025-01-01', '2025-06-01', 90),
    ('Java Programming', 'Core + Advanced Java', 12000, '2025-02-01', '2025-05-01', 60),
    ('Data Science', 'Python + ML + AI', 20000, '2025-03-01', '2025-08-01', 120);


INSERT INTO student(name,email,course_id,mobile_no,profile_pic) VALUES
('Yash','yash@gmail.com',1,9856890341,NULL),    
('Ramesh','ramesh@gmail.com',2,9123456780,NULL),
('sita','sita@gmail.com',3,9834689834,NULL);


INSERT INTO videos (course_id, title, description, youtube_url)
VALUES
(1, 'Introduction to MERN Stack', 'Overview of MongoDB, Express, React, Node.js', 'https://youtube.com/embed/mern_intro'),
(1, 'HTML & CSS Basics', 'Learn basic structure and styling', 'https://youtube.com/embed/html_css'),
(1, 'React Components', 'Understanding functional components', 'https://youtube.com/embed/react_components');



--Q1. Write a Sql query that will fetch all upcoming courses.
SELECT * FROM courses
WHERE start_date > CURRENT_DATE;

--Q2
SELECT s.reg_no,s.name,s.email,s.mobile_no,c.course_name FROM  students s
INNER JOIN courses c
ON s.course_id=c.course_id;


--Q3. Write an SQL query to fetch the complete details of a student (based on their email) along with the details
--of the course they are enrolled in.

SELECT s.reg_no,s.name,s.email,s.mobile_no,c.course_id,c.description,c.fees,c.start_date,c.end_date,c.video_expire_days
FROM student s
INNER JOIN courses c
ON s.course_id=c.course_id
WHERE s.email="yash@gmail.com";


--Q4. Write an SQL query to retrieve the course details and the list of non-expired videos for a specific student
--using their email address. A video is considered active (not expired) if its added_at date plus the course’s
--video_expire_days has not yet passed compared to the current date.

SELECT c.course_id,c.course_name,c.start_date,c.end_date,c.video_expire_days,v.video_id,v.title,v.added_at FROM student s 
INNER JOIN courses c ON s.course_id=c.course_id
INNER JOIN videos v ON  v.course_id=c.course_id
WHERE s.email="student1@gmail.com" AND
v.added_at + INTERVAL c.video_expire_days DAY >= CURRENT_DATE;