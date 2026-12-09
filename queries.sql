-- PostgreSQL 16. Q11 və Q12 məlumatı dəyişir; təkrar sınaq üçün schema.sql və data.sql-i yenidən işlədin.

-- Q1: Bütün tələbələri ada görə A-Z sıralayın.
SELECT student_id, full_name, email FROM students ORDER BY full_name, student_id;

-- Q2: Krediti 4 və daha çox olan kursları göstərin.
SELECT course_code, title, credits FROM courses WHERE credits >= 4 ORDER BY course_code;

-- Q3: Adı verilmiş hərflə başlayan tələbələri tapın (nümunə hərf: A).
SELECT student_id, full_name FROM students WHERE full_name LIKE 'A%' ORDER BY full_name;

-- Q4: Hər qeydiyyatı tələbə, kurs, semestr və qiymətlə göstərin.
SELECT s.full_name AS student_name, c.title AS course_title, e.semester, e.grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_code = e.course_code
ORDER BY e.semester, s.full_name, c.title;

-- Q5: Hər kursu müəllimin və fakültənin adı ilə göstərin.
SELECT c.course_code, c.title, i.full_name AS instructor_name, d.department_name
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.department_id = c.department_id
ORDER BY c.course_code;

-- Q6: Sıfır tələbəsi olanlar daxil, hər kursdakı fərqli tələbə sayını göstərin.
SELECT c.course_code, c.title, COUNT(DISTINCT e.student_id) AS student_count
FROM courses c LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title ORDER BY c.course_code;

-- Q7: Ən azı 3 fərqli tələbəsi olan kursların orta qiymətini göstərin.
SELECT c.course_code, c.title, COUNT(e.grade) AS graded_enrollments,
       ROUND(AVG(e.grade), 2) AS average_grade
FROM courses c JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY average_grade DESC, c.course_code;

-- Q8: Payız 2026-da 3-dən çox kurs götürən tələbələri tapın.
SELECT s.student_id, s.full_name, COUNT(*) AS course_count
FROM students s JOIN enrollments e ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.student_id;

-- Q9: Orta qiyməti bütün qiymətlərin ümumi ortasından yüksək olan tələbələri tapın.
SELECT s.student_id, s.full_name, ROUND(AVG(e.grade), 2) AS student_average
FROM students s JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY student_average DESC, s.student_id;

-- Q10: Hər tələbənin Payız 2026-da götürdüyü krediti çoxdan aza göstərin.
SELECT s.student_id, s.full_name,
       COALESCE(SUM(c.credits), 0) AS total_credits
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.student_id AND e.semester = 'Payız 2026'
LEFT JOIN courses c ON c.course_code = e.course_code
GROUP BY s.student_id, s.full_name ORDER BY total_credits DESC, s.student_id;

-- Q11: S101 tələbəsinin CS101 üzrə Payız 2026 qiymətini düzəldin.
UPDATE enrollments SET grade = 94
WHERE student_id = 'S101' AND course_code = 'CS101' AND semester = 'Payız 2026';

-- Q12: S115 tələbəsinin HIST105 üzrə Payız 2026 qeydiyyatını silin.
DELETE FROM enrollments
WHERE student_id = 'S115' AND course_code = 'HIST105' AND semester = 'Payız 2026';
