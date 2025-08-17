# Library Management System (SQL Project) 📚

This is a beginner-to-intermediate SQL project for practicing **database design, relationships, and queries**.  
It simulates a real-world Library Management System with **books, categories, members, borrowed books, and fines**.

---

## 📂 Project Structure

- `schema.sql` → Table definitions with relationships, constraints, and indexes.
- `data.sql` → Sample data to populate tables.
- `queries.sql` → Practice queries (joins, subqueries, aggregates).

---

## 🛠️ How to Run

1. Install MySQL/PostgreSQL/SQLite.
2. Create a database, e.g. `library_db`.
3. Run `schema.sql` to create tables.
4. Run `data.sql` to insert sample data.
5. Run `queries.sql` to practice queries.

---

## 📊 Tables

- **Books** → BookID, Title, Author, Year, Copies, CategoryID (FK).
- **Categories** → CategoryID, CategoryName.
- **Members** → MemberID, Name, Email, JoinDate.
- **BorrowedBooks** → BorrowID, MemberID, BookID, BorrowDate, ReturnDate.
- **Fines** → FineID, BorrowID, Amount.

---

## ✅ Example Queries

- List all books along with their categories.
- Find members who borrowed books but haven’t returned them.
- Calculate total fines per member.
- Find the most borrowed book.
- Show top 3 members who borrowed the most books.
