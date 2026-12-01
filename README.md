# sql-northwind-praktika
Northwind verilənlər bazası üzərində SQL sorğuları
# SQL Praktikası: Northwind verilənlər bazası

**Müəllif:** Hikmət Mirzəyev

Northwind verilənlər bazası üzərində yazılmış SQL sorğuları.

## Alətlər
- SQLite
- DB Browser for SQLite

## Fayllar
| Fayl | Təsvir |
|---|---|
| `northwind_sorgu.sql` | 15 SQL sorğusu, hər birinin üstündə izah şərhi var |
| `cedveller.md` | Cədvəllərin strukturu və aralarındakı əlaqələr |
| `northwind.db` | SQLite verilənlər bazası |
| `*.csv` | Mənbə data (5 cədvəl) |

## İstifadə olunan SQL mövzuları
- `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- `AND`, `OR`, `IN`, `BETWEEN`, `LIKE`
- Aqreqat funksiyalar: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `ROUND`
- `GROUP BY` və `HAVING`
- `INNER JOIN` və `LEFT JOIN`
- Alt sorğular (subquery) və `WITH` (CTE)

## Əsas tapıntılar
- **Stok:** Datada mənfi stok yoxdur. Stoku bitmiş 5 məhsuldan 4-ü artıq satışdan çıxarılıb, həqiqətən kritik vəziyyətdə olan isə yalnız 1 məhsuldur.
- **Aktiv olmayan müştərilər:** 91 müştəridən 2-si qeydiyyatdan keçib, amma heç vaxt sifariş verməyib.
- **İllərin müqayisəsi:** 1998-də sifariş sayı azalmış görünür (270), amma datada həmin ilin yalnız 4 ayı var. Aylıq ortalamaya görə satışlar əslində artıb (~34-dən ~64-ə).
- **Ortalama sifariş dəyəri:** Ortalama 1525$-dır, amma sifarişlərin yalnız 34%-i ondan yuxarıdır. Bir neçə böyük sifariş ortalamanı yuxarı dartır (median ≈ 946$).
- **Ən dəyərli müştərilər:** QUICK-Stop və Save-a-lot Markets həm ən çox sifariş verənlər, həm də ən böyük sifarişləri olanlar arasındadır.
