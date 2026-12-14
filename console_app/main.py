import os
import psycopg2


def get_conn():
    return psycopg2.connect(
        host=os.getenv("DB_HOST", "localhost"),
        port=int(os.getenv("DB_PORT", "5432")),
        dbname=os.getenv("DB_NAME", "postgres"),
        user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD", ""),
        sslmode=os.getenv("DB_SSLMODE", "require"),
        options="-c search_path=bookstore_lab4",
    )


def list_books():
    with get_conn() as conn, conn.cursor() as cur:
        cur.execute("""
            SELECT b.book_id, b.title, a.last_name, b.price, b.stock_qty
            FROM bookstore_lab4.books b
            JOIN bookstore_lab4.authors a ON b.author_id = a.author_id
            ORDER BY b.book_id
        """)
        for row in cur.fetchall():
            print(row)


def add_book(isbn, title, author_id, category_id, year, price, stock_qty):
    with get_conn() as conn, conn.cursor() as cur:
        cur.execute("""
            INSERT INTO bookstore_lab4.books
                (isbn, title, author_id, category_id, publication_year, price, stock_qty)
            VALUES (%s, %s, %s, %s, %s, %s, %s)
            RETURNING book_id
        """, (isbn, title, author_id, category_id, year, price, stock_qty))
        print("Created book_id:", cur.fetchone()[0])


def update_price(book_id, price):
    with get_conn() as conn, conn.cursor() as cur:
        cur.execute("""
            UPDATE bookstore_lab4.books
            SET price = %s
            WHERE book_id = %s
            RETURNING book_id, title, price
        """, (price, book_id))
        print("Updated:", cur.fetchone())


def delete_book(book_id):
    with get_conn() as conn, conn.cursor() as cur:
        cur.execute("""
            DELETE FROM bookstore_lab4.books
            WHERE book_id = %s
            RETURNING book_id
        """, (book_id,))
        print("Deleted:", cur.fetchone())


if __name__ == "__main__":
    while True:
        print("\n1-List  2-Add  3-Update price  4-Delete  0-Exit")
        ch = input("> ").strip()
        if ch == "1":
            list_books()
        elif ch == "2":
            add_book(
                input("ISBN: "), input("Title: "), int(input("Author ID: ")),
                int(input("Category ID: ")), int(input("Year: ")),
                float(input("Price: ")), int(input("Stock: ")),
            )
        elif ch == "3":
            update_price(int(input("Book ID: ")), float(input("New price: ")))
        elif ch == "4":
            delete_book(int(input("Book ID: ")))
        elif ch == "0":
            break