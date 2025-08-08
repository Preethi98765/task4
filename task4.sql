CREATE TABLE Author (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Genre (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE Book (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT,
    genre_id INT,
    FOREIGN KEY (author_id) REFERENCES Author(author_id),
    FOREIGN KEY (genre_id) REFERENCES Genre(genre_id)
);

CREATE TABLE Member (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    join_date DATE
);

CREATE TABLE Borrow (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    member_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id),
    FOREIGN KEY (member_id) REFERENCES Member(member_id)
);

INSERT INTO Author (name) VALUES 
('J.K. Rowling'),
('George Orwell'),
('Dan Brown');

INSERT INTO Genre (name) VALUES 
('Fantasy'),
('Thriller'),
('Science Fiction');

INSERT INTO Book (title, author_id, genre_id) VALUES 
('Harry Potter', 1, 1),
('1984', 2, 3),
('The Da Vinci Code', 3, 2),
('Animal Farm', 2, 3),
('Inferno', 3, 2);

INSERT INTO Member (name, join_date) VALUES 
('Preethi', '2025-08-01'),
('Arun', '2025-08-02'),
('Meena', '2025-08-03');

INSERT INTO Borrow (book_id, member_id, borrow_date, return_date) VALUES 
(1, 1, '2025-08-03', '2025-08-10'),
(2, 2, '2025-08-04', '2025-08-11'),
(3, 3, '2025-08-05', NULL),
(1, 2, '2025-08-06', NULL),
(4, 1, '2025-08-07', NULL),
(5, 3, '2025-08-08', NULL),
(3, 1, '2025-08-09', NULL);

-- 1. Count how many times each book was borrowed
SELECT book_id, COUNT(*) AS borrow_count
FROM Borrow
GROUP BY book_id;

-- 2. Count how many books each member borrowed
SELECT member_id, COUNT(*) AS total_borrowed
FROM Borrow
GROUP BY member_id;

-- 3. Total books borrowed per author
SELECT a.name AS author_name, COUNT(*) AS total_borrows
FROM Author a
JOIN Book b ON a.author_id = b.author_id
JOIN Borrow bo ON b.book_id = bo.book_id
GROUP BY a.author_id;

-- 4. Books borrowed more than once
SELECT book_id, COUNT(*) AS times_borrowed
FROM Borrow
GROUP BY book_id
HAVING COUNT(*) > 1;

-- 5. Members who borrowed more than 2 books
SELECT member_id, COUNT(*) AS books_taken
FROM Borrow
GROUP BY member_id
HAVING COUNT(*) > 2;

-- 6. Average borrows per member
SELECT AVG(book_count) AS avg_borrows
FROM (
    SELECT COUNT(*) AS book_count
    FROM Borrow
    GROUP BY member_id
) AS sub;

-- 7. Round average borrow count to 2 decimal places
SELECT ROUND(AVG(book_count), 2) AS rounded_avg
FROM (
    SELECT COUNT(*) AS book_count
    FROM Borrow
    GROUP BY member_id
) AS sub;

-- 8. Borrow count per genre
SELECT g.name AS genre, COUNT(*) AS borrow_count
FROM Borrow bo
JOIN Book b ON bo.book_id = b.book_id
JOIN Genre g ON b.genre_id = g.genre_id
GROUP BY g.genre_id;
