--ALTER TABLE [TEACHER]
--DROP CONSTRAINT FK_TEACHER_POST
--GO
--DROP TABLE [POST]
--GO

--ALTER TABLE [TEACHER]
--DROP COLUMN [IdPost]
--GO

--ALTER TABLE [TEACHER]
--ADD CONSTRAINT CK_TEACHER_HireDate CHECK ([HireDate] >= '19900101')
--GO

--ALTER TABLE [TEACHER]
--ADD CONSTRAINT UQ_TEACHER_Code UNIQUE ([Code])
--GO

--ALTER TABLE [TEACHER]
--ALTER COLUMN [Salary] NUMERIC(6,2)
--GO

--ALTER TABLE [TEACHER]
--ADD CONSTRAINT CK_TEACHER_Salary CHECK ([Salary] >= 1000 AND [Salary] <= 5000)
--GO

--EXEC sp_rename 'TEACHER.Tel', 'Phone', 'COLUMN'
--GO

--ALTER TABLE [TEACHER]
--ALTER COLUMN [Phone] CHAR(11)
--GO

--CREATE TABLE [POST](
--    [Id] INT PRIMARY KEY,
--    [Name] NVARCHAR(20)
--)
--GO

--ALTER TABLE [POST]
--ADD CONSTRAINT CK_POST_Name CHECK ([Name] = N'Профессор' OR [Name] = N'Доцент' OR [Name] = N'Преподаватель' OR [Name] = N'Ассистент')
--GO

--ALTER TABLE [TEACHER]
--ADD CONSTRAINT CK_TEACHER_Name CHECK ([Name] NOT LIKE '%[0-9]%')
--GO

--ALTER TABLE [TEACHER]
--ADD [IdPost] INT
--GO

--ALTER TABLE [TEACHER]
--ADD CONSTRAINT FK_TEACHER_POST FOREIGN KEY ([IdPost]) REFERENCES [POST]([Id])
--GO

--INSERT INTO POST (Id, Name) VALUES (1, N'Профессор');
--INSERT INTO POST (Id, Name) VALUES (2, N'Доцент');
--INSERT INTO POST (Id, Name) VALUES (3, N'Преподаватель');
--INSERT INTO POST (Id, Name) VALUES (4, N'Ассистент');
--INSERT INTO [TEACHER] ([Id], [Name], [Code], [IdPost], [Phone], [Salary], [Rise], [HireDate]) VALUES (1, N'Сидоров', '0123456789', 1, NULL, 1070, 470, '1992-09-01')
--INSERT INTO TEACHER ([Id], [Name], [Code], [IdPost], [Phone], [Salary], [Rise], [HireDate]) VALUES (2, N'Рамишевский', '4567890123', 2, '4567890', 1110, 370, '1998-09-09')
--INSERT INTO TEACHER ([Id], [Name], [Code], [IdPost], [Phone], [Salary], [Rise], [HireDate]) VALUES (3, N'Хоренко', '1234567890', 3, NULL, 2000, 230, '2001-10-10')
--INSERT INTO TEACHER ([Id], [Name], [Code], [IdPost], [Phone], [Salary], [Rise], [HireDate]) VALUES (4, N'Вибровский', '2345678901', 4, NULL, 4000, 170, '2003-09-01')
--INSERT INTO TEACHER ([Id], [Name], [Code], [IdPost], [Phone], [Salary], [Rise], [HireDate]) VALUES (5, N'Воропаев', NULL, 4, NULL, 1500, 150, '2002-09-02')
--INSERT INTO TEACHER ([Id], [Name], [Code], [IdPost], [Phone], [Salary], [Rise], [HireDate]) VALUES (6, N'Кузинцев', '5678901234', 3, '4567890', 3000, 270, '1991-01-01')
--GO

--SELECT * 
--FROM [POST]
--SELECT * 
--FROM [TEACHER]