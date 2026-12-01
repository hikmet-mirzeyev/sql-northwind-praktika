**Northwind DB cədvəllərin təsviri**



**Categories**

\- Sütun sayı: 3

\- Sətir sayı: 8

\- Nə saxlayır: kateqriya id-si, kateqoriya adı və daxilində olanlar

\- Əsas açar: category\_id



**Customers**

\- Sütun sayı: 11

\- Sətir sayı: 91

\- Nə saxlayır: şirkət id-si, şirkətin adı, əlaqəli şəxs, adresi, əlaqəli şəxsin vəzifəsi

\- Əsas açar: custmers\_id



**Products**

\- Sütun sayı: 10

\- Sətir sayı: 77

\- Nə saxlayır: məhsulun id-si, qiyməti, neçə ədəd qalıb, neçə ədəd şifariş olunub

\- Əsas açar: products\_id



**Orders**

\- Sütun sayı: 14

\- Sətir sayı: 830

\- Nə saxlayır: sifariş id-si,alıcı-idsi, işçi sayı, sifariş tarixi, lazımı vaxt tarixi, yükləmə tarixi, təhvil alanın adı, adresi, şəhəri

\- Əsas açar: category\_id



**Order\_details**

\- Sütun sayı: 5

\- Sətir sayı: 2155

\- Nə saxlayır: şifariş id-si, məhsul id-si, qiymət, dəyər, endirim

\- Əsas açar: category\_id



**Cədvəllər arasında əlaqələr**

\- products.category\_id - categories.category\_id

\- orders.customer\_id - customers.customer\_id

\- order\_details.order\_id - orders.order\_id

\- order\_details.product\_id - products.product\_id





**Hissə 2: Əsas SELECT Sorğuları**



**Stoku 0-dan az olan məhsulları gətir — bunlar kritik stok vəziyyətindədir**



product name		in stock	discontinued

Chef Anton's Gumbo Mix	0		1

Alice Mutton		0		1

Thüringer Rostbratwurst	0		1

**Gorgonzola Telino	0		0**

Perth Pasties		0		1



anbarda 5 ədə məhsul bitib onlardan biri **Gorgonzola Telino** artıq satışı dayandırlıb





**Sifarişleri tarixə görə artan sıra ilə sırala — ən köhnə sifariş hansıdır?**

**10248 | VINET | 1996-07-04** ən köhnə sifarişdir





**Hissə 3: Filtrləmə və Hesablama**



**Beverages kateqoriyasındakı məhsulların ortalama qiyməti - 37.9791666666667**



**1997-ci ildə verilmiş sifarişlərin sayı - 408 sifariş olub**



**Hər ölkədəki müştəri sayını hesabla — ən çox müştərisi olan ölkə - USA/13**







**Hissə 4: GROUP BY və Aqreqat Funksiyalar**



**Ən çox sifariş verən ilk 5 müştəri**



**custumer\_id	company\_name			sifaris\_sayi**

SAVEA		Save-a-lot Markets		31

ERNSH		Ernst Handel			30

QUICK		QUICK-Stop			28

FOLKO		Folk och fä HB			19

HUNGO		Hungry Owl All-Night Grocers	19





**Ortalama sifariş dəyərindən yuxarı olan sifarişlər - ortalam dəyərdən (1525.05) yuxarı olan 282 sifariş mövcuddur**





