# Лабораторна робота 04: Розробка реляційної бази даних з простою інтеграцією

- **Студент:** Березовий Арсеній
- **Група:** ІПЗ-31
- **Середовище:** Supabase (PostgreSQL)
- **Схема / База даних:** `bookstore_lab4` (книжковий магазин)
- **Обраний рівень складності:** Рівень 1

## 1. Концептуальна модель та нормалізація (3НФ)

### 1.1. ER-діаграма
Спроектовано 5 нормалізованих сутностей (`authors`, `categories`, `books`, `customers`, `orders`) із первинними/зовнішніми ключами (`ON DELETE RESTRICT`), обмеженнями `UNIQUE`/`CHECK` та індексами. Окрему схему `bookstore_lab4` використано через ліміт безкоштовних проєктів у Supabase.
![ER-діаграма](screenshots/06_er_diagram.png)

## 2. Створення схеми та таблиць

### 2.1. Перевірка таблиць у схемі `bookstore_lab4`
```sql
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'bookstore_lab4'
ORDER BY table_name;
```
![Список таблиць](screenshots/01_schema_tables.png)

## 3. Наповнення тестовими даними

### 3.1. Контроль кількості записів (10+ на таблицю)
```sql
SELECT 'authors' AS tbl, COUNT(*) AS cnt FROM bookstore_lab4.authors
UNION ALL SELECT 'categories', COUNT(*) FROM bookstore_lab4.categories
UNION ALL SELECT 'books', COUNT(*) FROM bookstore_lab4.books
UNION ALL SELECT 'customers', COUNT(*) FROM bookstore_lab4.customers
UNION ALL SELECT 'orders', COUNT(*) FROM bookstore_lab4.orders;
```
![Тестові дані](screenshots/02_seed_data.png)

## 4. SQL-запити

### 4.1. Фільтрація, сортування та JOIN
```sql
SELECT title, price, stock_qty
FROM bookstore_lab4.books
WHERE price >= 350
ORDER BY price DESC;

SELECT b.title, a.last_name, c.name AS category, b.price
FROM bookstore_lab4.books b
JOIN bookstore_lab4.authors a ON b.author_id = a.author_id
JOIN bookstore_lab4.categories c ON b.category_id = c.category_id;
```
![Фільтрація та JOIN](screenshots/03_query_filter_join.png)

### 4.2. Агрегація, підзапит та суми замовлень
```sql
SELECT c.name, COUNT(b.book_id) AS books_cnt, AVG(b.price)::NUMERIC(10,2) AS avg_price
FROM bookstore_lab4.categories c
LEFT JOIN bookstore_lab4.books b ON c.category_id = b.category_id
GROUP BY c.category_id, c.name;

SELECT title, price
FROM bookstore_lab4.books
WHERE price > (SELECT AVG(price) FROM bookstore_lab4.books)
ORDER BY price DESC;

SELECT cu.full_name, SUM(o.quantity * b.price) AS total_spent
FROM bookstore_lab4.customers cu
JOIN bookstore_lab4.orders o ON cu.customer_id = o.customer_id
JOIN bookstore_lab4.books b ON o.book_id = b.book_id
WHERE o.status <> 'cancelled'
GROUP BY cu.customer_id, cu.full_name
ORDER BY total_spent DESC;
```
![Агрегація, підзапит та суми замовлень](screenshots/04_query_agg_subquery.png)

## 5. Консольний CRUD-застосунок (Python, `psycopg2-binary`)

### 5.1. Читання та створення (`console_app/main.py`)
```text
1-List  2-Add  3-Update price  4-Delete  0-Exit
```
![CRUD: читання та створення](screenshots/05a_crud_read_create.png)

### 5.2. Оновлення та видалення
![CRUD: оновлення та видалення](screenshots/05b_crud_update_delete.png)

## 6. Висновки
Спроєктовано та реалізовано схему `bookstore_lab4` у 3НФ у Supabase PostgreSQL, заповнено тестовими даними, виконано 5 аналітичних SQL-запитів, побудовано ER-діаграму та перевірено консольний CRUD-клієнт на Python з параметризованими запитами й підключенням через змінні середовища.