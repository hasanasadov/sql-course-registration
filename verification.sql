-- PostgreSQL 16. schema.sql və data.sql-dən sonra işlədin.
-- Bu fayl məlumatları dəyişmir. Şərt pozularsa, psql ON_ERROR_STOP=1 ilə dayanır.
DO $$
BEGIN
    IF (SELECT COUNT(*) FROM departments) < 4 THEN
        RAISE EXCEPTION 'Ən azı 4 fakültə tələb olunur';
    END IF;
    IF (SELECT COUNT(*) FROM instructors) < 6 THEN
        RAISE EXCEPTION 'Ən azı 6 müəllim tələb olunur';
    END IF;
    IF (SELECT COUNT(*) FROM students) < 15 THEN
        RAISE EXCEPTION 'Ən azı 15 tələbə tələb olunur';
    END IF;
    IF (SELECT COUNT(*) FROM courses) < 10 THEN
        RAISE EXCEPTION 'Ən azı 10 kurs tələb olunur';
    END IF;
    IF (SELECT COUNT(*) FROM enrollments) < 40 THEN
        RAISE EXCEPTION 'Ən azı 40 qeydiyyat tələb olunur';
    END IF;
    IF (SELECT COUNT(DISTINCT semester) FROM enrollments) < 2 THEN
        RAISE EXCEPTION 'Ən azı 2 semestr tələb olunur';
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM courses c
        WHERE NOT EXISTS (SELECT 1 FROM enrollments e WHERE e.course_code = c.course_code)
    ) THEN
        RAISE EXCEPTION 'Tələbəsi olmayan kurs tapılmadı';
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM students s
        WHERE NOT EXISTS (SELECT 1 FROM enrollments e WHERE e.student_id = s.student_id)
    ) THEN
        RAISE EXCEPTION 'Qeydiyyatı olmayan tələbə tapılmadı';
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM enrollments
        WHERE semester = 'Payız 2026'
        GROUP BY student_id HAVING COUNT(*) > 3
    ) THEN
        RAISE EXCEPTION 'Payız 2026-da 3-dən çox kurs götürən tələbə tapılmadı';
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM enrollments
        GROUP BY student_id, course_code
        HAVING COUNT(DISTINCT semester) > 1
    ) THEN
        RAISE EXCEPTION 'Başqa semestrdə təkrar götürülmüş kurs tapılmadı';
    END IF;
END $$;

SELECT 'Fakültələr' AS ölçü, COUNT(*) AS say FROM departments
UNION ALL SELECT 'Müəllimlər', COUNT(*) FROM instructors
UNION ALL SELECT 'Tələbələr', COUNT(*) FROM students
UNION ALL SELECT 'Kurslar', COUNT(*) FROM courses
UNION ALL SELECT 'Qeydiyyatlar', COUNT(*) FROM enrollments
UNION ALL SELECT 'Semestrlər', COUNT(DISTINCT semester) FROM enrollments;
