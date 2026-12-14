<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F2027,50:203A43,100:2C5364&height=180&section=header&text=Bank%20Management%20System&fontSize=40&fontColor=ffffff&fontAlignY=40&desc=SQL%20Server%20%C2%B7%20Database%20Lab%20Project&descAlignY=60&descSize=15" width="100%" alt="banner"/>

**A normalized SQL Server schema for banking operations.**

[![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=flat-square&logo=microsoftsqlserver&logoColor=white)](https://github.com/enatietomas100-hub/bank_managment_system)
[![T-SQL](https://img.shields.io/badge/T--SQL-4479A1?style=flat-square&logo=azuredataexplorer&logoColor=white)](https://github.com/enatietomas100-hub/bank_managment_system)
[![License](https://img.shields.io/badge/License-MIT-2ea44f?style=flat-square&logo=opensourceinitiative&logoColor=white)](./LICENSE)

</div>

---

## 👥 Team

| 🎓 Student ID | 👤 Name |
| :---: | :--- |
| BDU1604340 | Habtamu Teklehaymanot |
| BDU1702719 | Tomas Abrarew |

*Bahir Dar University — Database Systems Lab*

---

## 📖 About

A relational database that models a retail bank: branches, employees, customers, accounts, transactions, transfers, loans and payments.

Designed for **Microsoft SQL Server**, normalized to **3NF**, with full referential integrity and atomic money transfers.


##🗺️ relationships and cardinality

| Relationship        | Cardinality| Explanation 
| :---                | :---       | :---                                              |
|'Person – Employee ' |  1 : 0..1  |A person may be an employee.                       |
| 'Person – Customer' | 1 : 0..1   |A person may be a customer.                        |
| `Branch – Employee` |1 : Many    |One branch can have many employees.                |
|`Employee – Customer`|1 : Many    |One employee can serve many customers.             |
|`Customer – Account` |1 : Many    |One customer can own multiple accounts.            |
| `Branch – Account`  | 1 : Many   |One branch can manage multiple accounts.           |
|`Account–Transaction`| 1 : Many   |An account can send or receive many transfers.     |
| `Account – Transfer`| 1 : Many   |An account can send or receive many transfers.     |
| `Customer – Loan`   |1 : Many    |One customer can borrow multiple loans.            |
| `Account – Loan`    |1 : Many    |One account can be associated with multiple loans. |
|`Loan –Loan Payment` | 1 : Many   |One loan can have multiple payments.               |


## 🗺️ ER Diagram

<p align="center">
  <img src="./docs/bank-er-diagram.png" alt="ER Diagram" width="100%"/>
</p>

> Editable source: [`docs/bank-er-diagram.drawio`](./docs/bank-er-diagram.drawio)
🏦 Bank Management System
📊 Entity Relationship Diagram (ERD)

The following diagram illustrates the database structure and relationships of the Bank Management System.

<p align="center">
<img src="docs/bank-er-diagram.png" alt="Bank Management System ER Diagram" width="100%">
</p>

View Editable ER Diagram
---

## 🗄️ Tables

| Table | Purpose |
| :--- | :--- |
| `Branch` | Bank locations |
| `Person` | Shared identity (customers & staff) |
| `Employee` | Staff records |
| `Customer` | Bank clients |
| `Account` | Customer accounts |
| `Tranzaction` | Transaction ledger |
| `Transfer` | Account-to-account transfers |
| `Loan` | Issued loans |
| `LoanPayment` | Repayment history |

---

## 🚀 Quick Start

**1. Create the database**

```sql
CREATE DATABASE BankManagement;
GO
USE BankManagement;
GO
```

**2. Run the schema**

Open `bank.sql` in SSMS and press **F5**.

Or from the command line:

```powershell
sqlcmd -S localhost -E -d BankManagement -i bank.sql
```

**3. Verify**

```sql
SELECT TABLE_NAME
FROM   INFORMATION_SCHEMA.TABLES
WHERE  TABLE_TYPE = 'BASE TABLE';
```

---

## 💡 Examples

**Customer accounts**

```sql
SELECT c.Cust_Id, p.First_Name, p.Last_Name, a.Acc_Num, a.Balance
FROM   Customer c
JOIN   Person  p ON p.Person_Id = c.Person_Id
JOIN   Account a ON a.Cust_Id   = c.Cust_Id
WHERE  c.Cust_Id = 1;
```

**Atomic transfer**

```sql
BEGIN TRANSACTION;
BEGIN TRY
    UPDATE Account SET Balance = Balance - 500.00 WHERE Acc_Num = 1001;
    UPDATE Account SET Balance = Balance + 500.00 WHERE Acc_Num = 1002;

    INSERT INTO Transfer (FromAcc_Num, ToAcc_Num, Amount, Transfer_Time)
    VALUES (1001, 1002, 500.00, SYSDATETIME());

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    THROW;
END CATCH;
```

---

## 📁 Structure

```text
bank_managment_system/
├── bank.sql                  # Schema + sample data
├── README.md
├── LICENSE
└── docs/
    ├── bank-er-diagram.drawio
    └── bank-er-diagram.png
```

---

## 📜 License

MIT — see [`LICENSE`](./LICENSE).

<div align="center">

**Repository:** [bank_managment_system](https://github.com/enatietomas100-hub/bank_managment_system)

</div>
