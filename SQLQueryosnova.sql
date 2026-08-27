USE [master]
GO

CREATE DATABASE [Teachers]
GO

USE [Teachers]
GO

CREATE TABLE [POST](
    [Id] INT PRIMARY KEY,
    [Name] NVARCHAR(20)
)
GO

CREATE TABLE [TEACHER](
    [Id] INT PRIMARY KEY,
    [Name] NVARCHAR(15),
    [Code] CHAR(10),
    [IdPost] INT,
    [Tel] CHAR(7),
    [Salary] INT,
    [Rise] NUMERIC(6,2),
    [HireDate] DATETIME,
    CONSTRAINT FK_TEACHER_POST FOREIGN KEY ([IdPost]) REFERENCES [POST]([Id])
)
GO