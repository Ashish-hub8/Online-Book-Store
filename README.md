# 📚 Online Book Store — SQL Project

A structured SQL project that designs and queries a relational database 
for an Online Book Store. The project covers database creation, 
table relationships, and 20 SQL queries ranging from basic to advanced.

## 🗄️ Database Schema

Three interconnected tables:

| Table | Key Columns |
|---|---|
| Books | Book_ID (PK), Title, Author, Genre, Price, Stock, Published_Year |
| Customers | Customer_ID (PK), Name, City, Country |
| Orders | Order_ID, Book_ID (FK), Customer_ID (FK), Quantity, Total_Amount, Order_Date |

## 🔗 Relationships

- Books ↔ Orders → linked via Book_ID
- Customers ↔ Orders → linked via Customer_ID

## 📌 Queries Covered

### Basic Queries (11)
1. Retrieve all books in the "Fiction" genre
2. Find books published after 1950
3. List all customers from Canada
4. Show orders placed in November 2023
5. Retrieve total stock of books available
6. Find the most expensive book
7. Show customers who ordered more than 1 quantity
8. Retrieve orders where total amount exceeds $20
9. List all genres available
10. Find the book with lowest stock
11. Calculate total revenue from all orders

### Advanced Queries (9)
1. Total books sold per genre
2. Average price of books in the Fantasy genre
3. Customers who placed at least 2 orders
4. Most frequently ordered book
5. Top 3 most expensive Fantasy books
6. Total quantity sold by each author
7. Cities of customers who spent over $30
8. Customer who spent the most
9. Remaining stock after fulfilling all orders

## 🛠️ Tools Used

- MySQL (Database & Queries)
- MySQL Table Data Import Wizard (CSV import)

## 📂 Project Files

| File | Description |
|---|---|
| `Online_Book_Store.sql` | Full SQL script — DB creation, schema setup, all queries |
| `Books.csv` | Dataset — book details |
| `Customers.csv` | Dataset — customer details |
| `Orders.csv` | Dataset — order records |
| `SQL_Project_Questions.pdf` | Project question reference sheet |

## 🚀 How to Run

1. Open MySQL Workbench
2. Run `Online_Book_Store.sql` to create the database
3. Import `Books.csv`, `Customers.csv`, and `Orders.csv` 
   using the Table Data Import Wizard
4. Execute any query from the SQL file to explore the data
