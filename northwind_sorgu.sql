-- Northwind

-- HİSSƏ 2
-- Bütün müştərilərin adını, ölkəsini və şəhəri
SELECT company_name, country, city FROM customers;

-- Yalnız Almaniyada yerləşən müştərilər
SELECT company_name, contact_name, city, country FROM customers
WHERE country = 'Germany';

-- Məhsulları qiymətə görə azalan sıra ilə sırala — yalnız ad, qiymət, kateqoriya ID-si
SELECT product_name, unit_price, category_id FROM products
ORDER BY unit_price DESC, product_name ASC;

--Stoku 0-dan az olan məhsullar
SELECT product_name, units_in_stock, discontinued FROM products
WHERE units_in_stock <= 0;

--Sifarişleri tarixə görə artan sıra ilə sırala
SELECT order_id, customer_id, order_date FROM orders
ORDER BY order_date ASC;



-- HİSSƏ 3
-- Qiyməti $20-dan yuxarı olan məhsulları gətir. 
SELECT product_name, unit_price FROM products
WHERE unit_price > 20
ORDER BY unit_price DESC;

-- Beverages kateqoriyasındakı məhsulların ortalama qiymətini hesabla.
 SELECT category_id, category_name FROM categories
WHERE category_name = 'Beverages';

SELECT AVG(unit_price) FROM products
WHERE category_id = 1;

-- 1997-ci ildə verilmiş sifarişlərin sayını hesabla. 
SELECT COUNT(*) AS sifaris_sayi FROM orders
WHERE order_date BETWEEN '1997-01-01' AND '1997-12-31';

-- Fransa ya da İtaliyadan olan müştəriləri gətir. 
SELECT company_name, city, country FROM customers
WHERE country IN ('France', 'Italy')
ORDER BY country;

-- Hər ölkədəki müştəri sayını hesabla
SELECT country, COUNT(*) AS musteri FROM customers
GROUP BY country
ORDER BY musteri DESC;

-- Hissə 4
-- Hər kateqoriyada neçə məhsul var? 
SELECT category_name, COUNT(*) AS mehsul_sayi FROM products
JOIN categories USING (category_id)
GROUP BY category_name
ORDER BY mehsul_sayi DESC;

-- Hər müştərinin neçə sifarişi var — azalan sıra ilə sırala. 
SELECT customer_id, company_name, COUNT(order_id) AS sifaris_sayi FROM customers
LEFT JOIN orders USING (customer_id)
GROUP BY customer_id, company_name
ORDER BY sifaris_sayi DESC;

-- Ən çox sifariş verən ilk 5 müştəri kimdir? 
SELECT customer_id, company_name, COUNT(order_id) AS sifaris_sayi FROM customers
JOIN orders USING (customer_id)
GROUP BY customer_id, company_name
ORDER BY sifaris_sayi DESC
LIMIT 5;

-- Hər ölkənin ümumi sifariş sayı. 
SELECT country, COUNT(order_id) AS sifaris_sayi
FROM customers
JOIN orders USING (customer_id)
GROUP BY country
ORDER BY sifaris_sayi DESC;


-- Ortalama sifariş dəyərindən yuxarı olan sifarişlər.
SELECT ROUND(AVG(sifaris_deyeri), 2) AS ortalama_deyer
FROM (
    SELECT SUM(unit_price * quantity * (1 - discount)) AS sifaris_deyeri
    FROM order_details
    GROUP BY order_id
);

WITH sifaris_deyerleri AS (
    SELECT order_id,
           SUM(unit_price * quantity * (1 - discount)) AS sifaris_deyeri FROM order_details
    GROUP BY order_id
)
SELECT order_id,
       company_name,

       ROUND(sifaris_deyeri, 2) AS sifaris_deyeri FROM sifaris_deyerleri
JOIN orders USING (order_id)
JOIN customers USING (customer_id)
WHERE sifaris_deyeri > (SELECT AVG(sifaris_deyeri) FROM sifaris_deyerleri)
ORDER BY sifaris_deyeri DESC;

