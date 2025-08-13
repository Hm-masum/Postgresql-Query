-- create tables for a bookstore database
CREATE TABLE books(
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INTEGER NOT NULL,
    published_year INTEGER NOT NULL
);

CREATE TABLE customers(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE orders(
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    book_id INTEGER NOT NULL REFERENCES books(id),
    quantity INTEGER NOT NULL CHECK (quantity>0),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert data into tables
INSERT INTO books (title, author, price, stock, published_year) VALUES 
    ('The Great Gatsby', 'F Scott', 10.50, 10, '2000'),
    ('To Kill a Mockingbird', 'Harper Lee',  15.50, 5, '2001'),
    ('1984', 'George Orwell', 8.99, 2, '2002'),
    ('Pride and Prejudice', 'Jane Austen',  20.50, 5, '2003'),
    ('The Catcher in the Rye', 'J Salinger',  25.50, 5, '2005'),
    ('The Hobbit', 'J Tolkien', 12.99, 5, '2006'),
    ('Fahrenheit 451', 'Ray Bradbury', 30.50, 5, '2007'),
    ('Brave New World', 'Aldous Huxley',  10.50, 5, '2008'),
    ('The Alchemist', 'Paulo Coelho', 10.50, 5, '2009'),
    ('The Da Vinci Code', 'Dan Brown',  10.50, 5, '2010'),
    ('The Catch-22', 'Joseph Heller',  10.50, 5, '1995'),
    ('The Lord of the Rings', 'J Tolkien',  10.50, 5, '1996'),
    ('Harry Potter', 'J K Rowling',  10.50, 5, '1997'),
    ('The Chronicles', 'C Lewis',  10.50, 5, '1998'),
    ('The Hitchhiker', 'Douglas Adams',  10.50, 5, '1999');

INSERT INTO customers (name, email,joined_date) VALUES 
    ('Alice Johnson', 'alice@gmail.com', '2022-01-10'),
    ('Bob Smith', 'bob@gmail.com', '2021-05-22'),
    ('Charlie Brown', 'charlieb@gmail.com', '2020-11-15'),
    ('David Wilson', 'davidb@gmail.com', '2019-08-03'),
    ('Eva Green', 'evab@gmail.com', '2023-02-18');

INSERT INTO orders (customer_id, book_id, quantity, order_date) VALUES
    (1, 2, 1, '2024-03-10'),
    (2, 1, 1, '2024-02-20'),
    (1, 3, 2, '2024-03-05');

-- Find books that are out of stock.
SELECT * FROM books WHERE stock = 0;

-- Retrieve the most expensive book in the store.
SELECT * FROM books ORDER BY price DESC LIMIT 1;

-- Find the total number of orders placed by each customer.
SELECT customers.name, COUNT(orders.id) FROM customers LEFT JOIN orders ON customers.id = orders.customer_id GROUP BY customers.name;

-- Calculate the total revenue generated from book sales.
SELECT SUM(books.price * orders.quantity) FROM orders JOIN books ON orders.book_id = books.id;

-- List all customers who have placed more than one order.
SELECT customers.name, COUNT(orders.id) FROM customers JOIN orders ON customers.id = orders.customer_id GROUP BY customers.id HAVING COUNT(orders.id)>1;

-- Find the average price of books in the store.
SELECT AVG(price) as avg_book_price FROM books

-- Increase the price of all books published before 2000 by 10%.
UPDATE books SET price = price * 1.1 WHERE published_year < 2000;

-- Delete customers who haven't placed any orders.
DELETE FROM customers WHERE id NOT IN(SELECT COUNT(*) FROM orders GROUP BY customer_id);

