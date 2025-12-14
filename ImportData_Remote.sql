-- ========================================
-- Автоматически сгенерированный скрипт импорта данных
-- ========================================

USE AdsServiceDB;
GO

-- Добавление пользователей
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user18')
    INSERT INTO Users (Login, Password) VALUES (N'user18', N'pass18');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user9')
    INSERT INTO Users (Login, Password) VALUES (N'user9', N'pass9');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user16')
    INSERT INTO Users (Login, Password) VALUES (N'user16', N'pass16');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user19')
    INSERT INTO Users (Login, Password) VALUES (N'user19', N'pass19');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user12')
    INSERT INTO Users (Login, Password) VALUES (N'user12', N'pass12');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user5')
    INSERT INTO Users (Login, Password) VALUES (N'user5', N'pass5');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user2')
    INSERT INTO Users (Login, Password) VALUES (N'user2', N'pass2');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user15')
    INSERT INTO Users (Login, Password) VALUES (N'user15', N'pass15');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user14')
    INSERT INTO Users (Login, Password) VALUES (N'user14', N'pass14');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user4')
    INSERT INTO Users (Login, Password) VALUES (N'user4', N'pass4');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user1')
    INSERT INTO Users (Login, Password) VALUES (N'user1', N'pass1');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user17')
    INSERT INTO Users (Login, Password) VALUES (N'user17', N'pass17');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user6')
    INSERT INTO Users (Login, Password) VALUES (N'user6', N'pass6');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user7')
    INSERT INTO Users (Login, Password) VALUES (N'user7', N'pass7');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user20')
    INSERT INTO Users (Login, Password) VALUES (N'user20', N'pass20');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user3')
    INSERT INTO Users (Login, Password) VALUES (N'user3', N'pass3');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user13')
    INSERT INTO Users (Login, Password) VALUES (N'user13', N'pass13');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user10')
    INSERT INTO Users (Login, Password) VALUES (N'user10', N'pass10');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user11')
    INSERT INTO Users (Login, Password) VALUES (N'user11', N'pass11');
IF NOT EXISTS (SELECT 1 FROM Users WHERE Login = N'user8')
    INSERT INTO Users (Login, Password) VALUES (N'user8', N'pass8');
GO

-- Добавление городов
IF NOT EXISTS (SELECT 1 FROM Cities WHERE CityName = N'Новосибирск')
    INSERT INTO Cities (CityName) VALUES (N'Новосибирск');
IF NOT EXISTS (SELECT 1 FROM Cities WHERE CityName = N'Москва')
    INSERT INTO Cities (CityName) VALUES (N'Москва');
IF NOT EXISTS (SELECT 1 FROM Cities WHERE CityName = N'Казань')
    INSERT INTO Cities (CityName) VALUES (N'Казань');
IF NOT EXISTS (SELECT 1 FROM Cities WHERE CityName = N'Екатеринбург')
    INSERT INTO Cities (CityName) VALUES (N'Екатеринбург');
IF NOT EXISTS (SELECT 1 FROM Cities WHERE CityName = N'Санкт-Петербург')
    INSERT INTO Cities (CityName) VALUES (N'Санкт-Петербург');
GO

-- Добавление категорий
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName = N'Недвижимость')
    INSERT INTO Categories (CategoryName) VALUES (N'Недвижимость');
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName = N'Услуги')
    INSERT INTO Categories (CategoryName) VALUES (N'Услуги');
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName = N'Электроника')
    INSERT INTO Categories (CategoryName) VALUES (N'Электроника');
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName = N'Авто')
    INSERT INTO Categories (CategoryName) VALUES (N'Авто');
IF NOT EXISTS (SELECT 1 FROM Categories WHERE CategoryName = N'Одежда')
    INSERT INTO Categories (CategoryName) VALUES (N'Одежда');
GO

-- Добавление типов объявлений
IF NOT EXISTS (SELECT 1 FROM AdTypes WHERE AdTypeName = N'Продажа')
    INSERT INTO AdTypes (AdTypeName) VALUES (N'Продажа');
IF NOT EXISTS (SELECT 1 FROM AdTypes WHERE AdTypeName = N'Услуга')
    INSERT INTO AdTypes (AdTypeName) VALUES (N'Услуга');
IF NOT EXISTS (SELECT 1 FROM AdTypes WHERE AdTypeName = N'Аренда')
    INSERT INTO AdTypes (AdTypeName) VALUES (N'Аренда');
GO

-- Добавление статусов
IF NOT EXISTS (SELECT 1 FROM AdStatuses WHERE AdStatusName = N'Активно')
    INSERT INTO AdStatuses (AdStatusName) VALUES (N'Активно');
IF NOT EXISTS (SELECT 1 FROM AdStatuses WHERE AdStatusName = N'Завершено')
    INSERT INTO AdStatuses (AdStatusName) VALUES (N'Завершено');
GO

-- Добавление объявлений
DECLARE @UserID INT, @CityID INT, @CategoryID INT, @AdTypeID INT, @AdStatusID INT;


-- Объявление #1
SELECT @UserID = UserID FROM Users WHERE Login = N'user18';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Недвижимость';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продажа дома', N'Участок 10 соток, все коммуникации', '2025-05-04', 21362, NULL);

-- Объявление #2
SELECT @UserID = UserID FROM Users WHERE Login = N'user9';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Уборка квартир', N'Генеральная уборка, моем окна', '2025-04-26', 87371, 8737.10);

-- Объявление #3
SELECT @UserID = UserID FROM Users WHERE Login = N'user16';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Казань';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Уборка квартир', N'Генеральная уборка, моем окна', '2025-03-09', 85947, 8594.70);

-- Объявление #4
SELECT @UserID = UserID FROM Users WHERE Login = N'user19';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Электроника';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам iPhone 13', N'Состояние отличное, полный комплект', '2025-04-19', 47780, NULL);

-- Объявление #5
SELECT @UserID = UserID FROM Users WHERE Login = N'user12';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Екатеринбург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам ВАЗ 2107', N'Хорошее состояние, новая резина', '2025-03-25', 51527, NULL);

-- Объявление #6
SELECT @UserID = UserID FROM Users WHERE Login = N'user5';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Услуги электрика', N'Быстро и качественно. Гарантия.', '2025-03-08', 25184, NULL);

-- Объявление #7
SELECT @UserID = UserID FROM Users WHERE Login = N'user2';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Санкт-Петербург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам ВАЗ 2107', N'Хорошее состояние, новая резина', '2025-03-09', 89389, NULL);

-- Объявление #8
SELECT @UserID = UserID FROM Users WHERE Login = N'user18';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Недвижимость';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Сдам квартиру', N'2-комнатная, рядом с метро', '2025-03-28', 64047, NULL);

-- Объявление #9
SELECT @UserID = UserID FROM Users WHERE Login = N'user15';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Екатеринбург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Одежда';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам куртку', N'Новая зимняя куртка, размер M', '2025-03-19', 39483, NULL);

-- Объявление #10
SELECT @UserID = UserID FROM Users WHERE Login = N'user14';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-03-18', 41496, NULL);

-- Объявление #11
SELECT @UserID = UserID FROM Users WHERE Login = N'user4';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Санкт-Петербург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-04-09', 28813, 2881.30);

-- Объявление #12
SELECT @UserID = UserID FROM Users WHERE Login = N'user5';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Казань';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Услуги электрика', N'Быстро и качественно. Гарантия.', '2025-03-23', 1808, NULL);

-- Объявление #13
SELECT @UserID = UserID FROM Users WHERE Login = N'user1';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Санкт-Петербург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Электроника';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам iPhone 13', N'Состояние отличное, полный комплект', '2025-04-30', 26117, 2611.70);

-- Объявление #14
SELECT @UserID = UserID FROM Users WHERE Login = N'user16';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Казань';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Услуги электрика', N'Быстро и качественно. Гарантия.', '2025-04-10', 73353, NULL);

-- Объявление #15
SELECT @UserID = UserID FROM Users WHERE Login = N'user19';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Услуги электрика', N'Быстро и качественно. Гарантия.', '2025-03-20', 20177, 2017.70);

-- Объявление #16
SELECT @UserID = UserID FROM Users WHERE Login = N'user17';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-03-17', 27648, NULL);

-- Объявление #17
SELECT @UserID = UserID FROM Users WHERE Login = N'user18';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Екатеринбург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Одежда';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам куртку', N'Новая зимняя куртка, размер M', '2025-04-30', 10129, NULL);

-- Объявление #18
SELECT @UserID = UserID FROM Users WHERE Login = N'user18';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Электроника';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Ноутбук Acer', N'Core i7, SSD 512 ГБ, как новый', '2025-04-14', 29522, NULL);

-- Объявление #19
SELECT @UserID = UserID FROM Users WHERE Login = N'user6';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-03-15', 40477, NULL);

-- Объявление #20
SELECT @UserID = UserID FROM Users WHERE Login = N'user6';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Одежда';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Джинсы мужские', N'Состояние хорошее, размер 32', '2025-03-21', 50531, 5053.10);

-- Объявление #21
SELECT @UserID = UserID FROM Users WHERE Login = N'user15';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-04-15', 60821, NULL);

-- Объявление #22
SELECT @UserID = UserID FROM Users WHERE Login = N'user4';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Недвижимость';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продажа дома', N'Участок 10 соток, все коммуникации', '2025-05-03', 34058, NULL);

-- Объявление #23
SELECT @UserID = UserID FROM Users WHERE Login = N'user6';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Казань';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Недвижимость';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продажа дома', N'Участок 10 соток, все коммуникации', '2025-04-30', 31878, 3187.80);

-- Объявление #24
SELECT @UserID = UserID FROM Users WHERE Login = N'user17';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Электроника';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам iPhone 13', N'Состояние отличное, полный комплект', '2025-04-07', 61358, 6135.80);

-- Объявление #25
SELECT @UserID = UserID FROM Users WHERE Login = N'user12';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам ВАЗ 2107', N'Хорошее состояние, новая резина', '2025-03-07', 81792, 8179.20);

-- Объявление #26
SELECT @UserID = UserID FROM Users WHERE Login = N'user19';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Казань';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Услуги электрика', N'Быстро и качественно. Гарантия.', '2025-04-24', 11113, 1111.30);

-- Объявление #27
SELECT @UserID = UserID FROM Users WHERE Login = N'user7';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Екатеринбург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-03-07', 70726, NULL);

-- Объявление #28
SELECT @UserID = UserID FROM Users WHERE Login = N'user20';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Услуги электрика', N'Быстро и качественно. Гарантия.', '2025-03-19', 65931, NULL);

-- Объявление #29
SELECT @UserID = UserID FROM Users WHERE Login = N'user5';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Уборка квартир', N'Генеральная уборка, моем окна', '2025-03-20', 57170, 5717.00);

-- Объявление #30
SELECT @UserID = UserID FROM Users WHERE Login = N'user16';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Казань';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Услуги электрика', N'Быстро и качественно. Гарантия.', '2025-04-02', 29335, NULL);

-- Объявление #31
SELECT @UserID = UserID FROM Users WHERE Login = N'user6';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-04-26', 15509, 1550.90);

-- Объявление #32
SELECT @UserID = UserID FROM Users WHERE Login = N'user1';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Санкт-Петербург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Одежда';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам куртку', N'Новая зимняя куртка, размер M', '2025-03-11', 22767, NULL);

-- Объявление #33
SELECT @UserID = UserID FROM Users WHERE Login = N'user5';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Екатеринбург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Одежда';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Джинсы мужские', N'Состояние хорошее, размер 32', '2025-03-08', 1484, NULL);

-- Объявление #34
SELECT @UserID = UserID FROM Users WHERE Login = N'user7';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Екатеринбург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Уборка квартир', N'Генеральная уборка, моем окна', '2025-04-29', 77129, 7712.90);

-- Объявление #35
SELECT @UserID = UserID FROM Users WHERE Login = N'user3';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Казань';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Электроника';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Ноутбук Acer', N'Core i7, SSD 512 ГБ, как новый', '2025-05-01', 51598, NULL);

-- Объявление #36
SELECT @UserID = UserID FROM Users WHERE Login = N'user5';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Казань';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Электроника';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам iPhone 13', N'Состояние отличное, полный комплект', '2025-03-30', 33265, NULL);

-- Объявление #37
SELECT @UserID = UserID FROM Users WHERE Login = N'user13';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Екатеринбург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Уборка квартир', N'Генеральная уборка, моем окна', '2025-03-12', 95719, 9571.90);

-- Объявление #38
SELECT @UserID = UserID FROM Users WHERE Login = N'user10';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-04-30', 88532, NULL);

-- Объявление #39
SELECT @UserID = UserID FROM Users WHERE Login = N'user13';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Недвижимость';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Продажа';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Сдам квартиру', N'2-комнатная, рядом с метро', '2025-03-20', 82786, 8278.60);

-- Объявление #40
SELECT @UserID = UserID FROM Users WHERE Login = N'user13';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Санкт-Петербург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Уборка квартир', N'Генеральная уборка, моем окна', '2025-03-08', 22411, 2241.10);

-- Объявление #41
SELECT @UserID = UserID FROM Users WHERE Login = N'user11';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-04-10', 13740, NULL);

-- Объявление #42
SELECT @UserID = UserID FROM Users WHERE Login = N'user2';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Екатеринбург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-04-28', 2132, NULL);

-- Объявление #43
SELECT @UserID = UserID FROM Users WHERE Login = N'user20';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Услуги электрика', N'Быстро и качественно. Гарантия.', '2025-04-18', 13627, 1362.70);

-- Объявление #44
SELECT @UserID = UserID FROM Users WHERE Login = N'user18';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Услуги';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Уборка квартир', N'Генеральная уборка, моем окна', '2025-04-13', 79256, NULL);

-- Объявление #45
SELECT @UserID = UserID FROM Users WHERE Login = N'user17';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Санкт-Петербург';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продам ВАЗ 2107', N'Хорошее состояние, новая резина', '2025-03-29', 33644, 3364.40);

-- Объявление #46
SELECT @UserID = UserID FROM Users WHERE Login = N'user3';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Казань';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Недвижимость';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Продажа дома', N'Участок 10 соток, все коммуникации', '2025-03-25', 28414, NULL);

-- Объявление #47
SELECT @UserID = UserID FROM Users WHERE Login = N'user2';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Электроника';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Ноутбук Acer', N'Core i7, SSD 512 ГБ, как новый', '2025-04-16', 6426, 642.60);

-- Объявление #48
SELECT @UserID = UserID FROM Users WHERE Login = N'user8';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Одежда';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Джинсы мужские', N'Состояние хорошее, размер 32', '2025-04-01', 10988, NULL);

-- Объявление #49
SELECT @UserID = UserID FROM Users WHERE Login = N'user2';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Москва';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Авто';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Услуга';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Активно';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Аренда авто', N'Почасовая аренда, документы в порядке', '2025-04-03', 11283, NULL);

-- Объявление #50
SELECT @UserID = UserID FROM Users WHERE Login = N'user14';
SELECT @CityID = CityID FROM Cities WHERE CityName = N'Новосибирск';
SELECT @CategoryID = CategoryID FROM Categories WHERE CategoryName = N'Недвижимость';
SELECT @AdTypeID = AdTypeID FROM AdTypes WHERE AdTypeName = N'Аренда';
SELECT @AdStatusID = AdStatusID FROM AdStatuses WHERE AdStatusName = N'Завершено';

INSERT INTO Ads (UserID, CityID, CategoryID, AdTypeID, AdStatusID, Title, Description, PostDate, Price, Profit)
VALUES (@UserID, @CityID, @CategoryID, @AdTypeID, @AdStatusID, 
        N'Сдам квартиру', N'2-комнатная, рядом с метро', '2025-04-11', 96721, 9672.10);

GO

-- Обновление общей прибыли пользователей
UPDATE Users
SET TotalProfit = (
    SELECT ISNULL(SUM(Profit), 0)
    FROM Ads
    WHERE Ads.UserID = Users.UserID AND Profit IS NOT NULL
);
GO

-- Проверка импортированных данных
SELECT 'Пользователи' AS Таблица, COUNT(*) AS Количество FROM Users
UNION ALL
SELECT 'Города', COUNT(*) FROM Cities
UNION ALL
SELECT 'Категории', COUNT(*) FROM Categories
UNION ALL
SELECT 'Типы объявлений', COUNT(*) FROM AdTypes
UNION ALL
SELECT 'Статусы', COUNT(*) FROM AdStatuses
UNION ALL
SELECT 'Объявления', COUNT(*) FROM Ads;

PRINT 'Импорт данных завершен успешно!';
