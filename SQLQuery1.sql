
CREATE DATABASE BookStore;
GO

USE BookStore;
GO

CREATE TABLE book (
    ID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(50) NOT NULL,
    Price INT NOT NULL 
        CONSTRAINT CHK_Price CHECK (Price >= 0 AND Price <= 200)
        DEFAULT 0,
    PageCount INT NOT NULL 
        CONSTRAINT CHK_PageCount CHECK (PageCount >= 0)
        DEFAULT 0,
    Genre VARCHAR(20) NOT NULL DEFAULT 'Dram',
    ReleaseYear INT NOT NULL
);


ALTER TABLE book
ADD Language VARCHAR(20);


ALTER TABLE book
DROP COLUMN Language;


INSERT INTO book (Title, Author, Price, PageCount, Genre, ReleaseYear)
VALUES
('Harry Potter', 'J.K. Rowling', 25, 350, 'Fantasy', 2001),
('The Alchemist', 'Paulo Coelho', 15, 180, 'Drama', 1990),
('Lord of the Rings', 'J.R.R. Tolkien', 30, 450, 'Fantasy', 1954),
('Love Story', 'Erich Segal', 10, 200, 'Romance', 1970),
('Horror Night', 'Stephen King', 18, 500, 'Horror', 2012),
('Atomic Habits', 'James Clear', 20, 280, 'SelfHelp', 2018);

UPDATE book
SET Price = 28
WHERE Title = 'Harry Potter';


DELETE FROM book
WHERE Title = 'Love Story';




SELECT * FROM book;

SELECT Title, Author FROM book;


SELECT * FROM book
WHERE Price > 20;


SELECT * FROM book
WHERE Genre = 'Fantasy';


SELECT * FROM book
WHERE ReleaseYear < 2010;


SELECT * FROM book
WHERE Price BETWEEN 10 AND 30;


SELECT * FROM book
WHERE PageCount < 100 AND Price > 15;


SELECT * FROM book
WHERE Author LIKE 'A%';


SELECT * FROM book
WHERE Title LIKE '%love%';


SELECT * FROM book
WHERE Genre IN ('Fantasy', 'Horror');


SELECT * FROM book
WHERE ReleaseYear > 2000 AND PageCount > 300;


SELECT * FROM book
WHERE Price IN (10, 20, 30);


SELECT * FROM book
ORDER BY Price ASC;


SELECT * FROM book
ORDER BY PageCount DESC;


SELECT MAX(Price) AS MaxPrice FROM book;

 
SELECT MIN(PageCount) AS MinPageCount FROM book;


SELECT COUNT(*) AS TotalBooks FROM book;


SELECT AVG(Price) AS AvgPrice FROM book;
