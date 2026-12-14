-- 1. Фільтрація та сортування
SELECT title, price, stock_qty
FROM bookstore_lab4.books
WHERE price >= 350
ORDER BY price DESC;

-- 2. JOIN авторів і категорій
SELECT b.title, a.last_name, c.name AS category, b.price
FROM bookstore_lab4.books b
JOIN bookstore_lab4.authors a ON b.author_id = a.author_id
JOIN bookstore_lab4.categories c ON b.category_id = c.category_id;

-- 3. Агрегація по категоріях
SELECT c.name, COUNT(b.book_id) AS books_cnt, AVG(b.price)::NUMERIC(10,2) AS avg_price
FROM bookstore_lab4.categories c
LEFT JOIN bookstore_lab4.books b ON c.category_id = b.category_id
GROUP BY c.category_id, c.name;

-- 4. Підзапит
SELECT title, price
FROM bookstore_lab4.books
WHERE price > (SELECT AVG(price) FROM bookstore_lab4.books)
ORDER BY price DESC;

-- 5. Сума замовлень по клієнтах (без скасованих)
SELECT cu.full_name, SUM(o.quantity * b.price) AS total_spent
FROM bookstore_lab4.customers cu
JOIN bookstore_lab4.orders o ON cu.customer_id = o.customer_id
JOIN bookstore_lab4.books b ON o.book_id = b.book_id
WHERE o.status <> 'cancelled'
GROUP BY cu.customer_id, cu.full_name
ORDER BY total_spent DESC;