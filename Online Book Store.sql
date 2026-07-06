CREATE DATABASE OnlineBookStore;

USE OnlineBookStore;

DROP TABLE IF EXISTS BOOK;
CREATE TABLE BOOK(
	Book_ID SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(100),
	Published_Year INT,
	Price NUMERIC(10,2),
	Stock INT
);

DROP TABLE IF EXISTS CUSTOMER;
CREATE TABLE CUSTOMER(
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(100),
	City VARCHAR(100),
	Country VARCHAR(100)
);

DROP TABLE IF EXISTS ORDERS;
CREATE TABLE ORDERS(
	Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES CUSTOMER(Customer_ID),
	Book_ID INT REFERENCES BOOK(BOOK_ID),
	Order_Date DATE,
	Quantity INT,
	Total_Amount NUMERIC(10,2)
);

LOAD DATA INFILE 'D:/Online Book Store/Books.csv'
INTO TABLE BOOK
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock);

alter table Books
add primary key(Book_ID);

alter table Customers
add primary key(Customer_ID);

alter table Orders
add foreign key(Book_ID) references Books(Book_ID),
add foreign key(Customer_ID) references Customers(Customer_ID);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


-- 1) Retrieve all books in the "Fiction" genre:
		select * from Books
        where Genre="Fiction";


-- 2) Find books published after the year 1950:
		select Title,Author,Genre,Published_Year
        from Books
        where Published_Year > 1950;

-- 3) List all customers from the Canada:
		select Name 
        from Customers
        where Country="Canada";

-- 4) Show orders placed in November 2023:
		select * 
        from Orders
        where Order_Date between '2023-11-1' and '2023-11-30';

-- 5) Retrieve the total stock of books available:
		select sum(Stock) as Total_stock
        from Books;


-- 6) Find the details of 3  most expensive books:
		select * 
        from Books
        order by Price desc
        limit 3;
                                                        -- OR
        select *,max(price)
        from Books
        limit 3;

-- 7) Show all customers who ordered more than 1 quantity of a book:
		select Customers.Name,Orders.Quantity
        from customers
        join Orders
        on Customers.Customer_ID=Orders.Order_ID
        where Orders.Quantity >1;
                                                           --  OR
        select * from orders
        where Quantity>1;
        

-- 8) Retrieve all orders where the total amount exceeds $20:
		select * from orders
        where Total_Amount>20;

-- 9) List all genres available in the Books table:
		select distinct(Genre)
        from Books;

-- 10) Find the book with the lowest stock:
		select *
        from Books
        order by Stock asc
        limit 1;
        

-- 11) Calculate the total revenue generated from all orders:
		select sum(Total_Amount) as Total_Revenue
        from orders;
        
        
-- Advance Questions : 

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- 1) Retrieve the total number of books sold for each genre:
		select b.Genre,o.Quantity as Sold_Quantity
        from Books as b
        join Orders as o
        on b.Book_ID=o.Book_ID;
        

-- 2) Find the average price of books in the "Fantasy" genre:
		select round(avg(Price),2) as Average_Price
        from Books
        where Genre="Fantasy";


-- 3) List customers who have placed at least 2 orders:
			select c.Customer_ID,c.Name,count(o.Order_ID) as Order_Count
            from Customers as c
            join Orders as o
            on c.Customer_ID=o.Customer_ID
            group by o.Customer_ID,c.Name
            having order_count >=2;

-- 4) Find the most frequently ordered book:
		select o.Book_ID,b.Title,count(o.Order_ID) as order_count,sum(o.Quantity) as Total_Quantity
        from orders as o
        join Books as b
        on o.Book_ID=b.Book_ID
        group by o.Book_ID,b.Title
        order by order_count desc
        limit 1;
        
-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
		select Title,Price
        from Books
        Where Genre='Fantasy'
        order by Price desc
        limit 3;


-- 6) Retrieve the total quantity of books sold by each author:
	select b.Author,sum(o.Quantity) as Sold_Quantity
    from Books as b
    join Orders o
    on b.Book_ID=o.Book_ID
    group by b.Author;

-- 7) List the cities where customers who spent over $30 are located:
		select c.City,o.Total_Amount
        from Customers c
        join Orders o
        on c.Customer_ID=o.Customer_ID
        where o.Total_Amount>30;

-- 8) Find the customer who spent the most on orders:
		select c.Customer_ID,c.Name,sum(o.Total_Amount) as Total_Amount
        from Customers c
        join Orders o
        on c.Customer_ID=o.Customer_ID
        group by c.Customer_ID,c.Name
        order by Total_Amount desc
        limit 1;

-- 9) Calculate the stock remaining after fulfilling all orders:
		SELECT b.Book_ID, b.Title, b.Stock, COALESCE(SUM(o.Quantity),0) AS Order_quantity,  
			b.Stock- COALESCE(SUM(o.Quantity),0) AS Remaining_Quantity
		FROM Books b
		left JOIN Orders o ON b.Book_ID=o.Book_ID
		GROUP BY b.Book_ID ORDER BY b.Book_ID;

