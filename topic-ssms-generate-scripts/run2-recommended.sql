USE [master]
GO
/****** Object:  Database [BookShelf]    Script Date: 11/28/2026 12:38:25 ******/
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'BookShelf')
BEGIN
CREATE DATABASE [BookShelf]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'BookShelf', FILENAME = N'/var/opt/mssql/data/BookShelf.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'BookShelf_log', FILENAME = N'/var/opt/mssql/data/BookShelf_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
END
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [BookShelf].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [BookShelf] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [BookShelf] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [BookShelf] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [BookShelf] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [BookShelf] SET ARITHABORT OFF 
GO
ALTER DATABASE [BookShelf] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [BookShelf] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [BookShelf] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [BookShelf] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [BookShelf] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [BookShelf] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [BookShelf] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [BookShelf] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [BookShelf] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [BookShelf] SET  ENABLE_BROKER 
GO
ALTER DATABASE [BookShelf] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [BookShelf] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [BookShelf] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [BookShelf] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [BookShelf] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [BookShelf] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [BookShelf] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [BookShelf] SET RECOVERY FULL 
GO
ALTER DATABASE [BookShelf] SET  MULTI_USER 
GO
ALTER DATABASE [BookShelf] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [BookShelf] SET DB_CHAINING OFF 
GO
ALTER DATABASE [BookShelf] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [BookShelf] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [BookShelf] SET DELAYED_DURABILITY = DISABLED 
GO
EXEC sys.sp_db_vardecimal_storage_format N'BookShelf', N'ON'
GO
ALTER DATABASE [BookShelf] SET QUERY_STORE = ON
GO
ALTER DATABASE [BookShelf] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO)
GO
USE [BookShelf]
GO
ALTER DATABASE SCOPED CONFIGURATION SET ACCELERATED_PLAN_FORCING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ASYNC_STATS_UPDATE_WAIT_AT_LOW_PRIORITY = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET BATCH_MODE_ADAPTIVE_JOINS = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET BATCH_MODE_MEMORY_GRANT_FEEDBACK = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET BATCH_MODE_ON_ROWSTORE = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET CE_FEEDBACK = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET CE_FEEDBACK_FOR_EXPRESSIONS = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET DEFERRED_COMPILATION_TV = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET DOP_FEEDBACK = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ELEVATE_ONLINE = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ELEVATE_RESUMABLE = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET EXEC_QUERY_STATS_FOR_SCALAR_FUNCTIONS = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET FORCE_SHOWPLAN_RUNTIME_PARAMETER_COLLECTION = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET FULLTEXT_INDEX_VERSION = 2;
GO
ALTER DATABASE SCOPED CONFIGURATION SET GLOBAL_TEMPORARY_TABLE_AUTO_DROP = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET IDENTITY_CACHE = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET INTERLEAVED_EXECUTION_TVF = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ISOLATE_SECURITY_POLICY_CARDINALITY = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET LAST_QUERY_PLAN_STATS = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET LEDGER_DIGEST_STORAGE_ENDPOINT = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET LEGACY_CARDINALITY_ESTIMATION = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET LEGACY_CARDINALITY_ESTIMATION = PRIMARY;
GO
ALTER DATABASE SCOPED CONFIGURATION SET LIGHTWEIGHT_QUERY_PROFILING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET MAXDOP = 0;
GO
ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET MAXDOP = PRIMARY;
GO
ALTER DATABASE SCOPED CONFIGURATION SET MEMORY_GRANT_FEEDBACK_PERCENTILE_GRANT = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET MEMORY_GRANT_FEEDBACK_PERSISTENCE = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET OPTIMIZED_PLAN_FORCING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET OPTIMIZED_SP_EXECUTESQL = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET OPTIMIZE_FOR_AD_HOC_WORKLOADS = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET OPTIONAL_PARAMETER_OPTIMIZATION = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET PARAMETER_SENSITIVE_PLAN_OPTIMIZATION = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET PARAMETER_SNIFFING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET PARAMETER_SNIFFING = PRIMARY;
GO
ALTER DATABASE SCOPED CONFIGURATION SET PAUSED_RESUMABLE_INDEX_ABORT_DURATION_MINUTES = 1440;
GO
ALTER DATABASE SCOPED CONFIGURATION SET PREVIEW_FEATURES = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET QUERY_OPTIMIZER_HOTFIXES = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET QUERY_OPTIMIZER_HOTFIXES = PRIMARY;
GO
ALTER DATABASE SCOPED CONFIGURATION SET READABLE_SECONDARY_TEMPORARY_STATS_AUTO_CREATE = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET READABLE_SECONDARY_TEMPORARY_STATS_AUTO_UPDATE = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET ROW_MODE_MEMORY_GRANT_FEEDBACK = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET TSQL_SCALAR_UDF_INLINING = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET VERBOSE_TRUNCATION_WARNINGS = ON;
GO
ALTER DATABASE SCOPED CONFIGURATION SET XTP_PROCEDURE_EXECUTION_STATISTICS = OFF;
GO
ALTER DATABASE SCOPED CONFIGURATION SET XTP_QUERY_EXECUTION_STATISTICS = OFF;
GO
USE [BookShelf]
GO
/****** Object:  Table [dbo].[Authors]    Script Date: 11/28/2026 12:38:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Authors]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Authors](
	[AuthorId] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [nvarchar](80) NOT NULL,
	[Country] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Authors] PRIMARY KEY CLUSTERED 
(
	[AuthorId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [dbo].[Books]    Script Date: 11/28/2026 12:38:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Books]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Books](
	[BookId] [int] IDENTITY(1,1) NOT NULL,
	[AuthorId] [int] NOT NULL,
	[Title] [nvarchar](120) NOT NULL,
	[Price] [decimal](10, 2) NOT NULL,
	[Stock] [int] NOT NULL,
 CONSTRAINT [PK_Books] PRIMARY KEY CLUSTERED 
(
	[BookId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [dbo].[OrderItems]    Script Date: 11/28/2026 12:38:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[OrderItems]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[OrderItems](
	[OrderItemId] [int] IDENTITY(1,1) NOT NULL,
	[OrderId] [int] NOT NULL,
	[BookId] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
	[UnitPrice] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_OrderItems] PRIMARY KEY CLUSTERED 
(
	[OrderItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  View [dbo].[vw_BookSales]    Script Date: 11/28/2026 12:38:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vw_BookSales]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[vw_BookSales]
AS
SELECT b.Title, a.FullName AS Author, SUM(oi.Quantity) AS CopiesSold,
       SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM dbo.Books AS b
JOIN dbo.Authors AS a    ON a.AuthorId = b.AuthorId
JOIN dbo.OrderItems AS oi ON oi.BookId = b.BookId
GROUP BY b.Title, a.FullName;
' 
GO
/****** Object:  Table [dbo].[Customers]    Script Date: 11/28/2026 12:38:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Customers]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Customers](
	[CustomerId] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [nvarchar](80) NOT NULL,
	[Email] [nvarchar](120) NOT NULL,
 CONSTRAINT [PK_Customers] PRIMARY KEY CLUSTERED 
(
	[CustomerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 11/28/2026 12:38:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Orders]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Orders](
	[OrderId] [int] IDENTITY(1,1) NOT NULL,
	[CustomerId] [int] NOT NULL,
	[OrderDate] [date] NOT NULL,
	[Total] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED 
(
	[OrderId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
END
GO
/****** Object:  Table [dbo].[PriceHistory]    Script Date: 11/28/2026 12:38:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[PriceHistory]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[PriceHistory](
	[PriceHistoryId] [int] IDENTITY(1,1) NOT NULL,
	[BookId] [int] NOT NULL,
	[OldPrice] [decimal](10, 2) NOT NULL,
	[NewPrice] [decimal](10, 2) NOT NULL,
	[ChangedAt] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_PriceHistory] PRIMARY KEY CLUSTERED 
(
	[PriceHistoryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
END
GO
SET IDENTITY_INSERT [dbo].[Authors] ON 

INSERT [dbo].[Authors] ([AuthorId], [FullName], [Country]) VALUES (1, N'Octavia Butler', N'United States')
INSERT [dbo].[Authors] ([AuthorId], [FullName], [Country]) VALUES (2, N'Jorge Luis Borges', N'Argentina')
INSERT [dbo].[Authors] ([AuthorId], [FullName], [Country]) VALUES (3, N'Ursula K. Le Guin', N'United States')
INSERT [dbo].[Authors] ([AuthorId], [FullName], [Country]) VALUES (4, N'Italo Calvino', N'Italy')
SET IDENTITY_INSERT [dbo].[Authors] OFF
SET IDENTITY_INSERT [dbo].[Books] ON 

INSERT [dbo].[Books] ([BookId], [AuthorId], [Title], [Price], [Stock]) VALUES (1, 1, N'Kindred', CAST(19.25 AS Decimal(10, 2)), 12)
INSERT [dbo].[Books] ([BookId], [AuthorId], [Title], [Price], [Stock]) VALUES (2, 1, N'Parable of the Sower', CAST(21.00 AS Decimal(10, 2)), 7)
INSERT [dbo].[Books] ([BookId], [AuthorId], [Title], [Price], [Stock]) VALUES (3, 2, N'Ficciones', CAST(16.75 AS Decimal(10, 2)), 20)
INSERT [dbo].[Books] ([BookId], [AuthorId], [Title], [Price], [Stock]) VALUES (4, 2, N'The Aleph', CAST(15.25 AS Decimal(10, 2)), 9)
INSERT [dbo].[Books] ([BookId], [AuthorId], [Title], [Price], [Stock]) VALUES (5, 3, N'A Wizard of Earthsea', CAST(14.99 AS Decimal(10, 2)), 15)
INSERT [dbo].[Books] ([BookId], [AuthorId], [Title], [Price], [Stock]) VALUES (6, 3, N'The Left Hand of Darkness', CAST(17.50 AS Decimal(10, 2)), 11)
INSERT [dbo].[Books] ([BookId], [AuthorId], [Title], [Price], [Stock]) VALUES (7, 4, N'Invisible Cities', CAST(19.95 AS Decimal(10, 2)), 6)
INSERT [dbo].[Books] ([BookId], [AuthorId], [Title], [Price], [Stock]) VALUES (8, 4, N'If on a winter''s night a traveler', CAST(22.40 AS Decimal(10, 2)), 4)
SET IDENTITY_INSERT [dbo].[Books] OFF
SET IDENTITY_INSERT [dbo].[Customers] ON 

INSERT [dbo].[Customers] ([CustomerId], [FullName], [Email]) VALUES (1, N'Amara Chen', N'amara@example.com')
INSERT [dbo].[Customers] ([CustomerId], [FullName], [Email]) VALUES (2, N'Liam O''Connor', N'liam@example.com')
INSERT [dbo].[Customers] ([CustomerId], [FullName], [Email]) VALUES (3, N'Priya Nair', N'priya@example.com')
INSERT [dbo].[Customers] ([CustomerId], [FullName], [Email]) VALUES (4, N'Mateo Rossi', N'mateo@example.com')
INSERT [dbo].[Customers] ([CustomerId], [FullName], [Email]) VALUES (5, N'Sofia Lindqvist', N'sofia@example.com')
SET IDENTITY_INSERT [dbo].[Customers] OFF
SET IDENTITY_INSERT [dbo].[OrderItems] ON 

INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (1, 1, 1, 1, CAST(18.50 AS Decimal(10, 2)))
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (2, 1, 5, 1, CAST(18.50 AS Decimal(10, 2)))
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (3, 2, 3, 1, CAST(16.75 AS Decimal(10, 2)))
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (4, 3, 2, 1, CAST(21.00 AS Decimal(10, 2)))
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (5, 3, 6, 1, CAST(17.50 AS Decimal(10, 2)))
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (6, 3, 7, 1, CAST(18.94 AS Decimal(10, 2)))
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (7, 4, 7, 1, CAST(19.95 AS Decimal(10, 2)))
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (8, 5, 4, 1, CAST(15.25 AS Decimal(10, 2)))
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (9, 5, 8, 1, CAST(16.49 AS Decimal(10, 2)))
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [BookId], [Quantity], [UnitPrice]) VALUES (10, 6, 8, 1, CAST(22.40 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[OrderItems] OFF
SET IDENTITY_INSERT [dbo].[Orders] ON 

INSERT [dbo].[Orders] ([OrderId], [CustomerId], [OrderDate], [Total]) VALUES (1, 1, CAST(N'2026-10-03' AS Date), CAST(37.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [OrderDate], [Total]) VALUES (2, 2, CAST(N'2026-10-11' AS Date), CAST(16.75 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [OrderDate], [Total]) VALUES (3, 3, CAST(N'2026-10-19' AS Date), CAST(57.44 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [OrderDate], [Total]) VALUES (4, 1, CAST(N'2026-11-02' AS Date), CAST(19.95 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [OrderDate], [Total]) VALUES (5, 4, CAST(N'2026-11-14' AS Date), CAST(31.74 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [OrderDate], [Total]) VALUES (6, 5, CAST(N'2026-11-21' AS Date), CAST(22.40 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[Orders] OFF
SET IDENTITY_INSERT [dbo].[PriceHistory] ON 

INSERT [dbo].[PriceHistory] ([PriceHistoryId], [BookId], [OldPrice], [NewPrice], [ChangedAt]) VALUES (1, 1, CAST(18.50 AS Decimal(10, 2)), CAST(19.25 AS Decimal(10, 2)), CAST(N'2026-11-28T12:38:09.7573186' AS DateTime2))
SET IDENTITY_INSERT [dbo].[PriceHistory] OFF
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_Books_Title]    Script Date: 11/28/2026 12:38:26 ******/
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[Books]') AND name = N'IX_Books_Title')
CREATE NONCLUSTERED INDEX [IX_Books_Title] ON [dbo].[Books]
(
	[Title] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Books_Stock]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Books] ADD  CONSTRAINT [DF_Books_Stock]  DEFAULT ((0)) FOR [Stock]
END

GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_PriceHistory_ChangedAt]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[PriceHistory] ADD  CONSTRAINT [DF_PriceHistory_ChangedAt]  DEFAULT (sysdatetime()) FOR [ChangedAt]
END

GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Books_Authors]') AND parent_object_id = OBJECT_ID(N'[dbo].[Books]'))
ALTER TABLE [dbo].[Books]  WITH CHECK ADD  CONSTRAINT [FK_Books_Authors] FOREIGN KEY([AuthorId])
REFERENCES [dbo].[Authors] ([AuthorId])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Books_Authors]') AND parent_object_id = OBJECT_ID(N'[dbo].[Books]'))
ALTER TABLE [dbo].[Books] CHECK CONSTRAINT [FK_Books_Authors]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_OrderItems_Books]') AND parent_object_id = OBJECT_ID(N'[dbo].[OrderItems]'))
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [FK_OrderItems_Books] FOREIGN KEY([BookId])
REFERENCES [dbo].[Books] ([BookId])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_OrderItems_Books]') AND parent_object_id = OBJECT_ID(N'[dbo].[OrderItems]'))
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [FK_OrderItems_Books]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_OrderItems_Orders]') AND parent_object_id = OBJECT_ID(N'[dbo].[OrderItems]'))
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [FK_OrderItems_Orders] FOREIGN KEY([OrderId])
REFERENCES [dbo].[Orders] ([OrderId])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_OrderItems_Orders]') AND parent_object_id = OBJECT_ID(N'[dbo].[OrderItems]'))
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [FK_OrderItems_Orders]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Orders_Customers]') AND parent_object_id = OBJECT_ID(N'[dbo].[Orders]'))
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_Customers] FOREIGN KEY([CustomerId])
REFERENCES [dbo].[Customers] ([CustomerId])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Orders_Customers]') AND parent_object_id = OBJECT_ID(N'[dbo].[Orders]'))
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_Customers]
GO
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_PriceHistory_Books]') AND parent_object_id = OBJECT_ID(N'[dbo].[PriceHistory]'))
ALTER TABLE [dbo].[PriceHistory]  WITH CHECK ADD  CONSTRAINT [FK_PriceHistory_Books] FOREIGN KEY([BookId])
REFERENCES [dbo].[Books] ([BookId])
GO
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_PriceHistory_Books]') AND parent_object_id = OBJECT_ID(N'[dbo].[PriceHistory]'))
ALTER TABLE [dbo].[PriceHistory] CHECK CONSTRAINT [FK_PriceHistory_Books]
GO
/****** Object:  StoredProcedure [dbo].[usp_GetCustomerOrders]    Script Date: 11/28/2026 12:38:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[usp_GetCustomerOrders]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[usp_GetCustomerOrders] AS' 
END
GO

ALTER PROCEDURE [dbo].[usp_GetCustomerOrders]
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
/****** Object:  Trigger [dbo].[trg_Books_PriceChange]    Script Date: 11/28/2026 12:38:26 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
IF NOT EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[trg_Books_PriceChange]'))
EXEC dbo.sp_executesql @statement = N'
CREATE TRIGGER [dbo].[trg_Books_PriceChange]
ON [dbo].[Books]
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
' 
GO
ALTER TABLE [dbo].[Books] ENABLE TRIGGER [trg_Books_PriceChange]
GO
USE [master]
GO
ALTER DATABASE [BookShelf] SET  READ_WRITE 
GO
