CREATE DATABASE LibraryDB;
GO

USE LibraryDB;
GO

CREATE TABLE dbo.Authors (
    AuthorId   INT IDENTITY(1,1) PRIMARY KEY,
    AuthorName VARCHAR(100) NOT NULL,
    Country    VARCHAR(50) NOT NULL
);

SELECT * FROM dbo.Authors;

CREATE TABLE dbo.Books (
    BookId          INT IDENTITY(1,1) PRIMARY KEY,
    BookTitle       VARCHAR(150) NOT NULL,
    AuthorId        INT NOT NULL REFERENCES dbo.Authors(AuthorId),
    Category        VARCHAR(50) NOT NULL,
    Price           DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    AvailableCopies INT NOT NULL CHECK (AvailableCopies >= 0)
);

SELECT * FROM dbo.Books;

CREATE TABLE dbo.Members (
    MemberId    INT IDENTITY(1,1) PRIMARY KEY,
    MemberName  VARCHAR(100) NOT NULL,
    Email       VARCHAR(100) NOT NULL UNIQUE,
    City        VARCHAR(50) NOT NULL,
    JoiningDate DATE DEFAULT GETDATE(),
    IsActive    BIT DEFAULT 1
);

SELECT * FROM dbo.Members;

CREATE TABLE dbo.Borrowings (
    BorrowId   INT IDENTITY(1,1) PRIMARY KEY,
    MemberId   INT NOT NULL REFERENCES dbo.Members(MemberId),
    BookId     INT NOT NULL REFERENCES dbo.Books(BookId),
    BorrowDate DATE NOT NULL,
    DueDate    DATE NOT NULL,
    ReturnDate DATE NULL,
    FineAmount DECIMAL(10,2) DEFAULT 0 CHECK (FineAmount >= 0)
);

SELECT * FROM dbo.Borrowings;

INSERT INTO Authors (AuthorName, Country) VALUES
    ('James Clear', 'USA'), ('Robert Martin', 'USA'),
    ('A P J Abdul Kalam', 'India'), ('J K Rowling', 'UK'),
    ('Morgan Housel', 'USA'), ('Chetan Bhagat', 'India'),
    ('Paulo Coelho', 'Brazil'), ('George Orwell', 'UK');

SELECT * FROM dbo.Authors;

INSERT INTO Books (BookTitle, AuthorId, Category, Price, AvailableCopies) VALUES
    ('Atomic Habits', 1, 'Self Help', 550, 10),
    ('Clean Code', 2, 'Programming', 850, 5),
    ('Clean Architecture', 2, 'Programming', 950, 3),
    ('Wings of Fire', 3, 'Biography', 350, 12),
    ('Ignited Minds', 3, 'Motivation', 300, 8),
    ('Harry Potter 1', 4, 'Fiction', 650, 6),
    ('Harry Potter 2', 4, 'Fiction', 700, 4),
    ('Psychology of Money', 5, 'Finance', 450, 15),
    ('Five Point Someone', 6, 'Fiction', 250, 7),
    ('Two States', 6, 'Fiction', 300, 0),
    ('The Alchemist', 7, 'Fiction', 400, 9),
    ('The Pilgrimage', 7, 'Fiction', 500, 2);

SELECT * FROM dbo.Books;

INSERT INTO Members (MemberName, Email, City, JoiningDate) VALUES
    ('Rahul', 'rahul@example.com', 'Hyderabad', '2025-01-10'),
    ('Ayesha', 'ayesha@example.com', 'Chennai', '2025-02-15'),
    ('Vikram', 'vikram@example.com', 'Mumbai', '2025-03-20'),
    ('Sneha', 'sneha@example.com', 'Hyderabad', '2025-04-12'),
    ('Arjun', 'arjun@example.com', 'Bangalore', '2025-05-18'),
    ('Fatima', 'fatima@example.com', 'Pune', '2025-06-25'),
    ('Kiran', 'kiran@example.com', 'Hyderabad', '2025-07-14'),
    ('Divya', 'divya@example.com', 'Chennai', '2025-08-30'),
    ('Imran', 'imran@example.com', 'Mumbai', '2025-09-11'),
    ('Neha', 'neha@example.com', 'Delhi', '2025-10-22');

SELECT * FROM dbo.Members;

INSERT INTO Borrowings (MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount)
VALUES
    (1, 1, '2026-01-01', '2026-01-15', '2026-01-14', 0),
    (2, 2, '2026-01-03', '2026-01-17', '2026-01-20', 30),
    (3, 4, '2026-01-05', '2026-01-19', NULL, 0),
    (4, 3, '2026-01-07', '2026-01-21', '2026-01-25', 40),
    (1, 5, '2026-02-01', '2026-02-15', '2026-02-12', 0),
    (5, 6, '2026-02-03', '2026-02-17', NULL, 0),
    (6, 7, '2026-02-05', '2026-02-19', '2026-02-22', 30),
    (7, 8, '2026-02-07', '2026-02-21', '2026-02-20', 0),
    (2, 1, '2026-03-01', '2026-03-15', NULL, 0),
    (3, 9, '2026-03-03', '2026-03-17', '2026-03-20', 30),
    (4, 2, '2026-03-05', '2026-03-19', NULL, 0),
    (8, 4, '2026-03-07', '2026-03-21', '2026-03-21', 0),
    (1, 8, '2026-04-01', '2026-04-15', '2026-04-20', 50),
    (5, 3, '2026-04-03', '2026-04-17', NULL, 0),
    (6, 11, '2026-04-05', '2026-04-19', '2026-04-18', 0);

SELECT * FROM dbo.Borrowings;

SELECT COUNT(*) FROM dbo.Authors;

SELECT COUNT(*) FROM dbo.Books;

SELECT COUNT(*) FROM dbo.Members;

SELECT COUNT(*) FROM dbo.Borrowings;

SELECT COUNT(*)
FROM dbo.Borrowings
WHERE ReturnDate IS NULL;

SELECT COUNT(*)
FROM dbo.Members
WHERE MemberId NOT IN (SELECT MemberId FROM dbo.Borrowings);

SELECT COUNT(*)
FROM dbo.Books
WHERE BookId NOT IN (SELECT BookId FROM dbo.Borrowings);

SELECT COUNT(*)
FROM dbo.Authors
WHERE AuthorId NOT IN (SELECT AuthorId FROM dbo.Books);

SELECT SUM(FineAmount) FROM dbo.Borrowings;

SELECT COUNT(*)
FROM dbo.Members CROSS JOIN dbo.Books;

SELECT COUNT(DISTINCT Category) FROM dbo.Books;

SELECT * FROM dbo.Authors;

SELECT BookTitle, Price FROM dbo.Books;

SELECT * FROM dbo.Books
WHERE Category = 'Fiction';

SELECT * FROM dbo.Books
WHERE Price > 500;

SELECT * FROM dbo.Books
WHERE Price BETWEEN 300 AND 700;

SELECT * FROM dbo.Members
WHERE City = 'Hyderabad';

SELECT * FROM dbo.Members
WHERE City IN ('Hyderabad', 'Chennai');

SELECT * FROM dbo.Members
WHERE MemberName LIKE 'A%';

SELECT * FROM dbo.Books
WHERE BookTitle LIKE '%Clean%';

SELECT * FROM dbo.Books
WHERE AvailableCopies < 5;

SELECT * FROM dbo.Books
WHERE AvailableCopies = 0;

SELECT TOP 5 * FROM dbo.Books
ORDER BY Price DESC;

SELECT DISTINCT Category FROM dbo.Books;

SELECT * FROM dbo.Books
ORDER BY Price DESC;

SELECT * FROM dbo.Members
WHERE JoiningDate > '2025-06-01';

SELECT * FROM dbo.Borrowings
WHERE ReturnDate IS NULL;

SELECT * FROM dbo.Borrowings
WHERE FineAmount > 0;

SELECT b.BookTitle, r.BorrowDate
FROM dbo.Books b
JOIN dbo.Borrowings r ON b.BookId = r.BookId
WHERE r.BorrowDate BETWEEN '2026-02-01' AND '2026-02-28';

SELECT b.BookTitle, a.AuthorName
FROM dbo.Books b
INNER JOIN dbo.Authors a ON b.AuthorId = a.AuthorId;

SELECT b.BookTitle, a.AuthorName, a.Country
FROM dbo.Books b
INNER JOIN dbo.Authors a ON b.AuthorId = a.AuthorId;

SELECT m.MemberName, b.BookTitle
FROM dbo.Borrowings r
INNER JOIN dbo.Members m ON r.MemberId = m.MemberId
INNER JOIN dbo.Books b ON r.BookId = b.BookId;

SELECT m.MemberName, b.BookTitle, r.BorrowDate
FROM dbo.Borrowings r
INNER JOIN dbo.Members m ON r.MemberId = m.MemberId
INNER JOIN dbo.Books b ON r.BookId = b.BookId;

SELECT m.MemberName, b.BookTitle, r.FineAmount
FROM dbo.Borrowings r
INNER JOIN dbo.Members m ON r.MemberId = m.MemberId
INNER JOIN dbo.Books b ON r.BookId = b.BookId
WHERE r.FineAmount > 0;

SELECT DISTINCT b.BookTitle
FROM dbo.Borrowings r
INNER JOIN dbo.Members m ON r.MemberId = m.MemberId
INNER JOIN dbo.Books b ON r.BookId = b.BookId
WHERE m.City = 'Hyderabad';

SELECT b.BookTitle, m.MemberName
FROM dbo.Borrowings r
INNER JOIN dbo.Members m ON r.MemberId = m.MemberId
INNER JOIN dbo.Books b ON r.BookId = b.BookId
WHERE b.Category = 'Programming';

SELECT m.MemberName, b.BookTitle, a.AuthorName, r.BorrowDate
FROM dbo.Borrowings r
INNER JOIN dbo.Members m ON r.MemberId = m.MemberId
INNER JOIN dbo.Books b ON r.BookId = b.BookId
INNER JOIN dbo.Authors a ON b.AuthorId = a.AuthorId;

SELECT m.MemberId, m.MemberName, r.BorrowId, r.BookId,
       r.BorrowDate, r.DueDate, r.ReturnDate, r.FineAmount
FROM dbo.Members m
LEFT JOIN dbo.Borrowings r
    ON m.MemberId = r.MemberId;

SELECT m.MemberId, m.MemberName
FROM dbo.Members m
LEFT JOIN dbo.Borrowings r
    ON m.MemberId = r.MemberId
WHERE r.BorrowId IS NULL;

SELECT b.BookId, b.BookTitle, r.BorrowId, r.MemberId,
       r.BorrowDate, r.DueDate, r.ReturnDate, r.FineAmount
FROM dbo.Books b
LEFT JOIN dbo.Borrowings r
    ON b.BookId = r.BookId;

SELECT b.BookId, b.BookTitle
FROM dbo.Books b
LEFT JOIN dbo.Borrowings r
    ON b.BookId = r.BookId
WHERE r.BorrowId IS NULL;

SELECT a.AuthorId, a.AuthorName
FROM dbo.Authors a
LEFT JOIN dbo.Books b
    ON a.AuthorId = b.AuthorId
WHERE b.BookId IS NULL;

SELECT a.AuthorId, a.AuthorName, b.BookId, b.BookTitle
FROM dbo.Books b
RIGHT JOIN dbo.Authors a
    ON b.AuthorId = a.AuthorId;

SELECT m.MemberId, m.MemberName, r.BorrowId, r.BookId,
       r.BorrowDate, r.DueDate, r.ReturnDate, r.FineAmount
FROM dbo.Borrowings r
RIGHT JOIN dbo.Members m
    ON r.MemberId = m.MemberId;

SELECT a.AuthorId, a.AuthorName, b.BookId, b.BookTitle
FROM dbo.Authors a
FULL OUTER JOIN dbo.Books b
    ON a.AuthorId = b.AuthorId;

SELECT a.AuthorId, a.AuthorName, b.BookId, b.BookTitle
FROM dbo.Authors a
FULL OUTER JOIN dbo.Books b
    ON a.AuthorId = b.AuthorId
WHERE a.AuthorId IS NULL OR b.BookId IS NULL;

SELECT m1.MemberName AS Member1, m2.MemberName AS Member2, m1.City
FROM dbo.Members m1
JOIN dbo.Members m2
    ON m1.City = m2.City
   AND m1.MemberId < m2.MemberId;

SELECT b1.BookTitle AS Book1, b2.BookTitle AS Book2, a.AuthorName
FROM dbo.Books b1
JOIN dbo.Books b2
    ON b1.AuthorId = b2.AuthorId
   AND b1.BookId < b2.BookId
JOIN dbo.Authors a
    ON b1.AuthorId = a.AuthorId;

SELECT m.MemberName, b.BookTitle
FROM dbo.Members m
CROSS JOIN dbo.Books b;

SELECT COUNT(*) AS TotalTitles
FROM dbo.Books;

SELECT SUM(AvailableCopies) AS TotalCopies
FROM dbo.Books;

SELECT MAX(Price) AS HighestPrice
FROM dbo.Books;

SELECT MIN(Price) AS LowestPrice
FROM dbo.Books;

SELECT AVG(Price) AS AveragePrice
FROM dbo.Books;

SELECT SUM(FineAmount) AS TotalFines
FROM dbo.Borrowings;

SELECT City, COUNT(*) AS MemberCount
FROM dbo.Members
GROUP BY City;

SELECT Category, COUNT(*) AS BookCount
FROM dbo.Books
GROUP BY Category;

SELECT Category, AVG(Price) AS AveragePrice
FROM dbo.Books
GROUP BY Category;

SELECT a.AuthorName, COUNT(b.BookId) AS BookCount
FROM dbo.Authors a
LEFT JOIN dbo.Books b
    ON a.AuthorId = b.AuthorId
GROUP BY a.AuthorId, a.AuthorName;

SELECT m.MemberName, COUNT(r.BorrowId) AS BorrowCount
FROM dbo.Members m
LEFT JOIN dbo.Borrowings r
    ON m.MemberId = r.MemberId
GROUP BY m.MemberId, m.MemberName;

SELECT m.MemberName, COUNT(*) AS BorrowCount
FROM dbo.Members m
JOIN dbo.Borrowings r
    ON m.MemberId = r.MemberId
GROUP BY m.MemberId, m.MemberName
HAVING COUNT(*) > 1;

SELECT Category, COUNT(*) AS BookCount
FROM dbo.Books
GROUP BY Category
HAVING COUNT(*) > 2;

SELECT m.MemberName, COALESCE(SUM(r.FineAmount), 0) AS TotalFine
FROM dbo.Members m
LEFT JOIN dbo.Borrowings r
    ON m.MemberId = r.MemberId
GROUP BY m.MemberId, m.MemberName;

SELECT TOP (1) WITH TIES b.BookTitle, COUNT(*) AS BorrowCount
FROM dbo.Books b
JOIN dbo.Borrowings r
    ON b.BookId = r.BookId
GROUP BY b.BookId, b.BookTitle
ORDER BY BorrowCount DESC;

SELECT SUM(Price * AvailableCopies) AS InventoryValue
FROM dbo.Books;

SELECT MAX(Price) AS SecondHighestPrice
FROM dbo.Books
WHERE Price < (SELECT MAX(Price) FROM dbo.Books);

SELECT BookTitle, Price
FROM dbo.Books
WHERE Price > (SELECT AVG(Price) FROM dbo.Books);

SELECT Category, BookTitle, Price
FROM dbo.Books b
WHERE Price = (
    SELECT MAX(Price)
    FROM dbo.Books
    WHERE Category = b.Category
);

SELECT m.MemberName, COUNT(DISTINCT b.Category) AS CategoryCount
FROM dbo.Members m
JOIN dbo.Borrowings r ON m.MemberId = r.MemberId
JOIN dbo.Books b ON r.BookId = b.BookId
GROUP BY m.MemberId, m.MemberName
HAVING COUNT(DISTINCT b.Category) > 1;

SELECT m.MemberName
FROM dbo.Members m
JOIN dbo.Borrowings r ON m.MemberId = r.MemberId
GROUP BY m.MemberId, m.MemberName
HAVING COALESCE(SUM(r.FineAmount), 0) = 0;

SELECT b.BookTitle, r.DueDate
FROM dbo.Books b
JOIN dbo.Borrowings r ON b.BookId = r.BookId
WHERE r.DueDate < '2026-12-29'
  AND (r.ReturnDate IS NULL OR r.ReturnDate > '2026-12-29');

SELECT b.BookTitle, r.DueDate,
       CASE WHEN r.DueDate < '2026-12-29'
            THEN DATEDIFF(DAY, r.DueDate, '2026-12-29') * 10
            ELSE 0 END AS PendingFine
FROM dbo.Books b
JOIN dbo.Borrowings r ON b.BookId = r.BookId
WHERE r.BorrowDate <= '2026-12-29'
  AND (r.ReturnDate IS NULL OR r.ReturnDate > '2026-12-29');

SELECT TOP (1) WITH TIES a.AuthorName, COUNT(*) AS BorrowCount
FROM dbo.Authors a
JOIN dbo.Books b ON a.AuthorId = b.AuthorId
JOIN dbo.Borrowings r ON b.BookId = r.BookId
GROUP BY a.AuthorId, a.AuthorName
ORDER BY BorrowCount DESC;

SELECT TOP 3 m.MemberId, m.MemberName,
       COUNT(r.BorrowId) AS BorrowCount,
       ROW_NUMBER() OVER (
           ORDER BY COUNT(r.BorrowId) DESC, m.MemberId ASC
       ) AS MemberRank
FROM dbo.Members m
LEFT JOIN dbo.Borrowings r ON m.MemberId = r.MemberId
GROUP BY m.MemberId, m.MemberName
ORDER BY MemberRank;

SELECT m.MemberName, m.City, b.BookTitle, a.AuthorName,
       r.BorrowDate, r.DueDate, r.ReturnDate, r.FineAmount,
       CASE
           WHEN r.ReturnDate <= '2026-12-29' AND r.ReturnDate <= r.DueDate
               THEN 'Returned on Time'
           WHEN r.ReturnDate <= '2026-12-29' THEN 'Returned Late'
           WHEN r.DueDate < '2026-12-29' THEN 'Overdue'
           ELSE 'Currently Borrowed'
       END AS BorrowStatus
FROM dbo.Borrowings r
JOIN dbo.Members m ON r.MemberId = m.MemberId
JOIN dbo.Books b ON r.BookId = b.BookId
JOIN dbo.Authors a ON b.AuthorId = a.AuthorId;

SELECT m.MemberName, m.City, b.BookTitle, a.AuthorName,
       r.BorrowDate, r.DueDate, r.ReturnDate, r.FineAmount,
       CASE
           WHEN r.ReturnDate <= '2026-12-29' AND r.ReturnDate <= r.DueDate
               THEN 'Returned on Time'
           WHEN r.ReturnDate <= '2026-12-29' THEN 'Returned Late'
           WHEN r.DueDate < '2026-12-29' THEN 'Overdue'
           ELSE 'Currently Borrowed'
       END AS BorrowStatus
FROM dbo.Borrowings r
JOIN dbo.Members m ON r.MemberId = m.MemberId
JOIN dbo.Books b ON r.BookId = b.BookId
JOIN dbo.Authors a ON b.AuthorId = a.AuthorId
WHERE r.BorrowDate <= '2026-12-29'
ORDER BY r.BorrowId;

INSERT INTO dbo.Authors (AuthorName, Country)
VALUES ('Robin Sharma', 'Canada');

INSERT INTO dbo.Books (BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('The 5 AM Club',
 (SELECT AuthorId FROM dbo.Authors WHERE AuthorName = 'Robin Sharma'),
 'Self Help', 600, 10),
('The Monk Who Sold His Ferrari',
 (SELECT AuthorId FROM dbo.Authors WHERE AuthorName = 'Robin Sharma'),
 'Self Help', 450, 8);

INSERT INTO dbo.Members (MemberName, Email, City)
VALUES ('Zaid', 'zaid@example.com', 'Hyderabad'),
       ('Kavya', 'kavya@example.com', 'Bangalore');

INSERT INTO dbo.Borrowings (MemberId, BookId, BorrowDate, DueDate, ReturnDate)
VALUES ((SELECT MemberId FROM dbo.Members WHERE Email = 'zaid@example.com'),
        (SELECT BookId FROM dbo.Books WHERE BookTitle = 'The 5 AM Club'),
        '2026-12-20', '2027-01-03', NULL);

SELECT * FROM dbo.Authors;

SELECT * FROM dbo.Books;

SELECT * FROM dbo.Members;

SELECT * FROM dbo.Borrowings;

UPDATE dbo.Books
SET Price = 650
WHERE BookTitle = 'Atomic Habits';

UPDATE dbo.Books
SET Price = Price * 1.10
WHERE Category = 'Programming';

UPDATE dbo.Books
SET Price = Price * 0.95
WHERE Category = 'Fiction';

UPDATE dbo.Books
SET AvailableCopies = AvailableCopies + 5
WHERE BookTitle = 'Clean Code';

UPDATE dbo.Books
SET AvailableCopies = 10
WHERE BookTitle = 'Two States';

UPDATE dbo.Books
SET AvailableCopies = AvailableCopies - 1
WHERE BookTitle = 'The 5 AM Club';

SELECT * FROM dbo.Books;

UPDATE dbo.Members
SET City = 'Bangalore'
WHERE MemberName = 'Rahul';

UPDATE dbo.Members
SET IsActive = 0
WHERE MemberName = 'Neha';

SELECT * FROM dbo.Members;

UPDATE dbo.Borrowings
SET ReturnDate = '2026-01-25'
WHERE BorrowId = 3;

UPDATE dbo.Borrowings
SET FineAmount = DATEDIFF(DAY, DueDate, ReturnDate) * 10
WHERE BorrowId = 3;

SELECT * FROM dbo.Borrowings;

DELETE FROM dbo.Members
WHERE MemberName = 'Kavya';

DELETE FROM dbo.Members
WHERE IsActive = 0
  AND MemberId NOT IN
(SELECT MemberId FROM dbo.Borrowings);

SELECT * FROM dbo.Members;

DELETE FROM dbo.Borrowings
WHERE ReturnDate < '2026-02-01';

SELECT * FROM dbo.Borrowings;

DELETE FROM dbo.Books
WHERE BookTitle = 'The Pilgrimage';

SELECT * FROM dbo.Books;

DELETE FROM dbo.Authors
WHERE AuthorId NOT IN
(SELECT AuthorId FROM dbo.Books);

DELETE FROM dbo.Authors
WHERE AuthorName = 'James Clear';

SELECT * FROM dbo.Authors;
