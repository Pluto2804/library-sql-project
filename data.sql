-- Insert Categories
INSERT INTO Categories (CategoryName) VALUES
('Fiction'), ('Non-fiction'), ('Technical'), ('Self-help');

-- Insert Books
INSERT INTO Books (Title, Author, Year, Copies, CategoryID) VALUES
('The Alchemist', 'Paulo Coelho', 1988, 5, 1),
('1984', 'George Orwell', 1949, 3, 1),
('Clean Code', 'Robert C. Martin', 2008, 4, 3),
('Atomic Habits', 'James Clear', 2018, 6, 4),
('To Kill a Mockingbird', 'Harper Lee', 1960, 2, 1);

-- Insert Members
INSERT INTO Members (Name, Email, JoinDate) VALUES
('Alice Johnson', 'alice@example.com', '2023-01-10'),
('Bob Smith', 'bob@example.com', '2023-02-15'),
('Charlie Brown', 'charlie@example.com', '2023-03-20'),
('David Lee', 'david@example.com', '2023-04-05');

-- Insert BorrowedBooks
INSERT INTO BorrowedBooks (MemberID, BookID, BorrowDate, ReturnDate) VALUES
(1, 2, '2023-04-01', '2023-04-15'),
(2, 3, '2023-04-10', NULL),
(3, 1, '2023-04-12', NULL),
(4, 4, '2023-05-01', '2023-05-20');

-- Insert Fines (for overdue books)
INSERT INTO Fines (BorrowID, Amount) VALUES
(2, 50.00),  -- Bob has an overdue fine
(3, 30.00);  -- Charlie has an overdue fine
