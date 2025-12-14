-- ===============================================================
-- СКРИПТ СОЗДАНИЯ БД ДЛЯ УДАЛЕННОГО СЕРВЕРА bd-kip.fa.ru
-- Пользователь: sa / Пароль: 1qaz!QAZ
-- ===============================================================

USE master;
GO

-- Удаляем БД если существует
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'AdsServiceDB')
BEGIN
    ALTER DATABASE AdsServiceDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE AdsServiceDB;
END
GO

-- Создаем новую БД
CREATE DATABASE AdsServiceDB;
GO

-- Переключаемся на созданную БД
USE AdsServiceDB;
GO

-- ===============================================================
-- СОЗДАНИЕ ТАБЛИЦ
-- ===============================================================

-- Таблица пользователей
CREATE TABLE Users (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    Login NVARCHAR(50) NOT NULL UNIQUE,
    Password NVARCHAR(50) NOT NULL,
    TotalProfit DECIMAL(18,2) NOT NULL DEFAULT 0,
    CONSTRAINT CHK_Users_TotalProfit CHECK (TotalProfit >= 0)
);

-- Таблица городов
CREATE TABLE Cities (
    CityID INT PRIMARY KEY IDENTITY(1,1),
    CityName NVARCHAR(100) NOT NULL UNIQUE
);

-- Таблица категорий
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName NVARCHAR(100) NOT NULL UNIQUE
);

-- Таблица типов объявлений
CREATE TABLE AdTypes (
    AdTypeID INT PRIMARY KEY IDENTITY(1,1),
    AdTypeName NVARCHAR(50) NOT NULL UNIQUE
);

-- Таблица статусов объявлений
CREATE TABLE AdStatuses (
    AdStatusID INT PRIMARY KEY IDENTITY(1,1),
    AdStatusName NVARCHAR(50) NOT NULL UNIQUE
);

-- Таблица объявлений
CREATE TABLE Ads (
    AdID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    CityID INT NOT NULL,
    CategoryID INT NOT NULL,
    AdTypeID INT NOT NULL,
    AdStatusID INT NOT NULL,
    Title NVARCHAR(200) NOT NULL,
    Description NVARCHAR(MAX) NOT NULL,
    PostDate DATE NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    Profit DECIMAL(18,2) NULL,
    PhotoPath NVARCHAR(500) NULL,
    CONSTRAINT FK_Ads_Users FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    CONSTRAINT FK_Ads_Cities FOREIGN KEY (CityID) REFERENCES Cities(CityID),
    CONSTRAINT FK_Ads_Categories FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    CONSTRAINT FK_Ads_AdTypes FOREIGN KEY (AdTypeID) REFERENCES AdTypes(AdTypeID),
    CONSTRAINT FK_Ads_AdStatuses FOREIGN KEY (AdStatusID) REFERENCES AdStatuses(AdStatusID),
    CONSTRAINT CHK_Ads_Price CHECK (Price >= 0),
    CONSTRAINT CHK_Ads_Profit CHECK (Profit >= 0 OR Profit IS NULL)
);

-- ===============================================================
-- СОЗДАНИЕ ИНДЕКСОВ
-- ===============================================================

CREATE INDEX IX_Ads_UserID ON Ads(UserID);
CREATE INDEX IX_Ads_CityID ON Ads(CityID);
CREATE INDEX IX_Ads_CategoryID ON Ads(CategoryID);
CREATE INDEX IX_Ads_AdTypeID ON Ads(AdTypeID);
CREATE INDEX IX_Ads_AdStatusID ON Ads(AdStatusID);
CREATE INDEX IX_Ads_PostDate ON Ads(PostDate);

-- ===============================================================
-- ЗАПОЛНЕНИЕ СПРАВОЧНИКОВ
-- ===============================================================

-- Статусы
INSERT INTO AdStatuses (AdStatusName) VALUES 
    (N'Активно'),
    (N'Завершено');

-- Типы объявлений
INSERT INTO AdTypes (AdTypeName) VALUES 
    (N'Продажа'),
    (N'Покупка'),
    (N'Аренда'),
    (N'Услуга');

-- Города
INSERT INTO Cities (CityName) VALUES 
    (N'Москва'),
    (N'Санкт-Петербург'),
    (N'Казань'),
    (N'Екатеринбург'),
    (N'Новосибирск');

-- Категории
INSERT INTO Categories (CategoryName) VALUES 
    (N'Электроника'),
    (N'Недвижимость'),
    (N'Транспорт'),
    (N'Одежда'),
    (N'Услуги');

-- ===============================================================
-- СОЗДАНИЕ ПРЕДСТАВЛЕНИЯ
-- ===============================================================

CREATE VIEW V_AdsDetails AS
SELECT 
    a.AdID,
    a.UserID,
    u.Login AS UserLogin,
    a.CityID,
    c.CityName,
    a.CategoryID,
    cat.CategoryName,
    a.AdTypeID,
    at.AdTypeName,
    a.AdStatusID,
    ast.AdStatusName,
    a.Title,
    a.Description,
    a.PostDate,
    a.Price,
    a.Profit,
    a.PhotoPath
FROM Ads a
INNER JOIN Users u ON a.UserID = u.UserID
INNER JOIN Cities c ON a.CityID = c.CityID
INNER JOIN Categories cat ON a.CategoryID = cat.CategoryID
INNER JOIN AdTypes at ON a.AdTypeID = at.AdTypeID
INNER JOIN AdStatuses ast ON a.AdStatusID = ast.AdStatusID;
GO

-- ===============================================================
-- СОЗДАНИЕ ХРАНИМЫХ ПРОЦЕДУР
-- ===============================================================

-- Процедура завершения объявления
CREATE PROCEDURE SP_CompleteAd
    @AdID INT,
    @Profit DECIMAL(18,2)
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @UserID INT;
    DECLARE @CompletedStatusID INT;
    
    BEGIN TRANSACTION;
    
    BEGIN TRY
        -- Получаем ID статуса "Завершено"
        SELECT @CompletedStatusID = AdStatusID 
        FROM AdStatuses 
        WHERE AdStatusName = N'Завершено';
        
        -- Получаем ID пользователя
        SELECT @UserID = UserID 
        FROM Ads 
        WHERE AdID = @AdID;
        
        -- Обновляем объявление
        UPDATE Ads 
        SET AdStatusID = @CompletedStatusID,
            Profit = @Profit
        WHERE AdID = @AdID;
        
        -- Обновляем общую прибыль пользователя
        UPDATE Users 
        SET TotalProfit = TotalProfit + @Profit
        WHERE UserID = @UserID;
        
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- Процедура получения объявлений с фильтрацией
CREATE PROCEDURE SP_GetAds
    @SearchText NVARCHAR(200) = NULL,
    @CityID INT = NULL,
    @CategoryID INT = NULL,
    @AdTypeID INT = NULL,
    @AdStatusID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        a.AdID,
        a.UserID,
        u.Login AS UserLogin,
        a.CityID,
        c.CityName,
        a.CategoryID,
        cat.CategoryName,
        a.AdTypeID,
        at.AdTypeName,
        a.AdStatusID,
        ast.AdStatusName,
        a.Title,
        a.Description,
        a.PostDate,
        a.Price,
        a.Profit,
        a.PhotoPath
    FROM Ads a
    INNER JOIN Users u ON a.UserID = u.UserID
    INNER JOIN Cities c ON a.CityID = c.CityID
    INNER JOIN Categories cat ON a.CategoryID = cat.CategoryID
    INNER JOIN AdTypes at ON a.AdTypeID = at.AdTypeID
    INNER JOIN AdStatuses ast ON a.AdStatusID = ast.AdStatusID
    WHERE 
        (@SearchText IS NULL OR a.Title LIKE '%' + @SearchText + '%' OR a.Description LIKE '%' + @SearchText + '%')
        AND (@CityID IS NULL OR a.CityID = @CityID)
        AND (@CategoryID IS NULL OR a.CategoryID = @CategoryID)
        AND (@AdTypeID IS NULL OR a.AdTypeID = @AdTypeID)
        AND (@AdStatusID IS NULL OR a.AdStatusID = @AdStatusID)
    ORDER BY a.PostDate DESC;
END;
GO

-- ===============================================================
-- ПРОВЕРКА СОЗДАНИЯ СТРУКТУРЫ
-- ===============================================================

PRINT '========================================';
PRINT 'База данных AdsServiceDB создана успешно!';
PRINT '========================================';
PRINT 'Таблицы:';
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE';
PRINT '========================================';
GO
