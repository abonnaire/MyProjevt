USE [master]
GO
/****** Object:  Database [ShoeStoreBaysurina]    Script Date: 11.05.2026 17:27:45 ******/
CREATE DATABASE [ShoeStoreBaysurina]
GO
ALTER DATABASE [ShoeStoreBaysurina] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [ShoeStoreBaysurina].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [ShoeStoreBaysurina] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET ARITHABORT OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET  DISABLE_BROKER 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET  MULTI_USER 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [ShoeStoreBaysurina] SET DB_CHAINING OFF 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [ShoeStoreBaysurina] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [ShoeStoreBaysurina] SET QUERY_STORE = ON
GO
ALTER DATABASE [ShoeStoreBaysurina] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [ShoeStoreBaysurina]
GO
/****** Object:  Table [dbo].[Categories]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Categories](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[categoryName] [varchar](50) NULL,
 CONSTRAINT [PK_Categories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Manufacturers]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Manufacturers](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[manufacturerName] [varchar](50) NULL,
 CONSTRAINT [PK_Manufacturers] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderDetails]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderDetails](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[orderId] [int] NULL,
	[productId] [int] NULL,
	[quantity] [int] NULL,
 CONSTRAINT [PK_OrderDetails] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[orderDate] [datetime] NULL,
	[deliveryDate] [datetime] NULL,
	[pickupPointId] [int] NULL,
	[userId] [int] NULL,
	[code] [int] NULL,
	[statusId] [int] NULL,
 CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderStatuses]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderStatuses](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[status] [varchar](50) NULL,
 CONSTRAINT [PK_OrderStatuses] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PickupPoints]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PickupPoints](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[address] [nvarchar](255) NULL,
 CONSTRAINT [PK_PickupPoints] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Products]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[article] [nvarchar](6) NULL,
	[productName] [nvarchar](255) NULL,
	[unitId] [int] NULL,
	[price] [float] NULL,
	[supplierId] [int] NULL,
	[manufacturerId] [int] NULL,
	[categoryId] [int] NULL,
	[discount] [float] NULL,
	[quantity] [int] NULL,
	[description] [nvarchar](255) NULL,
	[photo] [nvarchar](255) NULL,
 CONSTRAINT [PK_Products] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Suppliers]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Suppliers](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[supplierName] [varchar](50) NULL,
 CONSTRAINT [PK_Suppliers] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Units]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Units](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[unit] [varchar](50) NULL,
 CONSTRAINT [PK_Units] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserRoles]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserRoles](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[role] [varchar](50) NULL,
 CONSTRAINT [PK_UserRoles] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 11.05.2026 17:27:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[roleId] [int] NULL,
	[fullname] [nvarchar](255) NULL,
	[login] [nvarchar](255) NULL,
	[password] [nvarchar](255) NULL,
 CONSTRAINT [PK_Users] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Categories] ON 
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (1, N'Женская обувь
')
GO
INSERT [dbo].[Categories] ([id], [categoryName]) VALUES (2, N'Мужская обувь
')
GO
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO
SET IDENTITY_INSERT [dbo].[Manufacturers] ON 
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (1, N'Kari
')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (2, N'Marco Tozzi
')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (3, N'Рос
')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (4, N'Rieker
')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (5, N'Alessio Nesca
')
GO
INSERT [dbo].[Manufacturers] ([id], [manufacturerName]) VALUES (6, N'CROSBY
')
GO
SET IDENTITY_INSERT [dbo].[Manufacturers] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderDetails] ON 
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (1, 1, 1, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (2, 1, 2, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (3, 2, 3, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (4, 2, 4, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (5, 3, 5, 10)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (6, 3, 6, 10)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (7, 4, 7, 5)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (8, 4, 8, 4)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (9, 5, 1, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (10, 5, 2, 2)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (11, 6, 3, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (12, 6, 4, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (13, 7, 5, 10)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (14, 7, 6, 10)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (15, 8, 7, 5)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (16, 8, 8, 4)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (17, 9, 9, 5)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (18, 9, 10, 1)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (19, 10, 11, 5)
GO
INSERT [dbo].[OrderDetails] ([id], [orderId], [productId], [quantity]) VALUES (20, 10, 12, 5)
GO
SET IDENTITY_INSERT [dbo].[OrderDetails] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (1, CAST(N'2025-02-27T00:00:00.000' AS DateTime), CAST(N'2025-04-20T00:00:00.000' AS DateTime), 1, 4, 901, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (2, CAST(N'2022-09-28T00:00:00.000' AS DateTime), CAST(N'2025-04-21T00:00:00.000' AS DateTime), 11, 1, 902, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (3, CAST(N'2025-03-21T00:00:00.000' AS DateTime), CAST(N'2025-04-22T00:00:00.000' AS DateTime), 2, 2, 903, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (4, CAST(N'2025-02-20T00:00:00.000' AS DateTime), CAST(N'2025-04-23T00:00:00.000' AS DateTime), 11, 3, 904, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (5, CAST(N'2025-03-17T00:00:00.000' AS DateTime), CAST(N'2025-04-24T00:00:00.000' AS DateTime), 2, 4, 905, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (6, CAST(N'2025-03-01T00:00:00.000' AS DateTime), CAST(N'2025-04-25T00:00:00.000' AS DateTime), 15, 1, 906, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (7, CAST(N'2025-02-28T00:00:00.000' AS DateTime), CAST(N'2025-04-26T00:00:00.000' AS DateTime), 3, 2, 907, 1)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (8, CAST(N'2025-03-31T00:00:00.000' AS DateTime), CAST(N'2025-04-27T00:00:00.000' AS DateTime), 19, 3, 908, 2)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (9, CAST(N'2025-04-02T00:00:00.000' AS DateTime), CAST(N'2025-04-28T00:00:00.000' AS DateTime), 5, 4, 909, 2)
GO
INSERT [dbo].[Orders] ([id], [orderDate], [deliveryDate], [pickupPointId], [userId], [code], [statusId]) VALUES (10, CAST(N'2025-04-03T00:00:00.000' AS DateTime), CAST(N'2025-04-29T00:00:00.000' AS DateTime), 19, 4, 910, 2)
GO
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderStatuses] ON 
GO
INSERT [dbo].[OrderStatuses] ([id], [status]) VALUES (1, N'Завершен
')
GO
INSERT [dbo].[OrderStatuses] ([id], [status]) VALUES (2, N'Новый 
')
GO
SET IDENTITY_INSERT [dbo].[OrderStatuses] OFF
GO
SET IDENTITY_INSERT [dbo].[PickupPoints] ON 
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (1, N'420151, г. Лесной, ул. Вишневая, 32')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (2, N'125061, г. Лесной, ул. Подгорная, 8')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (3, N'630370, г. Лесной, ул. Шоссейная, 24')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (4, N'400562, г. Лесной, ул. Зеленая, 32')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (5, N'614510, г. Лесной, ул. Маяковского, 47')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (6, N'410542, г. Лесной, ул. Светлая, 46')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (7, N'620839, г. Лесной, ул. Цветочная, 8')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (8, N'443890, г. Лесной, ул. Коммунистическая, 1')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (9, N'603379, г. Лесной, ул. Спортивная, 46')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (10, N'603721, г. Лесной, ул. Гоголя, 41')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (11, N'410172, г. Лесной, ул. Северная, 13')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (12, N'614611, г. Лесной, ул. Молодежная, 50')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (13, N'454311, г.Лесной, ул. Новая, 19')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (14, N'660007, г.Лесной, ул. Октябрьская, 19')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (15, N'603036, г. Лесной, ул. Садовая, 4')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (16, N'394060, г.Лесной, ул. Фрунзе, 43')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (17, N'410661, г. Лесной, ул. Школьная, 50')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (18, N'625590, г. Лесной, ул. Коммунистическая, 20')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (19, N'625683, г. Лесной, ул. 8 Марта')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (20, N'450983, г.Лесной, ул. Комсомольская, 26')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (21, N'394782, г. Лесной, ул. Чехова, 3')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (22, N'603002, г. Лесной, ул. Дзержинского, 28')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (23, N'450558, г. Лесной, ул. Набережная, 30')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (24, N'344288, г. Лесной, ул. Чехова, 1')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (25, N'614164, г.Лесной,  ул. Степная, 30')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (26, N'394242, г. Лесной, ул. Коммунистическая, 43')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (27, N'660540, г. Лесной, ул. Солнечная, 25')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (28, N'125837, г. Лесной, ул. Шоссейная, 40')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (29, N'125703, г. Лесной, ул. Партизанская, 49')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (30, N'625283, г. Лесной, ул. Победы, 46')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (31, N'614753, г. Лесной, ул. Полевая, 35')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (32, N'426030, г. Лесной, ул. Маяковского, 44')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (33, N'450375, г. Лесной ул. Клубная, 44')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (34, N'625560, г. Лесной, ул. Некрасова, 12')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (35, N'630201, г. Лесной, ул. Комсомольская, 17')
GO
INSERT [dbo].[PickupPoints] ([id], [address]) VALUES (36, N'190949, г. Лесной, ул. Мичурина, 26')
GO
SET IDENTITY_INSERT [dbo].[PickupPoints] OFF
GO
SET IDENTITY_INSERT [dbo].[Products] ON 
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (1, N'А112Т4', N'Ботинки', 1, 4990, 1, 1, 1, 3, 6, N'Женские Ботинки демисезонные kari', N'1.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (2, N'F635R4', N'Ботинки', 1, 3244, 2, 2, 1, 2, 13, N'Ботинки Marco Tozzi женские демисезонные, размер 39, цвет бежевый', N'2.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (3, N'H782T5', N'Туфли', 1, 4499, 1, 1, 2, 4, 5, N'Туфли kari мужские классика MYZ21AW-450A, размер 43, цвет: черный', N'3.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (4, N'G783F5', N'Ботинки', 1, 5900, 1, 3, 2, 2, 8, N'Мужские ботинки Рос-Обувь кожаные с натуральным мехом', N'4.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (5, N'J384T6', N'Ботинки', 1, 3800, 2, 4, 2, 2, 16, N'B3430/14 Полуботинки мужские Rieker', N'5.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (6, N'D572U8', N'Кроссовки', 1, 4100, 2, 3, 2, 3, 6, N'129615-4 Кроссовки мужские', N'6.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (7, N'F572H7', N'Туфли', 1, 2700, 1, 2, 1, 2, 14, N'Туфли Marco Tozzi женские летние, размер 39, цвет черный', N'7.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (8, N'D329H3', N'Полуботинки', 1, 1890, 2, 5, 1, 4, 4, N'Полуботинки Alessio Nesca женские 3-30797-47, размер 37, цвет: бордовый', N'8.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (9, N'B320R5', N'Туфли', 1, 4300, 1, 4, 1, 2, 6, N'Туфли Rieker женские демисезонные, размер 41, цвет коричневый', N'9.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (10, N'G432E4', N'Туфли', 1, 2800, 1, 1, 1, 3, 15, N'Туфли kari женские TR-YR-413017, размер 37, цвет: черный', N'10.jpg')
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (11, N'S213E3', N'Полуботинки', 1, 2156, 2, 6, 2, 3, 6, N'407700/01-01 Полуботинки мужские CROSBY', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (12, N'E482R4', N'Полуботинки', 1, 1800, 1, 1, 1, 2, 14, N'Полуботинки kari женские MYZ20S-149, размер 41, цвет: черный', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (13, N'S634B5', N'Кеды', 1, 5500, 2, 6, 2, 3, 0, N'Кеды Caprice мужские демисезонные, размер 42, цвет черный', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (14, N'K345R4', N'Полуботинки', 1, 2100, 2, 6, 2, 2, 3, N'407700/01-02 Полуботинки мужские CROSBY', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (15, N'O754F4', N'Туфли', 1, 5400, 2, 4, 1, 4, 18, N'Туфли женские демисезонные Rieker артикул 55073-68/37', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (16, N'G531F4', N'Ботинки', 1, 6600, 1, 1, 1, 12, 9, N'Ботинки женские зимние ROMER арт. 893167-01 Черный', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (17, N'J542F5', N'Тапочки', 1, 500, 1, 1, 2, 13, 0, N'Тапочки мужские Арт.70701-55-67син р.41', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (18, N'B431R5', N'Ботинки', 1, 2700, 2, 4, 2, 2, 5, N'Мужские кожаные ботинки/мужские ботинки', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (19, N'P764G4', N'Туфли', 1, 6800, 1, 6, 1, 15, 15, N'Туфли женские, ARGO, размер 38', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (20, N'C436G5', N'Ботинки', 1, 10200, 1, 5, 1, 15, 9, N'Ботинки женские, ARGO, размер 40', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (21, N'F427R5', N'Ботинки', 1, 11800, 2, 4, 1, 15, 11, N'Ботинки на молнии с декоративной пряжкой FRAU', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (22, N'N457T5', N'Полуботинки', 1, 4600, 1, 6, 1, 3, 13, N'Полуботинки Ботинки черные зимние, мех', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (23, N'D364R4', N'Туфли', 1, 12400, 1, 1, 1, 16, 5, N'Туфли Luiza Belly женские Kate-lazo черные из натуральной замши', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (24, N'S326R5', N'Тапочки', 1, 9900, 2, 6, 2, 17, 15, N'Мужские кожаные тапочки "Профиль С.Дали" ', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (25, N'L754R4', N'Полуботинки', 1, 1700, 1, 1, 1, 2, 7, N'Полуботинки kari женские WB2020SS-26, размер 38, цвет: черный', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (26, N'M542T5', N'Кроссовки', 1, 2800, 2, 4, 2, 18, 3, N'Кроссовки мужские TOFA', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (27, N'D268G5', N'Туфли', 1, 4399, 2, 4, 1, 3, 12, N'Туфли Rieker женские демисезонные, размер 36, цвет коричневый', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (28, N'T324F5', N'Сапоги', 1, 4699, 1, 6, 1, 2, 5, N'Сапоги замша Цвет: синий', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (29, N'K358H6', N'Тапочки', 1, 599, 1, 4, 2, 20, 2, N'Тапочки мужские син р.41', NULL)
GO
INSERT [dbo].[Products] ([id], [article], [productName], [unitId], [price], [supplierId], [manufacturerId], [categoryId], [discount], [quantity], [description], [photo]) VALUES (30, N'H535R5', N'Ботинки', 1, 2300, 2, 4, 1, 2, 7, N'Женские Ботинки демисезонные', NULL)
GO
SET IDENTITY_INSERT [dbo].[Products] OFF
GO
SET IDENTITY_INSERT [dbo].[Suppliers] ON 
GO
INSERT [dbo].[Suppliers] ([id], [supplierName]) VALUES (1, N'Kari
')
GO
INSERT [dbo].[Suppliers] ([id], [supplierName]) VALUES (2, N'Обувь для вас
')
GO
SET IDENTITY_INSERT [dbo].[Suppliers] OFF
GO
SET IDENTITY_INSERT [dbo].[Units] ON 
GO
INSERT [dbo].[Units] ([id], [unit]) VALUES (1, N'шт.
')
GO
SET IDENTITY_INSERT [dbo].[Units] OFF
GO
SET IDENTITY_INSERT [dbo].[UserRoles] ON 
GO
INSERT [dbo].[UserRoles] ([id], [role]) VALUES (1, N'Администратор
')
GO
INSERT [dbo].[UserRoles] ([id], [role]) VALUES (2, N'Менеджер
')
GO
INSERT [dbo].[UserRoles] ([id], [role]) VALUES (3, N'Авторизированный клиент
')
GO
SET IDENTITY_INSERT [dbo].[UserRoles] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (1, 1, N'Никифорова Весения Николаевна', N'94d5ous@gmail.com', N'uzWC67')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (2, 1, N'Сазонов Руслан Германович', N'uth4iz@mail.com', N'2L6KZG')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (3, 1, N'Одинцов Серафим Артёмович', N'yzls62@outlook.com', N'JlFRCZ')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (4, 2, N'Степанов Михаил Артёмович', N'1diph5e@tutanota.com', N'8ntwUp')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (5, 2, N'Ворсин Петр Евгеньевич', N'tjde7c@yahoo.com', N'YOyhfR')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (6, 2, N'Старикова Елена Павловна', N'wpmrc3do@tutanota.com', N'RSbvHv')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (7, 3, N'Михайлюк Анна Вячеславовна', N'5d4zbu@tutanota.com', N'rwVDh9')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (8, 3, N'Ситдикова Елена Анатольевна', N'ptec8ym@yahoo.com', N'LdNyos')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (9, 3, N'Ворсин Петр Евгеньевич', N'1qz4kw@mail.com', N'gynQMT')
GO
INSERT [dbo].[Users] ([id], [roleId], [fullname], [login], [password]) VALUES (10, 3, N'Старикова Елена Павловна', N'4np6se@mail.com', N'AtnDjr')
GO
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD  CONSTRAINT [FK_OrderDetails_Orders] FOREIGN KEY([orderId])
REFERENCES [dbo].[Orders] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[OrderDetails] CHECK CONSTRAINT [FK_OrderDetails_Orders]
GO
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD  CONSTRAINT [FK_OrderDetails_Products] FOREIGN KEY([productId])
REFERENCES [dbo].[Products] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[OrderDetails] CHECK CONSTRAINT [FK_OrderDetails_Products]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_OrderStatuses] FOREIGN KEY([statusId])
REFERENCES [dbo].[OrderStatuses] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_OrderStatuses]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_PickupPoints] FOREIGN KEY([pickupPointId])
REFERENCES [dbo].[PickupPoints] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_PickupPoints]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_Users] FOREIGN KEY([userId])
REFERENCES [dbo].[Users] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_Users]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Categories] FOREIGN KEY([categoryId])
REFERENCES [dbo].[Categories] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Categories]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Manufacturers] FOREIGN KEY([manufacturerId])
REFERENCES [dbo].[Manufacturers] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Manufacturers]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Suppliers] FOREIGN KEY([supplierId])
REFERENCES [dbo].[Suppliers] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Suppliers]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Units] FOREIGN KEY([unitId])
REFERENCES [dbo].[Units] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Units]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_UserRoles] FOREIGN KEY([roleId])
REFERENCES [dbo].[UserRoles] ([id])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_UserRoles]
GO
USE [master]
GO
ALTER DATABASE [ShoeStoreBaysurina] SET  READ_WRITE 
GO
