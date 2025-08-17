-- Drop old tables (if exist)
DROP TABLE IF EXISTS Fines, BorrowedBooks, Books, Members, Categories;

-- Categories Table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(100) UNIQUE NOT NULL
);

-- Books Table
CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(150) NOT NULL,
    Author VARCHAR(100),
    Year INT,
    Copies INT CHECK (Copies >= 0),
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- Members Table
CREATE TABLE Members (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE DEFAULT CURRENT_DATE
);

-- BorrowedBooks Table
CREATE TABLE BorrowedBooks (
    BorrowID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    BookID INT,
    BorrowDate DATE NOT NULL,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- Fines Table
CREATE TABLE Fines (
    FineID INT PRIMARY KEY AUTO_INCREMENT,
    BorrowID INT,
    Amount DECIMAL(6,2) CHECK (Amount >= 0),
    FOREIGN KEY (BorrowID) REFERENCES BorrowedBooks(BorrowID)
);

-- Index for faster lookups
CREATE INDEX idx_book_title ON Books(Title);
CREATE INDEX idx_member_email ON Members(Email);
