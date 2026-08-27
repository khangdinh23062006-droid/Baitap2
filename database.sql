CREATE DATABASE BAITAP1;
GO

USE BAITAP1;
GO

CREATE TABLE [User] (
    id INT IDENTITY PRIMARY KEY,
    email NVARCHAR(255) UNIQUE,
    username NVARCHAR(255) UNIQUE,
    fullname NVARCHAR(255),
    password NVARCHAR(255),
    avatar NVARCHAR(255) NULL,
    roleid INT,
    phone NVARCHAR(50) UNIQUE,
    createdDate DATE
);

CREATE TABLE Category (
    cate_id INT IDENTITY(1,1) PRIMARY KEY,
    cate_name NVARCHAR(255) NOT NULL,
    icons NVARCHAR(255) NULL,
    status INT DEFAULT 1
);

CREATE TABLE Video (
    videoId VARCHAR(50) PRIMARY KEY,
    active INT DEFAULT 1,
    description NVARCHAR(MAX),
    poster NVARCHAR(255),
    title NVARCHAR(255),
    views INT DEFAULT 0,
    categoryId INT,
    CONSTRAINT fk_video_category FOREIGN KEY (categoryId) REFERENCES Category(cate_id)
);

INSERT INTO [User] (email, username, fullname, password, roleid, phone, createdDate)
VALUES ('admin@test.com', 'admin', 'Administrator', '123456', 1, '0123456789', GETDATE());

INSERT INTO [User] (email, username, fullname, password, roleid, phone, createdDate)
VALUES ('manager@test.com', 'manager', 'Manager', '123456', 2, '0987654321', GETDATE());

INSERT INTO [User] (email, username, fullname, password, roleid, phone, createdDate)
VALUES ('user@test.com', 'user', 'Normal User', '123456', 3, '0111222333', GETDATE());

INSERT INTO Category (cate_name, icons) VALUES ('Laptop', NULL);
INSERT INTO Category (cate_name, icons) VALUES ('Smartphone', NULL);
