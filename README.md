# Tələbələrin kurslara qeydiyyatı

**Müəllif:** Hasanali Asadov  
**Tələbə ID:** M2026201125  
**DBMS:** PostgreSQL 16

Bu layihə universitetin təkrarlanan məlumatlarla dolu qeydiyyat cədvəlini altı cədvəlli 3NF verilənlər bazasına çevirir. Məlumatlar uydurmadır.

## Fayllar və işə salma

1. `normalization.pdf` - ilkin cədvəldəki anomaliyalar və 1NF → 2NF → 3NF keçidi.
2. `er_diagram.png` - son sxemin cədvəlləri, açarları və əlaqələri.
3. `schema.sql` - cədvəlləri silib yenidən yaradır.
4. `data.sql` - nümunə məlumatları daxil edir.
5. `queries.sql` - Q1–Q12 sorğuları. Son iki sorğu məlumatı dəyişir.
6. `verification.sql` - əlavə, məlumatları dəyişməyən yoxlama ssenarisi.

Boş PostgreSQL verilənlər bazası yaradın, sonra bu ardıcıllıqla işlədin:

```sh
createdb course_registration
psql -X -v ON_ERROR_STOP=1 -d course_registration -f schema.sql
psql -X -v ON_ERROR_STOP=1 -d course_registration -f data.sql
psql -X -v ON_ERROR_STOP=1 -d course_registration -f verification.sql  # əlavə yoxlama
psql -X -v ON_ERROR_STOP=1 -d course_registration -f queries.sql
```

`verification.sql` minimum sətir saylarını, iki semestri, boş kursu, qeydiyyatsız tələbəni, bir semestrdə dörddən çox kursu və başqa semestrdə kursun təkrar götürülməsini yoxlayır. Uğurlu sınaqda 4, 7, 16, 11, 57 və 2 saylarını göstərir.

`schema.sql` təkrar işə salına bilər, amma mövcud cədvəlləri və məlumatları silir. Nümunə məlumatı sıfırlamaq üçün `schema.sql` və `data.sql`-i yenidən işlədin.

## Dizayn qərarları

- Tələbə–kurs əlaqəsi `enrollments` vasitəsilə çox-çoxdur. `(student_id, course_code, semester)` birincili açarı eyni semestrdə təkrar qeydiyyatı qadağan edir, başqa semestrdə təkrar götürməyə imkan verir.
- Bir tələbənin telefonları `student_phones` cədvəlində ayrıca saxlanır.
- Kursun fakültəsi və müəllimin fakültəsi ayrıdır. Müəllim başqa fakültənin kursunu da tədris edə bilər; buna görə `courses.department_id` müəllimin fakültəsindən çıxarılmır.
- `grade` hələ qiymətləndirilməmiş qeydiyyat üçün `NULL` ola bilər. Q7 ən azı üç fərqli tələbəsi olan kursları seçir; AVG isə NULL qiymətləri nəzərə almır.
- Q6 bütün semestrlər üzrə fərqli tələbələri sayır; eyni tələbə kursu ikinci semestrdə götürəndə bir dəfə sayılır.
- Q9-da müqayisə bütün daxil edilmiş qiymətlərin ümumi ortası ilə aparılır. Q10 qeydiyyatı olmayan tələbələri də sıfır kreditlə göstərir.

## Məlumat və sınaq

Nümunədə 4 fakültə, 7 müəllim, 16 tələbə, 11 kurs və 57 qeydiyyat var. `HIST250` kursunda qeydiyyat yoxdur; `S116` tələbəsi heç bir kursa yazılmayıb. `S101`, `S102` və `S103` Payız 2026-da üçdən çox kurs götürüb. `S101` üçün `CS101` qiyməti Q11-də 91-dən 94-ə düzəldilir; Q12 `S115`-in `HIST105` qeydiyyatını silir.

## Təqdimat

**GitHub repozitoriyası:** https://github.com/hasanasadov/sql-course-registration

Bu keçidi Blackboard-da təqdim edin. Tapşırıq ən azı üç fərqli gündə altı mənalı commit tələb edir; faktiki işlədiyiniz günlərdə commit edin. Keçmiş tarixli commit yaratmayın. GitHub keçidinin açıq olduğunu gizli brauzer pəncərəsində yoxlayın.
