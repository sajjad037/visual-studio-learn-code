/* BookShelf — the lesson database for "Generate Scripts without the wizard".
   Small but complete: identity columns, a foreign-key chain
   (OrderItems -> Orders -> Customers, OrderItems -> Books -> Authors),
   one view, one stored procedure, one non-clustered index, one trigger.
   Row counts are deliberate — they are the numbers the proof beat verifies:
   Authors 4 · Books 8 · Customers 5 · Orders 6 · OrderItems 10 · PriceHistory 1
   = 34 rows across 6 tables. */
CREATE DATABASE BookShelf;
GO
USE BookShelf;
GO

CREATE TABLE dbo.Authors (
    AuthorId  INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Authors PRIMARY KEY,
    FullName  NVARCHAR(80) NOT NULL,
    Country   NVARCHAR(50) NOT NULL
);

CREATE TABLE dbo.Books (
    BookId    INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Books PRIMARY KEY,
    AuthorId  INT NOT NULL CONSTRAINT FK_Books_Authors REFERENCES dbo.Authors(AuthorId),
    Title     NVARCHAR(120) NOT NULL,
    Price     DECIMAL(10,2) NOT NULL,
    Stock     INT NOT NULL CONSTRAINT DF_Books_Stock DEFAULT (0)
);

CREATE TABLE dbo.Customers (
    CustomerId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Customers PRIMARY KEY,
    FullName   NVARCHAR(80) NOT NULL,
    Email      NVARCHAR(120) NOT NULL
);

CREATE TABLE dbo.Orders (
    OrderId    INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Orders PRIMARY KEY,
    CustomerId INT NOT NULL CONSTRAINT FK_Orders_Customers REFERENCES dbo.Customers(CustomerId),
    OrderDate  DATE NOT NULL,
    Total      DECIMAL(10,2) NOT NULL
);

CREATE TABLE dbo.OrderItems (
    OrderItemId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_OrderItems PRIMARY KEY,
    OrderId     INT NOT NULL CONSTRAINT FK_OrderItems_Orders REFERENCES dbo.Orders(OrderId),
    BookId      INT NOT NULL CONSTRAINT FK_OrderItems_Books REFERENCES dbo.Books(BookId),
    Quantity    INT NOT NULL,
    UnitPrice   DECIMAL(10,2) NOT NULL
);

CREATE TABLE dbo.PriceHistory (
    PriceHistoryId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_PriceHistory PRIMARY KEY,
    BookId         INT NOT NULL CONSTRAINT FK_PriceHistory_Books REFERENCES dbo.Books(BookId),
    OldPrice       DECIMAL(10,2) NOT NULL,
    NewPrice       DECIMAL(10,2) NOT NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_PriceHistory_ChangedAt DEFAULT (SYSDATETIME())
);
GO

CREATE NONCLUSTERED INDEX IX_Books_Title ON dbo.Books(Title);
GO

CREATE TRIGGER dbo.trg_Books_PriceChange
ON dbo.Books
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(Price)
        INSERT dbo.PriceHistory (BookId, OldPrice, NewPrice)
        SELECT i.BookId, d.Price, i.Price
        FROM inserted AS i
        JOIN deleted  AS d ON d.BookId = i.BookId
        WHERE i.Price <> d.Price;
END;
GO

CREATE VIEW dbo.vw_BookSales
AS
SELECT b.Title, a.FullName AS Author, SUM(oi.Quantity) AS CopiesSold,
       SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM dbo.Books AS b
JOIN dbo.Authors AS a    ON a.AuthorId = b.AuthorId
JOIN dbo.OrderItems AS oi ON oi.BookId = b.BookId
GROUP BY b.Title, a.FullName;
GO

CREATE PROCEDURE dbo.usp_GetCustomerOrders
    @CustomerId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT o.OrderId, o.OrderDate, o.Total
    FROM dbo.Orders AS o
    WHERE o.CustomerId = @CustomerId
    ORDER BY o.OrderDate;
END;
GO

INSERT dbo.Authors (FullName, Country) VALUES
    (N'Octavia Butler',  N'United States'),
    (N'Jorge Luis Borges', N'Argentina'),
    (N'Ursula K. Le Guin', N'United States'),
    (N'Italo Calvino',   N'Italy');

INSERT dbo.Books (AuthorId, Title, Price, Stock) VALUES
    (1, N'Kindred',                 18.50, 12),
    (1, N'Parable of the Sower',    21.00,  7),
    (2, N'Ficciones',               16.75, 20),
    (2, N'The Aleph',               15.25,  9),
    (3, N'A Wizard of Earthsea',    14.99, 15),
    (3, N'The Left Hand of Darkness', 17.50, 11),
    (4, N'Invisible Cities',        19.95,  6),
    (4, N'If on a winter''s night a traveler', 22.40, 4);

INSERT dbo.Customers (FullName, Email) VALUES
    (N'Amara Chen',   N'amara@example.com'),
    (N'Liam O''Connor', N'liam@example.com'),
    (N'Priya Nair',   N'priya@example.com'),
    (N'Mateo Rossi',  N'mateo@example.com'),
    (N'Sofia Lindqvist', N'sofia@example.com');

INSERT dbo.Orders (CustomerId, OrderDate, Total) VALUES
    (1, '2026-10-03',  37.00),
    (2, '2026-10-11',  16.75),
    (3, '2026-10-19',  57.44),
    (1, '2026-11-02',  19.95),
    (4, '2026-11-14',  31.74),
    (5, '2026-11-21',  22.40);

INSERT dbo.OrderItems (OrderId, BookId, Quantity, UnitPrice) VALUES
    (1, 1, 1, 18.50),
    (1, 5, 1, 18.50),
    (2, 3, 1, 16.75),
    (3, 2, 1, 21.00),
    (3, 6, 1, 17.50),
    (3, 7, 1, 18.94),
    (4, 7, 1, 19.95),
    (5, 4, 1, 15.25),
    (5, 8, 1, 16.49),
    (6, 8, 1, 22.40);
GO

/* One real price change, so the trigger fires and PriceHistory carries a row
   the scripting runs must not lose. */
UPDATE dbo.Books SET Price = 19.25 WHERE BookId = 1;
GO
