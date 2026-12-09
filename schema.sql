-- PostgreSQL 16; yenidən işlədilə bilən sxem.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(80) NOT NULL
);

CREATE TABLE students (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE student_phones (
    student_id VARCHAR(10) NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    phone VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone),
    CHECK (phone ~ '^0[0-9]{2}-[0-9]{3}-[0-9]{4}$')
);

CREATE TABLE instructors (
    instructor_id INTEGER PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_code VARCHAR(12) PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    credits INTEGER NOT NULL CHECK (credits BETWEEN 1 AND 6),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    instructor_id INTEGER NOT NULL REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
    student_id VARCHAR(10) NOT NULL REFERENCES students(student_id),
    course_code VARCHAR(12) NOT NULL REFERENCES courses(course_code),
    semester VARCHAR(20) NOT NULL CHECK (semester ~ '^(Payız|Yaz) [0-9]{4}$'),
    grade INTEGER CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_code, semester)
);
