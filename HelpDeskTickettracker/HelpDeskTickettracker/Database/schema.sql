
USE HelpDesk;
GO

-- 1. USERS TABLE
CREATE TABLE Users
(
    UserID INT IDENTITY(1,1) PRIMARY KEY,

    Name NVARCHAR(100) NOT NULL,

    Email NVARCHAR(150) NOT NULL UNIQUE,

    Role NVARCHAR(20) NOT NULL,

    CONSTRAINT CK_Users_Role
    CHECK (Role IN ('Employee', 'Technician'))
);
GO

-- 2. CATEGORIES TABLE
CREATE TABLE Categories
(
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,

    CategoryName NVARCHAR(50) NOT NULL UNIQUE
);
GO

-- 3. TICKETS TABLE
CREATE TABLE Tickets
(
    TicketID INT IDENTITY(1001,1) PRIMARY KEY,

    Title NVARCHAR(150) NOT NULL,

    Description NVARCHAR(2000) NOT NULL,

    CategoryID INT NOT NULL,

    SubmittedBy INT NOT NULL,

    AssignedTo INT NULL,

    Priority NVARCHAR(20) NOT NULL,

    Status NVARCHAR(20) NOT NULL
        DEFAULT 'Open',

    CreatedDate DATETIME2 NOT NULL
        DEFAULT SYSDATETIME(),

    ClosedDate DATETIME2 NULL,

    CONSTRAINT FK_Tickets_Categories
    FOREIGN KEY (CategoryID)
    REFERENCES Categories(CategoryID),

    CONSTRAINT FK_Tickets_Submitter
    FOREIGN KEY (SubmittedBy)
    REFERENCES Users(UserID),

    CONSTRAINT FK_Tickets_Assignee
    FOREIGN KEY (AssignedTo)
    REFERENCES Users(UserID),

    CONSTRAINT CK_Tickets_Priority
    CHECK (Priority IN ('Low', 'Medium', 'High', 'Critical')),

    CONSTRAINT CK_Tickets_Status
    CHECK (Status IN ('Open', 'In Progress', 'Closed')),

    CONSTRAINT CK_Tickets_ClosedDate
    CHECK (
        (Status = 'Closed' AND ClosedDate IS NOT NULL)
        OR
        (Status <> 'Closed' AND ClosedDate IS NULL)
    )
);
GO

-- 4. COMMENTS TABLE
CREATE TABLE Comments
(
    CommentID INT IDENTITY(1,1) PRIMARY KEY,

    TicketID INT NOT NULL,

    UserID INT NOT NULL,

    CommentText NVARCHAR(1000) NOT NULL,

    CreatedDate DATETIME2 NOT NULL
        DEFAULT SYSDATETIME(),

    CONSTRAINT FK_Comments_Tickets
    FOREIGN KEY (TicketID)
    REFERENCES Tickets(TicketID),

    CONSTRAINT FK_Comments_Users
    FOREIGN KEY (UserID)
    REFERENCES Users(UserID)
);
GO

-- Useful indexes
CREATE INDEX IX_Tickets_Status
ON Tickets(Status);

CREATE INDEX IX_Tickets_CategoryID
ON Tickets(CategoryID);

CREATE INDEX IX_Tickets_AssignedTo
ON Tickets(AssignedTo);

CREATE INDEX IX_Comments_TicketID
ON Comments(TicketID);
GO
