-- Creates the student database. WARNING: rebuilds cognevance_student if it exists.
DROP DATABASE IF EXISTS cognevance_student;
CREATE DATABASE cognevance_student;
USE cognevance_student;
CREATE TABLE students (
  student_id INT PRIMARY KEY, student_name VARCHAR(60) NOT NULL, gender CHAR(1) NOT NULL,
  city VARCHAR(40) NOT NULL, admission_year INT NOT NULL);
CREATE TABLE courses (
  course_id INT PRIMARY KEY, course_name VARCHAR(60) NOT NULL UNIQUE, credits INT NOT NULL);
CREATE TABLE marks (
  student_id INT NOT NULL, course_id INT NOT NULL,
  marks INT NOT NULL CHECK (marks BETWEEN 0 AND 100),
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id));
CREATE TABLE attendance (
  student_id INT NOT NULL, course_id INT NOT NULL,
  classes_held INT NOT NULL CHECK (classes_held > 0), classes_attended INT NOT NULL,
  CHECK (classes_attended BETWEEN 0 AND classes_held),
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id, course_id) REFERENCES marks(student_id, course_id));
