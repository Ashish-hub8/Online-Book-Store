-- Create the database Bookstore

CREATE DATABASE Bookstore;

-- use database
Use Bookstore;

-- importing data using table data import wizard

-- Modify the datatype for establish connection(Customers table)
ALTER TABLE Customers
MODIFY Customer_ID INT NOT NULL;

-- Modify the datatype for establish connection(Orders table)
ALTER TABLE Orders
MODIFY Customer_ID INT NOT NULL;

-- Make Customer_ID as primary key for customers table
ALTER TABLE Customers
ADD PRIMARY KEY (Customer_ID);

-- Make Customer_ID as foreign key for orders table
ALTER TABLE Orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (Customer_ID)
REFERENCES Customers(Customer_ID);

-- Modify the datatype for establish connection(Books table)
ALTER TABLE Books
MODIFY Book_ID INT NOT NULL;

-- Modify the datatype for establish connection(Orders table)
ALTER TABLE Orders
MODIFY Book_ID INT NOT NULL;

-- Make Book_ID as Primary key for orders table
ALTER TABLE Books
ADD PRIMARY KEY (Book_ID);

-- Make Book_ID as foreign key for orders table
ALTER TABLE Orders
ADD CONSTRAINT fk_book
FOREIGN KEY (Book_ID)
REFERENCES Books(Book_ID);

-- Q1 Retrive all books in the "fiction" genre:
SELECT * FROM books
WHERE genre = 'Fiction';

-- Q2 Find the books published after year 1950
SELECT * FROM books 
WHERE Published_Year > 1950;

-- Q3. List of all customers from the Canada:
SELECT * FROM customers
WHERE Country = 'Canada';

-- Q4. Show orders placed in November 2023;
SELECT * FROM orders
WHERE Order_Date BETWEEN "2023-11-01" AND "2023-11-30";

-- Q5. Retrive the total stock of books available
SELECT SUM(Stock) as Total_Stock FROM books;

-- Q6 Find the details of the most expensive book
SELECT * FROM books
ORDER BY Price DESC
LIMIT 1;

-- Q7 Show all customers who ordered more than one quantity
SELECT * FROM orders
WHERE Quantity > 1;

-- Q8 Retrieve all orders where total amount exceeds $20
SELECT * FROM orders
WHERE Total_Amount > 20;

-- Q9 List all the genres available in the Books table:
SELECT DISTINCT Genre FROM books;

-- Q10 Find the book with lowest stock
SELECT * FROM books 
ORDER BY Stock ASC
LIMIT 1;

-- Q11 Calculate the total revenue generated from all orders
SELECT SUM(Total_Amount) as Total_Revenue FROM orders;


-- Advance Questions

-- Q1 Retrive the total number of books sold for each genre
SELECT b.Genre,SUM(O.Quantity) AS Total_Books_sold
FROM orders o
JOIN Books b 
ON o.Book_ID = b.Book_ID
GROUP BY b.Genre;

-- Q2 Find the average price of books in the 'Fantasy'Genre:
SELECT AVG(Price) AS Average_Price 
FROM books
WHERE Genre = 'Fantasy';


-- Q3 List customers who have placed at least 2 orders:

SELECT O.Customer_ID,c.Name,COUNT(o.Order_ID) AS ORDER_COUNT
FROM orders o
JOIN customers c 
ON o.Customer_ID = c.Customer_ID
GROUP BY o.Customer_ID,c.Name
HAVING COUNT(Order_ID) >=2; 


-- Q4 Find the most frequently orderd book:
SELECT o.Book_ID,b.Title,COUNT(o.Order_ID) AS ORDER_COUNT
FROM Orders o
JOIN Books b
ON o.Book_ID = b.Book_ID
GROUP BY o.Book_ID, b.Title
ORDER BY ORDER_COUNT DESC
LIMIT 1;

-- Q5 Show the top 3 most expensive books by 'Fantacy' Genre:
SELECT * FROM books 
WHERE Genre = 'Fantasy'
ORDER BY Price DESC
LIMIT 3;

-- Q6 Retrieve the total quantity of books sold by each Author;
SELECT b.Author,sum(o.Quantity) AS TOTAL_BOOKS_SOLD
from orders o
JOIN books b 
ON o.Book_ID = b.Book_ID
GROUP BY b.Author;

-- Q7 List the cities where customers who spent over $30 are located:
SELECT DISTINCT c.City,Total_Amount
FROM orders o
JOIN customers c 
ON o.Customer_ID = c.Customer_ID
WHERE o.Total_Amount > 30;

-- Q8 Find the customer who spent the most on orders:
SELECT c.Customer_ID,c.Name,SUM(o.Total_Amount) As TOTAL_SPENT
FROM orders o
JOIN customers c
ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID,c.Name
ORDER BY TOTAL_SPENT DESC
LIMIT 1;

-- Q9 Calculate the stock ramaining after fulfilling all orders: 
SELECT b.Book_ID,b.Title,b.Stock, COALESCE(SUM(o.Quantity),0) AS Order_Quantity,
	   b.Stock, COALESCE(SUM(o.Quantity),0) AS Reamining_Quantity
FROM books b 
LEFT JOIN orders o
ON b.Book_ID = o.Book_ID 
GROUP BY b.Book_ID
ORDER BY b.Book_ID;
