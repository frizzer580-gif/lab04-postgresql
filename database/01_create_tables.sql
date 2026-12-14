CREATE SCHEMA IF NOT EXISTS bookstore_lab4;

CREATE TABLE bookstore_lab4.authors (
    author_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE bookstore_lab4.categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(80) UNIQUE NOT NULL
);

CREATE TABLE bookstore_lab4.books (
    book_id SERIAL PRIMARY KEY,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200) NOT NULL,
    author_id INT NOT NULL REFERENCES bookstore_lab4.authors(author_id) ON DELETE RESTRICT,
    category_id INT NOT NULL REFERENCES bookstore_lab4.categories(category_id) ON DELETE RESTRICT,
    publication_year INT NOT NULL CHECK (publication_year BETWEEN 1450 AND 2026),
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    stock_qty INT NOT NULL DEFAULT 0 CHECK (stock_qty >= 0)
);

CREATE TABLE bookstore_lab4.customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    city VARCHAR(80) NOT NULL
);

CREATE TABLE bookstore_lab4.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES bookstore_lab4.customers(customer_id) ON DELETE RESTRICT,
    book_id INT NOT NULL REFERENCES bookstore_lab4.books(book_id) ON DELETE RESTRICT,
    quantity INT NOT NULL CHECK (quantity > 0),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'new' CHECK (status IN ('new', 'paid', 'shipped', 'cancelled'))
);

CREATE INDEX idx_bookstore_books_author_id ON bookstore_lab4.books(author_id);
CREATE INDEX idx_bookstore_books_category_id ON bookstore_lab4.books(category_id);
CREATE INDEX idx_bookstore_orders_customer_id ON bookstore_lab4.orders(customer_id);
CREATE INDEX idx_bookstore_orders_book_id ON bookstore_lab4.orders(book_id);