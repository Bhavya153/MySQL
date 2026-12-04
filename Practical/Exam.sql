CREATE DATABASE LibraryDB;
USE LibraryDB;
-- --------------------------

CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY ,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);

INSERT INTO Authors (name, email)
VALUES
('R.K. Sharma', 'sharma@gmail.com'),
('Chetan Bhagat', 'chetan@gmail.com'),
('A.P.J. Abdul Kalam', 'apj@gmail.com'),
('J.K. Rowling', 'jk@gmail.com'),
('Stephen Hawking', 'stephen@gmail.com');

-- -------------------------------------------------------------------

CREATE TABLE Books (
    book_id INT  AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_id INT,
    category VARCHAR(100),
    isbn VARCHAR(20) UNIQUE,
    published_date DATE,
    price DECIMAL(10,2),
    available_copies INT DEFAULT 0,

    FOREIGN KEY (author_id)
    REFERENCES Authors(author_id)
);

INSERT INTO Books
(title, author_id, category, isbn, published_date, price, available_copies)
VALUES
('Science World', 1, 'Science', 'ISBN001', '2018-05-10', 450, 5),
('Five Point Someone', 2, 'Fiction', 'ISBN002', '2004-06-01', 350, 3),
('Wings of Fire', 3, 'Biography', 'ISBN003', '1999-01-01', 500, 4),
('Harry Potter', 4, 'Fantasy', 'ISBN004', '2021-07-15', 800, 6),
('Brief History of Time', 5, 'Science', 'ISBN005', '1988-04-01', 600, 2);

UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 1
AND available_copies > 0;

UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 1;

DELETE FROM Members
WHERE member_id NOT IN (
    SELECT member_id
    FROM Transactions
    WHERE borrow_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

SELECT *
FROM Books
WHERE available_copies > 0;

-- --------------------------------------------------------

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone_number VARCHAR(15),
    membership_date DATE
);

INSERT INTO Members
(name, email, phone_number, membership_date)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210', '2021-05-10'),
('Priya', 'priya@gmail.com', '9876543211', '2022-06-15'),
('Amit', 'amit@gmail.com', '9876543212', '2023-02-20'),
('Neha', NULL, '9876543213', '2024-01-10'),
('Karan', 'karan@gmail.com', '9876543214', '2020-03-05');

-- -----------------------------------------------------------------

CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY ,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    fine_amount DECIMAL(10,2) DEFAULT 0,

    FOREIGN KEY (member_id)
    REFERENCES Members(member_id),

    FOREIGN KEY (book_id)
    REFERENCES Books(book_id)
);

INSERT INTO Transactions
(member_id, book_id, borrow_date, return_date, fine_amount)
VALUES
(1, 1, '2025-01-10', '2025-01-20', 0),
(1, 2, '2025-02-10', '2025-02-25', 50),
(2, 3, '2025-03-05', '2025-03-15', 0),
(2, 1, '2025-04-10', NULL, 0),
(3, 4, '2025-05-01', '2025-05-20', 100),
(1, 5, '2025-06-10', '2025-06-25', 50);

-- -----------------------------------------------------

SELECT *
FROM Books
WHERE published_date > '2015-12-31';

SELECT *
FROM Books
ORDER BY price DESC
LIMIT 5;

SELECT *
FROM Members
WHERE membership_date < '2022-01-01';

SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category
HAVING COUNT(*) > 1;

-- -----------------------------------

SELECT *
FROM Books
WHERE category = 'Science'
AND price < 500;
 
SELECT *
FROM Books
WHERE NOT available_copies > 0;

SELECT m.member_id, m.name
FROM Members m
WHERE m.membership_date > '2020-12-31'
OR m.member_id IN (
    SELECT member_id
    FROM Transactions
    GROUP BY member_id
    HAVING COUNT(*) > 3
);

-- --------------------------------------------

SELECT *
FROM Books
ORDER BY title ASC;

SELECT m.member_id, m.name,
COUNT(t.transaction_id) AS total_borrowed
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id
GROUP BY m.member_id, m.name;

SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;

-- -----------------------------------------------

SELECT category, SUM(available_copies) AS total_copies
FROM Books
GROUP BY category;

SELECT AVG(price) AS average_price
FROM Books;

SELECT b.book_id, b.title,
COUNT(t.transaction_id) AS borrow_count
FROM Books b
JOIN Transactions t
ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 1;

SELECT SUM(fine_amount) AS total_fines
FROM Transactions;

SELECT
MAX(price) AS maximum_price,
MIN(price) AS minimum_price
FROM Books;

SELECT COUNT(*) AS total_books
FROM Books;

-- ----------------------------------------------------

SELECT
b.book_id,
b.title,
a.name AS author_name,
b.category,
b.price
FROM Books b
INNER JOIN Authors a
ON b.author_id = a.author_id;

SELECT
m.member_id,
m.name,
t.book_id,
t.borrow_date
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id;

SELECT
b.book_id,
b.title
FROM Transactions t
RIGHT JOIN Books b
ON t.book_id = b.book_id
WHERE t.transaction_id IS NULL;

SELECT
m.member_id,
m.name
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id
WHERE t.transaction_id IS NULL

UNION

SELECT
m.member_id,
m.name
FROM Members m
WHERE m.member_id NOT IN (
    SELECT member_id
    FROM Transactions
);

-- -----------------------------------------

SELECT *
FROM Books
WHERE book_id IN (
    SELECT book_id
    FROM Transactions
    WHERE member_id IN (
        SELECT member_id
        FROM Members
        WHERE membership_date > '2022-12-31'
    )
);

SELECT *
FROM Books
WHERE book_id = (
    SELECT book_id
    FROM Transactions
    GROUP BY book_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

SELECT *
FROM Members
WHERE member_id NOT IN (
    SELECT member_id
    FROM Transactions
);

-- ----------------------------------------

SELECT
YEAR(published_date) AS publication_year,
COUNT(*) AS total_books
FROM Books
GROUP BY YEAR(published_date)
ORDER BY publication_year;

SELECT
transaction_id,
borrow_date,
return_date,
DATEDIFF(return_date, borrow_date) AS total_days
FROM Transactions
WHERE return_date IS NOT NULL;

SELECT
transaction_id,
borrow_date,
return_date,
GREATEST(
    DATEDIFF(return_date, borrow_date) - 14,
    0
) AS late_days,

GREATEST(
    DATEDIFF(return_date, borrow_date) - 14,
    0
) * 5 AS calculated_fine

FROM Transactions
WHERE return_date IS NOT NULL;


SELECT
transaction_id,
DATE_FORMAT(borrow_date, '%d-%m-%Y') AS formatted_date
FROM Transactions;


-- -----------------------------------------------------

SELECT UPPER(title) AS uppercase_title
FROM Books;

SELECT TRIM(name) AS author_name
FROM Authors;

SELECT
member_id,
name,
COALESCE(email, 'Not Provided') AS email
FROM Members;

-- ----------------------------------------------------

SELECT
b.book_id,
b.title,
COUNT(t.transaction_id) AS total_borrowed,

RANK() OVER (
    ORDER BY COUNT(t.transaction_id) DESC
) AS book_rank

FROM Books b
LEFT JOIN Transactions t
ON b.book_id = t.book_id
GROUP BY b.book_id, b.title;

SELECT
member_id,
transaction_id,
borrow_date,

COUNT(*) OVER (
    PARTITION BY member_id
    ORDER BY borrow_date, transaction_id
    ROWS BETWEEN UNBOUNDED PRECEDING
    AND CURRENT ROW
) AS cumulative_borrowed

FROM Transactions;

WITH MonthlyBorrowing AS (
    SELECT
        DATE_FORMAT(borrow_date, '%Y-%m-01') AS borrow_month,
        COUNT(*) AS total_borrowed
    FROM Transactions
    WHERE borrow_date >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
    GROUP BY DATE_FORMAT(borrow_date, '%Y-%m-01')
)

SELECT
borrow_month,
total_borrowed,

AVG(total_borrowed) OVER (
    ORDER BY borrow_month
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
) AS moving_average

FROM MonthlyBorrowing;

-- ---------------------------------------------------

SELECT
m.member_id,
m.name,

CASE
    WHEN EXISTS (
        SELECT 1
        FROM Transactions t
        WHERE t.member_id = m.member_id
        AND t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
    )
    THEN 'Active'

    ELSE 'Inactive'
END AS Membership_Status

FROM Members m;

SELECT
book_id,
title,
published_date,

CASE
    WHEN YEAR(published_date) > 2020
        THEN 'New Arrival'

    WHEN YEAR(published_date) < 2000
        THEN 'Classic'

    ELSE 'Regular'
END AS book_status

FROM Books;
