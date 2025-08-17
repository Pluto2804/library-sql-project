-- 1. List all books with their categories
SELECT b.Title, b.Author, c.CategoryName
FROM Books b
JOIN Categories c ON b.CategoryID = c.CategoryID;

-- 2. Find members who borrowed books but haven’t returned them
SELECT m.Name, b.Title, bb.BorrowDate
FROM BorrowedBooks bb
JOIN Members m ON bb.MemberID = m.MemberID
JOIN Books b ON bb.BookID = b.BookID
WHERE bb.ReturnDate IS NULL;

-- 3. Calculate total fines per member
SELECT m.Name, SUM(f.Amount) AS TotalFine
FROM Members m
JOIN BorrowedBooks bb ON m.MemberID = bb.MemberID
JOIN Fines f ON bb.BorrowID = f.BorrowID
GROUP BY m.Name;

-- 4. Find the most borrowed book
SELECT b.Title, COUNT(bb.BookID) AS TimesBorrowed
FROM BorrowedBooks bb
JOIN Books b ON bb.BookID = b.BookID
GROUP BY b.Title
ORDER BY TimesBorrowed DESC
LIMIT 1;

-- 5. Show top 3 members who borrowed the most books
SELECT m.Name, COUNT(bb.BorrowID) AS BorrowCount
FROM Members m
JOIN BorrowedBooks bb ON m.MemberID = bb.MemberID
GROUP BY m.Name
ORDER BY BorrowCount DESC
LIMIT 3;
