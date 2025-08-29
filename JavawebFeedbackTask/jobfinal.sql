drop database happyJob
Go
create database happyJob
Go
use happyJob 
Go

CREATE TABLE [Role] (
    RoleID INT PRIMARY KEY,
    [Name] VARCHAR(255)
);

CREATE TABLE Account (
    AccountID INT identity(1,1) PRIMARY KEY,
    [Password] VARCHAR(255) NOT NULL,
    Email VARCHAR(255) NOT NULL,
    [Name] VARCHAR(255),
    Dob DATE,
    Gender NVARCHAR(255),
    RoleID INT,
    Status VARCHAR(255),
	Img  VARCHAR(max),
	VerificationCode VARCHAR(255),
    FOREIGN KEY (RoleID) REFERENCES Role(RoleID)
);

CREATE TABLE Wallet (
    WalletID INT identity(1,1) PRIMARY KEY,
    AccountID INT,
    Balance INT,
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(255) 
);

CREATE TABLE Talent (
    TalentID INT identity(1,1) PRIMARY KEY,
    Title NVARCHAR(255),
	Img NVARCHAR(255),
    [Description] NTEXT,
    CreatedAt DATETIME,
    AccountID INT,
    [Status] NVARCHAR(255),
	Reason NVARCHAR(255),
	ApprovedBy Int,
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID),
	FOREIGN KEY (ApprovedBy) REFERENCES Account(AccountID)
);

CREATE TABLE Notifications (
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT,
    TalentID INT,
    [Message] NVARCHAR(255),
	[Status] int,
    CreatedAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID),
    FOREIGN KEY (TalentID) REFERENCES Talent(TalentID)
);

CREATE TABLE Messagess (
    MessageID INT IDENTITY(1,1) PRIMARY KEY,
    SenderID INT,
	ReceiverID INT,
    [Timestamp] DATETIME,
    Content TEXT,
    FOREIGN KEY (SenderID) REFERENCES Account(AccountID),
	FOREIGN KEY (ReceiverID) REFERENCES Account(AccountID),
);

CREATE TABLE Skill (
    SkillID INT PRIMARY KEY,
    [Name] VARCHAR(255)
);

CREATE TABLE UserSkill (
    AccountID INT,
    SkillID INT,
    PRIMARY KEY (AccountID, SkillID),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID),
    FOREIGN KEY (SkillID) REFERENCES Skill(SkillID)
);

CREATE TABLE ServicePackage (
    PacketID INT identity(1,1) PRIMARY KEY,
    TalentID INT,
    Title NVARCHAR(255),
    [Description] NTEXT,
    Price DECIMAL(10, 2),
	Revisions Int,
	[Type] NVARCHAR(255),
    Deadline Int,
    FOREIGN KEY (TalentID) REFERENCES Talent(TalentID)
);

CREATE TABLE Orders (
    OrderID INT identity(1,1) PRIMARY KEY,
    TalentID INT,
    AccountID INT,
	[Timestamp] DATETIME,
    Status NVARCHAR(255),
    FOREIGN KEY (TalentID) REFERENCES Talent(TalentID),
	FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

CREATE TABLE Cart (
    CartID INT PRIMARY KEY,
    AccountID INT,
    TotalPrice DECIMAL(10, 2),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

CREATE TABLE CartItem (
    CartID INT,
    TalentID INT,
    PRIMARY KEY (CartID, TalentID),
    FOREIGN KEY (CartID) REFERENCES Cart(CartID),
    FOREIGN KEY (TalentID) REFERENCES Talent(TalentID)
);

CREATE TABLE Feedback (
    FeedbackID INT PRIMARY KEY,
    Content TEXT,
    AccountID INT,
    TalentID INT,
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID),
    FOREIGN KEY (TalentID) REFERENCES Talent(TalentID)
);

CREATE TABLE Rating (
    RatingID INT PRIMARY KEY,
    TalentID INT,
    Score INT,
    AccountID INT,
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID),
    FOREIGN KEY (TalentID) REFERENCES Talent(TalentID)
);

CREATE TABLE TalentCategory (
    TalentID INT,
    CategoryID INT,
    PRIMARY KEY (TalentID, CategoryID),
    FOREIGN KEY (TalentID) REFERENCES Talent(TalentID),
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);


CREATE TABLE Transactions (
    TransactionID INT identity(1,1) PRIMARY KEY,
    WalletID INT,
    totalPrice INT,
    OrderID INT,
    [Status] VARCHAR(255),
    TransactionDate DATE,
    FOREIGN KEY (WalletID) REFERENCES Wallet(WalletID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

CREATE TABLE SecurityQuestion (
    QuestionID INT PRIMARY KEY,
    QuestionText VARCHAR(255) ,
    [Type] INT -- Type 1, 2, 3, ...
);

CREATE TABLE AccountSecurityQuestion (
    AccountID INT,
    QuestionID INT,
    Answer VARCHAR(255),
    PRIMARY KEY (AccountID, QuestionID, Answer),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID),
    FOREIGN KEY (QuestionID) REFERENCES SecurityQuestion(QuestionID)
);

CREATE TABLE OrderDetail (
    OrderID INT,
    PacketID INT,
    PRIMARY KEY (OrderID, PacketID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (PacketID) REFERENCES ServicePackage(PacketID)
);

Go

CREATE TRIGGER Talent_InsertOrUpdate
ON Talent
AFTER INSERT, UPDATE
AS
BEGIN
    IF (UPDATE(Status) OR UPDATE(Reason))
	AND NOT (UPDATE(Title) 
	OR UPDATE(Img) 
	OR UPDATE(Description) 
	OR UPDATE(CreatedAt) 
	OR UPDATE(AccountID) 
	)
        RETURN;

    DECLARE @Action NVARCHAR(10)

    IF EXISTS (SELECT 1 FROM DELETED)
        SET @Action = 'updated'
    ELSE 
        SET @Action = 'created'

    INSERT INTO Notifications (TalentID, Message,Status, AccountID)
    SELECT
        i.TalentID,
        CONVERT(NVARCHAR(255), ISNULL(a.[Name], 'Unknown')) + ' ' + @Action + ' Talent ' + ': ' + i.Title + ' TalentID: '+ CONVERT(NVARCHAR(10), i.TalentID),
		0,
        ISNULL(i.AccountID, 0)
    FROM INSERTED i
    LEFT JOIN Account a ON i.AccountID = a.AccountID
END;
GO 

CREATE TRIGGER AdminNotification_UpdateTalentStatus
ON Talent
AFTER UPDATE
AS
BEGIN
    IF UPDATE(Status)
    BEGIN
        DECLARE @TalentID INT, @Reason NVARCHAR(255), @Status NVARCHAR(255), @AccountID INT, @ApprovedBy INT, @ApproverName NVARCHAR(255);
        SELECT @TalentID = INSERTED.TalentID, @Reason = INSERTED.Reason, @Status = INSERTED.Status, @AccountID = INSERTED.AccountID, @ApprovedBy = INSERTED.ApprovedBy
        FROM INSERTED;

        -- Lấy tên người duyệt từ ID
        SELECT @ApproverName = [Name] FROM Account WHERE AccountID = @ApprovedBy;

        IF @Status = 'Active'
        BEGIN
            -- Thêm thông báo cho người đăng bài
            INSERT INTO Notifications(AccountID, TalentID, Message, Status , CreatedAt)
            SELECT AccountID, TalentID, 'Talent ' + ': ' + INSERTED.Title + ' TalentID: '+ CONVERT(NVARCHAR(10), INSERTED.TalentID) + ' has been approved','0', GETDATE() FROM INSERTED WHERE TalentID = @TalentID;
            
            -- Xóa lý do khi bài viết được duyệt
            UPDATE Talent
            SET Reason = NULL
            WHERE TalentID = @TalentID;

            -- Thêm thông báo cho người duyệt bài
            IF @ApprovedBy IS NOT NULL
            BEGIN
                INSERT INTO Notifications(AccountID, TalentID, Message, Status, CreatedAt)
                SELECT @ApprovedBy, @TalentID,@ApproverName + ' have approved Talent ' + ': ' + INSERTED.Title + ' TalentID: '+ CONVERT(NVARCHAR(10), INSERTED.TalentID) ,'0',  GETDATE() FROM INSERTED WHERE TalentID = @TalentID;
            END
        END
        ELSE IF @Status = 'Reject'
        BEGIN
            -- Thêm thông báo cho người đăng bài khi bài viết bị từ chối
            INSERT INTO Notifications(AccountID, TalentID, Message, Status, CreatedAt)
            SELECT AccountID, TalentID, 'Talent ' + ': ' + INSERTED.Title + ' TalentID: '+ CONVERT(NVARCHAR(10), INSERTED.TalentID)  + ' has been rejected'+ '. Reason: ' + @Reason ,'0', GETDATE() FROM INSERTED WHERE TalentID = @TalentID;
            
            -- Thêm thông báo cho người duyệt bài
            IF @ApprovedBy IS NOT NULL
            BEGIN
                INSERT INTO Notifications(AccountID, TalentID, Message, Status, CreatedAt)
                SELECT @ApprovedBy, @TalentID, @ApproverName + ' have rejected Talent ' + ': ' + INSERTED.Title + ' TalentID: '+ CONVERT(NVARCHAR(10), INSERTED.TalentID) + '. Reason: ' + @Reason,'0', GETDATE() FROM INSERTED WHERE TalentID = @TalentID;
            END
        END
    END
END;


Go



INSERT INTO [Role] (RoleID, [Name])
VALUES (1, 'Admin'),
       (2, 'Provider'),
       (3, 'Seeker');

-- Thêm tài khoản Admin
INSERT INTO Account ([Password], Email, [Name], Dob, Gender, RoleID, Status)
VALUES 
('123456', 'admin1@example.com', 'Admin1', '1980-01-01', N'Nam', 1, 'Active'),
('123456', 'admin2@example.com', 'Admin2', '1980-01-02', N'Nữ', 1, 'Active'),
('123456', 'provider1@example.com', 'Proder1', '1980-01-03', N'Nam', 2, 'Active'),
('123456', 'provider2@example.com', 'Proder2', '1980-01-04', N'Nữ', 2, 'Active'),
('123456', 'provider3@example.com', 'Proder3', '1980-01-05', N'Nam', 2, 'Pending'),
('123456', 'provider4@example.com', 'Proder4', '1980-01-06', N'Nữ', 2, 'Active'),
('123456', 'provider5@example.com', 'Proder5', '1980-01-07', N'Nam', 2, 'Pending'),
('123456', 'provider6@example.com', 'Proder6', '1980-01-08', N'Nữ', 2, 'Active'),
('123456', 'provider7@example.com', 'Proder7', '1980-01-09', N'Nam', 2, 'Lock'),
('123456', 'provider8@example.com', 'Proder8', '1980-01-10', N'Nữ', 2, 'Active'),
('123456', 'seeker1@example.com', 'Seeker1', '1980-01-11', N'Nam', 3, 'Active'),
('123456', 'seeker2@example.com', 'Seeker2', '1980-01-12', N'Nữ', 3, 'Lock');

INSERT INTO [Talent] ( [Title], [img], [Description], [CreatedAt], [AccountID], [Status])
VALUES 
(N'Dịch vụ thiết kế logo',N'images/img_talent/img1.jpeg', N'Thiết kế logo chuyên nghiệp, sáng tạo', '2024-01-01', 3, 'Pending'),
(N'Dịch vụ viết bài',N'images/img_talent/img2.jpeg', N'Viết bài SEO chất lượng cao', '2024-01-02', 4, 'Pending'),
(N'Dịch vụ dịch thuật',N'images/img_talent/img3.jpeg', N'Dịch thuật tiếng Anh chính xác', '2024-01-03', 5, 'Pending'),
(N'Dịch vụ quảng cáo trên mạng xã hội',N'images/img_talent/img4.jpeg', N'Tăng tương tác cho trang Facebook', '2024-01-04', 6, 'Active'),
(N'Dịch vụ SEO',N'images/img_talent/img5.jpg', N'Tối ưu hóa website cho công cụ tìm kiếm', '2024-01-05', 5, 'Active'),
(N'Dịch vụ thiết kế website',N'images/img_talent/img6.jpeg', N'Thiết kế website responsive, thân thiện với SEO', '2024-01-06', 7, 'Active'),
(N'Dịch vụ viết nội dung',N'images/img_talent/img7.jpeg', N'Viết nội dung website, blog, bài viết', '2024-01-07', 8, 'Active'),
(N'Dịch vụ quảng cáo Google Adwords',N'images/img_talent/img8.jpg', N'Chạy quảng cáo trên Google Adwords', '2024-01-08', 7, 'Active'),
(N'Dịch vụ quảng cáo Facebook Ads',N'images/img_talent/img9.jpg', N'Chạy quảng cáo trên Facebook Ads', '2024-01-09', 3, 'Reject'),
(N'Dịch vụ quản lý mạng xã hội',N'images/img_talent/img10.jpg', N'Quản lý và tăng tương tác cho trang mạng xã hội', '2024-01-10', 4, 'Reject'),
(N'Dịch vụ viết bài PR',N'images/img_talent/img11.jpg', N'Viết bài PR cho doanh nghiệp, sản phẩm', '2024-01-11', 5, 'Reject'),
(N'Dịch vụ tối ưu hóa tốc độ website',N'images/img_talent/img12.jpg', N'Tối ưu hóa tốc độ tải trang website', '2024-01-12', 6, 'Reject');

INSERT INTO ServicePackage ( TalentID, Title, [Description], Price, Revisions, [Type], Deadline)
VALUES 
(1,  N'Gói thiết kế logo', N'Thiết kế logo chuyên nghiệp, sáng tạo', 500.00, 2, 'Basic', 2),
(1,  N'Gói viết bài', N'Viết bài SEO chất lượng cao', 300.00, 3, 'Standard', 3),
(1,  N'Gói dịch thuật', N'Dịch thuật tiếng Anh chính xác', 400.00, 2, 'Premium', 4),
(2,  N'Gói quảng cáo trên mạng xã hội', N'Tăng tương tác cho trang Facebook', 600.00, 3, 'Basic',5),
(2,  N'Gói SEO', N'Tối ưu hóa website cho công cụ tìm kiếm', 700.00, 2, 'Standard', 3),
(2,  N'Gói thiết kế website', N'Thiết kế website responsive, thân thiện với SEO', 800.00, 3, 'Premium', 4),
(3,  N'Gói viết nội dung', N'Viết nội dung website, blog, bài viết', 900.00, 2, 'Basic', 5),
(3,  N'Gói quảng cáo Google Adwords', N'Chạy quảng cáo trên Google Adwords', 1000.00, 3, 'Standard', 6),
(3,  N'Gói quảng cáo Facebook Ads', N'Chạy quảng cáo trên Facebook Ads', 1100.00, 2, 'Premium', 2),
(4, N'Gói quản lý mạng xã hội', N'Quản lý và tăng tương tác cho trang mạng xã hội', 1200.00, 3, 'Basic', 1),
(4, N'Gói viết bài PR', N'Viết bài PR cho doanh nghiệp, sản phẩm', 1300.00, 2, 'Standard',3),
(4, N'Gói tối ưu hóa tốc độ website', N'Tối ưu hóa tốc độ tải trang website', 1400.00, 1, 'Premium',4),
(5,  N'Gói thiết kế logo', N'Thiết kế logo chuyên nghiệp, sáng tạo', 500.00, 2, 'Basic', 2),
(5,  N'Gói viết bài', N'Viết bài SEO chất lượng cao', 300.00, 3, 'Standard', 3),
(5,  N'Gói dịch thuật', N'Dịch thuật tiếng Anh chính xác', 400.00, 2, 'Premium', 4),
(6,  N'Gói quảng cáo trên mạng xã hội', N'Tăng tương tác cho trang Facebook', 600.00, 3, 'Basic',5),
(6,  N'Gói SEO', N'Tối ưu hóa website cho công cụ tìm kiếm', 700.00, 2, 'Standard', 3),
(6,  N'Gói thiết kế website', N'Thiết kế website responsive, thân thiện với SEO', 800.00, 3, 'Premium', 4),
(7,  N'Gói viết nội dung', N'Viết nội dung website, blog, bài viết', 900.00, 2, 'Basic', 5),
(7,  N'Gói quảng cáo Google Adwords', N'Chạy quảng cáo trên Google Adwords', 1000.00, 3, 'Standard', 6),
(7,  N'Gói quảng cáo Facebook Ads', N'Chạy quảng cáo trên Facebook Ads', 1100.00, 2, 'Premium', 2),
(8, N'Gói quản lý mạng xã hội', N'Quản lý và tăng tương tác cho trang mạng xã hội', 1200.00, 3, 'Basic', 1),
(8, N'Gói viết bài PR', N'Viết bài PR cho doanh nghiệp, sản phẩm', 1300.00, 2, 'Standard',3),
(8, N'Gói tối ưu hóa tốc độ website', N'Tối ưu hóa tốc độ tải trang website', 1400.00, 1, 'Premium',4);

INSERT INTO Orders ( TalentID, AccountID, [Timestamp], Status)
VALUES 
(1,  2, '2024-01-01 10:00:00', N'Hoàn thành'),
(2,  2, '2024-01-02 11:00:00', N'Đang thực hiện'),
(3,  3, '2024-01-03 12:00:00', N'Chưa bắt đầu'),
(4,  4, '2024-01-04 13:00:00', N'Hoàn thành'),
(5,  5, '2024-01-05 14:00:00', N'Đang thực hiện'),
(6,  6, '2024-01-06 15:00:00', N'Chưa bắt đầu'),
(7,  7, '2024-01-07 16:00:00', N'Hoàn thành'),
(8,  8, '2024-01-08 17:00:00', N'Đang thực hiện'),
(9,  9, '2024-01-09 18:00:00', N'Chưa bắt đầu'),
(10, 10, '2024-01-10 19:00:00', N'Hoàn thành'),
(11, 11, '2024-01-11 20:00:00', N'Đang thực hiện'),
(12, 12, '2024-01-12 21:00:00', N'Chưa bắt đầu');


INSERT INTO Messagess (SenderID, ReceiverID, [Timestamp], Content)
VALUES 
( 1, 2, GETDATE(), N'Hello, how are you?'),
( 1, 3, GETDATE(), N'Hello, how are you?'),
( 1, 4, GETDATE(), N'Hello, how are you?'),
( 1, 5, GETDATE(), N'Hello, how are you?'),
( 1, 6, GETDATE(), N'Hello, how are you?'),
(2, 1, DATEADD(MINUTE, 5, GETDATE()), N'I am fine, thank you!'),
(1, 2, DATEADD(MINUTE, 10, GETDATE()), N'Great to hear that!'),
(3, 4, GETDATE(), N'Hi, are you available for a meeting?'),
(4, 3, DATEADD(MINUTE, 3, GETDATE()), N'Yes, I am available.'),
(5, 6, GETDATE(), N'Can we discuss the project?'),
(6, 5, DATEADD(MINUTE, 2, GETDATE()), N'Sure, I am free now.'),
(5, 6, DATEADD(MINUTE, 4, GETDATE()), N'Great, let''s start.'),
(7, 8, GETDATE(), N'Are you coming to the meeting?'),
( 8, 7, DATEADD(MINUTE, 1, GETDATE()), N'Yes, I will be there in 5 minutes.'),
( 9, 10, GETDATE(), N'Hello, how was your day?'),
( 10, 9, DATEADD(MINUTE, 3, GETDATE()), N'It was good. How about yours?'),
( 9, 10, DATEADD(MINUTE, 5, GETDATE()), N'Mine was fine too. Thanks for asking.');


INSERT INTO Wallet (AccountID, Balance)
VALUES 
(2, 2000), 
(3, 1500), 
(4, 1800), 
(5, 2200),
(6, 1900), 
(7, 2100), 
(8, 2400), 
(9, 1700), 
(10, 2300);

INSERT INTO Transactions (WalletID, totalPrice, OrderID, [Status], TransactionDate)
VALUES 
(2, 300, 2, 'Processing', '2024-01-02'),
(3, 400, 3, 'Pending', '2024-01-03'),
(4, 600, 4, 'Completed', '2024-01-04'),
(5, 700, 5, 'Processing', '2024-01-05'),
(6, 800, 6, 'Pending', '2024-01-06'),
(7, 900, 7, 'Completed', '2024-01-07'),
(8, 1000, 8, 'Processing', '2024-01-08'),
(9, 1100, 9, 'Pending', '2024-01-09');