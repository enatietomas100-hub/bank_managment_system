/*
    BANK MANAGEMENT SYSTEM DATABASE
    MariaDB-compatible script for Termux

    Design improvements:
    1. Person stores shared personal details only once.
    2. Employee and Customer store role-specific details and link to Person.
    3. Loan and LoanPayment tables are included.
    4. Every table receives at least five sample records.
    Run this script using the MariaDB client in Termux.
*/

CREATE DATABASE IF NOT EXISTS BankManagementSystemDB;
USE BankManagementSystemDB;

-- 1. BRANCH
CREATE TABLE Branch (
    BranchId INT PRIMARY KEY,
    BranchName VARCHAR(50) NOT NULL,
    BranchRole VARCHAR(10) NOT NULL UNIQUE,
    EstabDate DATE,
    Phone VARCHAR(20),
    `Address` VARCHAR(100)
);

-- 2. PERSON: common information for employees and customers
CREATE TABLE Person (
    PersonId INT PRIMARY KEY,
    Fname VARCHAR(30) NOT NULL,
    Mname VARCHAR(30),
    Lname VARCHAR(30) NOT NULL,
    DoB DATE,
    Gender VARCHAR(10),
    Phone VARCHAR(20),
    `Address` VARCHAR(100)
);

-- 3. EMPLOYEE: employee-specific information
CREATE TABLE Employee (
    EmpId INT PRIMARY KEY,
    PersonId INT NOT NULL UNIQUE,
    BranchRole VARCHAR(10) NOT NULL,
    Salary DECIMAL(12,2) NOT NULL CHECK (Salary >= 0),
    CONSTRAINT FK_Employee_Person
        FOREIGN KEY (PersonId) REFERENCES Person(PersonId),
    CONSTRAINT FK_Employee_Branch
        FOREIGN KEY (BranchRole) REFERENCES Branch(BranchRole)
);

-- 4. CUSTOMER: customer-specific information
CREATE TABLE Customer (
    CustId INT PRIMARY KEY,
    PersonId INT NOT NULL UNIQUE,
    EmpId INT NOT NULL,
    CONSTRAINT FK_Customer_Person
        FOREIGN KEY (PersonId) REFERENCES Person(PersonId),
    CONSTRAINT FK_Customer_Employee
        FOREIGN KEY (EmpId) REFERENCES Employee(EmpId)
);

-- 5. ACCOUNT
CREATE TABLE Account (
    AccNum BIGINT PRIMARY KEY,
    CustId INT NOT NULL,
    OpenDate DATE NOT NULL,
    Balance DECIMAL(14,2) NOT NULL DEFAULT 0 CHECK (Balance >= 0),
    BranchRole VARCHAR(10) NOT NULL,
    CONSTRAINT FK_Account_Customer
        FOREIGN KEY (CustId) REFERENCES Customer(CustId),
    CONSTRAINT FK_Account_Branch
        FOREIGN KEY (BranchRole) REFERENCES Branch(BranchRole)
);

-- 6. BANK TRANSACTION
CREATE TABLE BankTransaction (
    TransactionId INT PRIMARY KEY,
    AccNum BIGINT NOT NULL,
    TranzType VARCHAR(20) NOT NULL
        CHECK (TranzType IN ('Deposit', 'Withdrawal')),
    Amount DECIMAL(14,2) NOT NULL CHECK (Amount > 0),
    TranzTime DATETIME NOT NULL,
    CONSTRAINT FK_BankTransaction_Account
        FOREIGN KEY (AccNum) REFERENCES Account(AccNum)
);

-- 7. TRANSFER
CREATE TABLE Transfer (
    TransferId INT PRIMARY KEY,
    FromAccNum BIGINT NOT NULL,
    ToAccNum BIGINT NOT NULL,
    Amount DECIMAL(14,2) NOT NULL CHECK (Amount > 0),
    TransferTime DATETIME NOT NULL,
    CONSTRAINT CK_Transfer_DifferentAccounts
        CHECK (FromAccNum <> ToAccNum),
    CONSTRAINT FK_Transfer_FromAccount
        FOREIGN KEY (FromAccNum) REFERENCES Account(AccNum),
    CONSTRAINT FK_Transfer_ToAccount
        FOREIGN KEY (ToAccNum) REFERENCES Account(AccNum)
);

-- 8. LOAN
CREATE TABLE Loan (
    LoanId INT PRIMARY KEY,
    CustId INT NOT NULL,
    AccNum BIGINT NOT NULL,
    LoanType VARCHAR(30) NOT NULL,
    LoanAmount DECIMAL(14,2) NOT NULL CHECK (LoanAmount > 0),
    InterestRate DECIMAL(5,2) NOT NULL CHECK (InterestRate >= 0),
    StartDate DATE NOT NULL,
    EndDate DATE,
    LoanStatus VARCHAR(20) NOT NULL
        CHECK (LoanStatus IN ('Pending', 'Approved', 'Active', 'Paid', 'Rejected')),
    CONSTRAINT CK_Loan_Dates CHECK (EndDate IS NULL OR EndDate >= StartDate),
    CONSTRAINT FK_Loan_Customer
        FOREIGN KEY (CustId) REFERENCES Customer(CustId),
    CONSTRAINT FK_Loan_Account
        FOREIGN KEY (AccNum) REFERENCES Account(AccNum)
);

-- 9. LOAN PAYMENT
CREATE TABLE LoanPayment (
    PaymentId INT PRIMARY KEY,
    LoanId INT NOT NULL,
    PaymentDate DATE NOT NULL,
    AmountPaid DECIMAL(14,2) NOT NULL CHECK (AmountPaid > 0),
    PaymentMethod VARCHAR(20) NOT NULL,
    CONSTRAINT FK_LoanPayment_Loan
        FOREIGN KEY (LoanId) REFERENCES Loan(LoanId)
);

------------------------------------------------------------
-- SAMPLE DATA: at least five records in every table
------------------------------------------------------------

-- BRANCH: 5 records
INSERT INTO Branch (BranchId, BranchName, BranchRole, EstabDate, Phone, `Address`)
VALUES
(1, 'Bahir Dar Main', 'Main',    '2010-01-15', '0911000001', 'Bahir Dar'),
(2, 'Market Branch',  'Branch1', '2012-03-20', '0911000002', 'Market Area'),
(3, 'University',     'Branch2', '2014-06-10', '0911000003', 'University'),
(4, 'Giorgis Branch', 'Branch3', '2016-08-05', '0911000004', 'Giorgis'),
(5, 'Abay Branch',    'Branch4', '2018-11-12', '0911000005', 'Abay Area');

-- PERSON: 10 records (5 employees + 5 customers)
INSERT INTO Person (PersonId, Fname, Mname, Lname, DoB, Gender, Phone, `Address`)
VALUES
(1,  'Abebe',  'Kebede',  'Alemu',   '1985-02-10', 'Male',   '0912000001', 'Bahir Dar'),
(2,  'Mekdes', 'Tadesse', 'Bekele',  '1990-05-18', 'Female', '0912000002', 'Market Area'),
(3,  'Dawit',  'Getachew','Mulu',    '1988-09-22', 'Male',   '0912000003', 'University'),
(4,  'Hana',   'Solomon', 'Worku',   '1992-12-03', 'Female', '0912000004', 'Giorgis'),
(5,  'Yonas',  'Biruk',   'Tesfaye', '1987-07-14', 'Male',   '0912000005', 'Abay Area'),
(6,  'Sara',   'Alemu',   'Mekonnen','1998-04-11', 'Female', '0922000001', 'Bahir Dar'),
(7,  'Khalid', 'Ahmed',   'Hassan',  '1995-08-19', 'Male',   '0922000002', 'Market Area'),
(8,  'Rahel',  'Desta',   'Fikru',   '2000-01-25', 'Female', '0922000003', 'University'),
(9,  'Samuel', 'Tola',    'Girma',   '1993-06-30', 'Male',   '0922000004', 'Giorgis'),
(10, 'Mimi',   'Ayele',   'Demissie','1999-10-09', 'Female', '0922000005', 'Abay Area');

-- EMPLOYEE: 5 records
INSERT INTO Employee (EmpId, PersonId, BranchRole, Salary)
VALUES
(101, 1, 'Main',    18000.00),
(102, 2, 'Branch1', 16500.00),
(103, 3, 'Branch2', 17000.00),
(104, 4, 'Branch3', 16000.00),
(105, 5, 'Branch4', 17500.00);

-- CUSTOMER: 5 records
INSERT INTO Customer (CustId, PersonId, EmpId)
VALUES
(201, 6, 101),
(202, 7, 102),
(203, 8, 103),
(204, 9, 104),
(205, 10, 105);

-- ACCOUNT: 5 records
INSERT INTO Account (AccNum, CustId, OpenDate, Balance, BranchRole)
VALUES
(1000001, 201, '2024-01-10', 25000.00, 'Main'),
(1000002, 202, '2024-02-15', 18000.00, 'Branch1'),
(1000003, 203, '2024-03-20', 32000.00, 'Branch2'),
(1000004, 204, '2024-04-05', 12500.00, 'Branch3'),
(1000005, 205, '2024-05-12', 41000.00, 'Branch4');

-- BANK TRANSACTION: 5 records
INSERT INTO BankTransaction (TransactionId, AccNum, TranzType, Amount, TranzTime)
VALUES
(1, 1000001, 'Deposit',    5000.00, '2024-06-01T09:15:00'),
(2, 1000002, 'Withdrawal', 2000.00, '2024-06-02T10:30:00'),
(3, 1000003, 'Deposit',    7500.00, '2024-06-03T11:45:00'),
(4, 1000004, 'Withdrawal', 1500.00, '2024-06-04T13:00:00'),
(5, 1000005, 'Deposit',    9000.00, '2024-06-05T14:20:00');

-- TRANSFER: 5 records
INSERT INTO Transfer (TransferId, FromAccNum, ToAccNum, Amount, TransferTime)
VALUES
(1, 1000001, 1000002, 1000.00, '2024-06-06T09:00:00'),
(2, 1000002, 1000003, 1500.00, '2024-06-06T10:00:00'),
(3, 1000003, 1000004, 2000.00, '2024-06-06T11:00:00'),
(4, 1000004, 1000005,  500.00, '2024-06-06T12:00:00'),
(5, 1000005, 1000001, 2500.00, '2024-06-06T13:00:00');

-- LOAN: 5 records
INSERT INTO Loan
    (LoanId, CustId, AccNum, LoanType, LoanAmount, InterestRate, StartDate, EndDate, LoanStatus)
VALUES
(301, 201, 1000001, 'Personal',  50000.00, 10.50, '2024-01-01', '2026-01-01', 'Active'),
(302, 202, 1000002, 'Business', 120000.00, 12.00, '2024-02-01', '2027-02-01', 'Active'),
(303, 203, 1000003, 'Education', 30000.00,  8.00, '2024-03-01', '2026-03-01', 'Active'),
(304, 204, 1000004, 'Home',     250000.00,  9.50, '2024-04-01', '2034-04-01', 'Approved'),
(305, 205, 1000005, 'Vehicle',   90000.00, 11.00, '2024-05-01', '2029-05-01', 'Active');

-- LOAN PAYMENT: 5 records
INSERT INTO LoanPayment (PaymentId, LoanId, PaymentDate, AmountPaid, PaymentMethod)
VALUES
(401, 301, '2024-07-01', 2500.00, 'Bank Transfer'),
(402, 302, '2024-07-02', 4000.00, 'Cash'),
(403, 303, '2024-07-03', 1500.00, 'Mobile Banking'),
(404, 304, '2024-07-04', 6000.00, 'Bank Transfer'),
(405, 305, '2024-07-05', 3500.00, 'Cash');

------------------------------------------------------------
-- CHECK: display all inserted records
------------------------------------------------------------
SELECT * FROM Branch;
SELECT * FROM Person;
SELECT * FROM Employee;
SELECT * FROM Customer;
SELECT * FROM Account;
SELECT * FROM BankTransaction;
SELECT * FROM Transfer;
SELECT * FROM Loan;
SELECT * FROM LoanPayment;
