CREATE DATABASE LibraryDb;
SHOW DATABASES;
USE LibraryDb;
CREATE TABLE Book (
    BookId INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100),
    ISBN varchar(12) unique,
    PublishedYear INT,
    CopiesAvailable INT default 0,
    DepartmentID INT
);
ALTER TABLE Book
DROP COLUMN DepartmentID;

CREATE table Members(
MemberID int auto_increment primary key,
FirstName varchar(50),
LastName varchar(50),
MembershipDate date
);
create table Loans (
LoanlD INT auto_increment primary key,
LoanDate date,
ReturnDate date,
MemberID int,
BookID INT,
FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
FOREIGN KEY (BookID) REFERENCES Book(BookId)
);
ALTER TABLE Book
MODIFY COLUMN ISBN VARCHAR(13);

INSERT INTO Book (
Title,Author,ISBN,PublishedYear,CopiesAvailable
)
values
('The Great Gatsby', 'F. Scott Fitzgerald', '9780743273565', 1925, 3),
('To Kill a Mockingbird', 'Harper Lee', '9780061120084', 1960, 5),
('1984', 'George Orwell', '9780451524935', 1949, 2),
('Pride and Prejudice', 'Jane Austen', '9780141439518', 1813, 4),
('The Catcher in the Rye', 'J.D. Salinger', '9780316769488', 1951, 1);

INSERT INTO Members (FirstName, LastName, MembershipDate) VALUES
('Ahmed', 'Sabah', '2025-10-30'),
('Sara', 'Ali', '2025-09-15'),
('Mohamed', 'Hassan', '2025-08-20');

INSERT INTO Loans (MemberID, BookID, LoanDate, ReturnDate) VALUES
(1, 2, '2025-10-01', '2025-10-15'),
(2, 3, '2025-10-05', '2025-10-20');

select * from Book;
select * from Members where MembershipDate ='2025-09-15';
select * from Book where CopiesAvailable > 5;
UPDATE  Book 
set CopiesAvailable = CopiesAvailable - 1
where BookId = 1;

DELETE FROM Members 
where Not exists(
  SELECT 1
    FROM Loans
    WHERE Loans.MemberID = Members.MemberID
);
select * from Members;

SELECT m.FirstName, m.LastName, b.Title
FROM Members m
JOIN Loans l ON m.MemberID = l.MemberID
JOIN Book b ON l.BookID = b.BookId;

SELECT m.FirstName, m.LastName, COUNT(l.BookID) AS BooksBorrowed
FROM Members m
JOIN Loans l ON m.MemberID = l.MemberID
GROUP BY m.MemberID, m.FirstName, m.LastName;
 
 
update Book
set Title = 'Brave New World'
where Title = '1984'

