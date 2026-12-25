USE cognevance_student;
-- Q1 Filtering: students from Hyderabad.
SELECT student_id, student_name FROM students WHERE city = 'Hyderabad' ORDER BY student_name;
-- Q2 Sorting: ten highest individual marks.
SELECT student_id, course_id, marks FROM marks ORDER BY marks DESC, student_id LIMIT 10;
-- Q3 Searching: names starting with S.
SELECT student_id, student_name FROM students WHERE student_name LIKE 'S%' ORDER BY student_name;
-- Q4 Aggregates: COUNT, SUM, AVG, MAX and MIN of marks.
SELECT COUNT(*) AS entries, SUM(marks) AS total, ROUND(AVG(marks),2) AS average, MAX(marks) AS highest, MIN(marks) AS lowest FROM marks;
-- Q5 INNER JOIN of three tables: names, courses and marks.
SELECT s.student_name, c.course_name, m.marks FROM marks m
JOIN students s ON s.student_id = m.student_id JOIN courses c ON c.course_id = m.course_id
ORDER BY s.student_name, c.course_name LIMIT 12;
-- Q6 LEFT JOIN with GROUP BY: average and pass count for each course.
SELECT c.course_name, COUNT(m.student_id) AS students, ROUND(AVG(m.marks),2) AS average, SUM(m.marks >= 40) AS passed
FROM courses c LEFT JOIN marks m ON m.course_id = c.course_id GROUP BY c.course_id, c.course_name ORDER BY average DESC;
-- Q7 Report: top 10 students by average marks.
SELECT s.student_name, ROUND(AVG(m.marks),2) AS average, SUM(m.marks) AS total
FROM students s JOIN marks m ON m.student_id = s.student_id
GROUP BY s.student_id, s.student_name ORDER BY average DESC, s.student_id LIMIT 10;
-- Q8 Report: overall attendance below 75 percent (HAVING).
SELECT s.student_name, ROUND(SUM(a.classes_attended)*100/SUM(a.classes_held),1) AS attendance_pct
FROM students s JOIN attendance a ON a.student_id = s.student_id
GROUP BY s.student_id, s.student_name HAVING attendance_pct < 75 ORDER BY attendance_pct;
-- Q9 Subquery: number of students scoring above the overall average.
SELECT COUNT(*) AS students_above_average FROM
(SELECT student_id FROM marks GROUP BY student_id HAVING AVG(marks) > (SELECT AVG(marks) FROM marks)) x;
