# Qeydiyyat sorğularından nümunələr

Aşağıdakı nəticələr `schema.sql` və `data.sql` faylları işlədildikdən sonra, Q11 və Q12 məlumatı dəyişməzdən əvvəl alınır.

## Q6: Tələbəsi olmayan kurslar

| Kurs kodu | Kurs adı | Tələbə sayı |
| --- | --- | ---: |
| CS310 | Kompüter şəbəkələri | 0 |
| HIST250 | Mənbəşünaslıq | 0 |

`LEFT JOIN` sayəsində qeydiyyatı olmayan kurslar da nəticədə qalır. Bu siyahı kurslara marağı müqayisə etmək üçün istifadə oluna bilər.

## Q8: Payız 2026-da üçdən çox kurs götürənlər

| Tələbə ID | Ad və soyad | Kurs sayı |
| --- | --- | ---: |
| S101 | Aysel Məmmədova | 5 |
| S102 | Tural Kərimov | 4 |
| S103 | Leyla Hüseynova | 4 |

Bu sorğu tələbələrin semestr üzrə dərs yükünü göstərir.

## Q10: Payız 2026 kredit yükü

| Tələbə ID | Ad və soyad | Kredit |
| --- | --- | ---: |
| S101 | Aysel Məmmədova | 16 |
| S102 | Tural Kərimov | 13 |
| S103 | Leyla Hüseynova | 13 |
| S116 | Samirə Novruzova | 0 |

Q10 bütün tələbələri göstərir. Kursa yazılmamış S116 üçün `COALESCE` nəticəni 0 kredit kimi qaytarır.
