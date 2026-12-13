<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F2027,50:203A43,100:2C5364&height=200&section=header&text=Bank%20Management%20System&fontSize=44&fontColor=ffffff&fontAlignY=38&desc=Relational%20database%20design%20for%20modern%20banking&descAlignY=58&descSize=16" width="100%" alt="Bank Management System banner"/>

**A clean, normalized SQL schema for managing branches, employees, customers, accounts, transactions, transfers and loans.**

[![SQL](https://img.shields.io/badge/Language-SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://github.com/enatietomas100-hub/bank_managment_system)
[![Database](https://img.shields.io/badge/Database-Relational-336791?style=for-the-badge&logo=postgresql&logoColor=white)](https://github.com/enatietomas100-hub/bank_managment_system)
[![License](https://img.shields.io/badge/License-MIT-2ea44f?style=for-the-badge&logo=opensourceinitiative&logoColor=white)](./LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-brightgreen?style=for-the-badge&logo=git&logoColor=white)](./CONTRIBUTING.md)
[![Contributors](https://img.shields.io/github/contributors/enatietomas100-hub/bank_managment_system?style=for-the-badge&logo=github)](https://github.com/enatietomas100-hub/bank_managment_system/graphs/contributors)
[![Last Commit](https://img.shields.io/github/last-commit/enatietomas100-hub/bank_managment_system?style=for-the-badge&logo=git)](https://github.com/enatietomas100-hub/bank_managment_system/commits)

[**📖 Documentation**](#-about-the-project) &nbsp;•&nbsp;
[**🚀 Quick Start**](#-getting-started) &nbsp;•&nbsp;
[**🗺️ Roadmap**](#-roadmap) &nbsp;•&nbsp;
[**🤝 Contributing**](#-contributing)

</div>

---

## 📖 About the Project

The **Bank Management System** is a relational database project that models the core operations of a retail bank — from onboarding customers and opening accounts to processing transactions, transfers and loan repayments.

It is designed as a **learning-first, production-minded** schema: the goal is not just a working `CREATE TABLE` script, but a **normalized, constraint-driven design** with clear relationships, referential integrity and auditable financial records.

> 💡 **Why this project?** Financial systems demand correctness. A single missing `FOREIGN KEY` or an un-audited transaction row can mean lost money. This project treats the schema itself as the first line of defence.

### 🎯 Objectives

| Goal | Description |
| :--- | :--- |
| 🧩 **Normalization** | Eliminate redundancy up to **3NF** with a stable, ID-based relational model |
| 🔐 **Integrity** | Enforce correctness through `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK` and `NOT NULL` |
| 🧾 **Auditability** | Every financial movement is recorded with timestamp and counterparty |
| 🔁 **Atomicity** | Money transfers are wrapped in ACID-safe transactions |
| 📚 **Clarity** | A readable, documented schema that others can learn from and extend |

---

## ✨ Features

| 🏦 Core Banking | 💸 Money Movement |
| :--- | :--- |
| 🏢 **Branch management** — locations, roles, staffing | 🧾 **Transactions** — auditable ledger with date + time |
| 👤 **Person & Customer registry** — unified identity | 🔄 **Transfers** — atomic account-to-account movement |
| 👔 **Employee records** — roles, salaries, branch | 🏦 **Loans** — principal, interest, term tracking |
| 💳 **Account lifecycle** — open, hold, close | 📅 **Loan payments** — installment history & balance |

---

## 🗺️ Entity-Relationship Diagram

<p align="center">
  <img src="./docs/bank-er-diagram.png" alt="Bank Management System — Entity-Relationship Diagram" width="100%"/>
</p>

> 📐 **Editable source:** [`docs/bank-er-diagram.drawio`](./docs/bank-er-diagram.drawio) — open at [app.diagrams.net](https://app.diagrams.net) or via [VS Code Draw.io extension](https://marketplace.visualstudio.com/items?itemName=hediet.vscode-drawio).

### 🔑 Reading the diagram

| Symbol | Meaning |
| :---: | :--- |
| 🔴 **PK** | Primary Key |
| 🔵 **FK** | Foreign Key |
| **1** ── **N** | One-to-many relationship |
| **1** ── **0..1** | One-to-zero-or-one relationship (optional) |

---

## 🗄️ Schema Overview

| Table | Purpose | Key Relationships |
| :--- | :--- | :--- |
| 🏢 `Branch` | Physical bank locations | Referenced by `Employee`, `Account` |
| 👤 `Person` | Shared identity for customers & staff | Parent of `Customer`, `Employee` |
| 👔 `Employee` | Staff records & salaries | → `Person`, → `Branch` |
| 🧑‍💼 `Customer` | Bank clients & relationship manager | → `Person`, → `Employee` |
| 💳 `Account` | Customer accounts & balances | → `Customer`, → `Branch` |
| 🧾 `Tranzaction` | Immutable transaction ledger | → `Account` |
| 🔄 `Transfer` | Inter-account money movement | → `Account` (source + destination) |
| 🏦 `Loan` | Issued loans & terms | → `Customer` |
| 📅 `LoanPayment` | Installment repayment history | → `Loan` |

---

## 🛠️ Tech Stack

<div align="center">

![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0+-00758F?style=flat-square&logo=mysql&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Compatible-4169E1?style=flat-square&logo=postgresql&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white)
![Draw.io](https://img.shields.io/badge/Diagrams-draw.io-F08705?style=flat-square&logo=diagramsdotnet&logoColor=white)

</div>

---

## 🚀 Getting Started

### 📋 Prerequisites

| Requirement | Version | Notes |
| :--- | :--- | :--- |
| 🐬 MySQL / 🐘 PostgreSQL | 8.0+ / 14+ | Any ANSI-SQL engine works with minor tweaks |
| 💻 SQL client | Latest | MySQL Workbench, DBeaver, pgAdmin or DataGrip |
| 🔧 Git | 2.30+ | For cloning the repository |

### 1️⃣ Clone the repository

```bash
git clone https://github.com/enatietomas100-hub/bank_managment_system.git
cd bank_managment_system
```

### 2️⃣ Create the database

```sql
CREATE DATABASE bank_management;
USE bank_management;
```

### 3️⃣ Run the schema

```bash
# MySQL
mysql -u root -p bank_management < bank.sql

# PostgreSQL
psql -U postgres -d bank_management -f bank.sql
```

### 4️⃣ Verify

```sql
SHOW TABLES;
-- or:  \dt   (PostgreSQL)
```

✅ You should see all nine tables listed.

### 5️⃣ (Optional) Regenerate the ER diagram

1. Open [`docs/bank-er-diagram.drawio`](./docs/bank-er-diagram.drawio) at [app.diagrams.net](https://app.diagrams.net)
2. Edit entities/edges to reflect your changes
3. **File → Export As → PNG…** (Zoom 200%, border 10) → save over `docs/bank-er-diagram.png`
4. Commit both the `.drawio` source and the `.png` export

---

## 💡 Usage Examples

### 🔍 Find all accounts for a customer

```sql
SELECT c.Cust_Id, p.First_Name, p.Last_Name, a.Acc_Num, a.Balance
FROM   Customer c
JOIN   Person  p ON p.Person_Id = c.Person_Id
JOIN   Account a ON a.Cust_Id   = c.Cust_Id
WHERE  c.Cust_Id = 1;
```

### 💸 Atomic transfer between accounts

```sql
START TRANSACTION;

UPDATE Account SET Balance = Balance - 500.00 WHERE Acc_Num = 1001;
UPDATE Account SET Balance = Balance + 500.00 WHERE Acc_Num = 1002;

INSERT INTO Transfer (FromAcc_Num, ToAcc_Num, Amount, Transfer_Time)
VALUES (1001, 1002, 500.00, NOW());

COMMIT;
```

> ⚠️ Wrap every money-moving operation in `START TRANSACTION` / `COMMIT` so a failure never leaves funds in limbo.

### 📊 Branch performance report

```sql
SELECT b.Branch_Name,
       COUNT(DISTINCT a.Acc_Num) AS Total_Accounts,
       SUM(a.Balance)            AS Total_Deposits
FROM   Branch  b
JOIN   Account a ON a.BranchRole = b.BranchRole
GROUP  BY b.Branch_Name
ORDER  BY Total_Deposits DESC;
```

---

## 📁 Project Structure

```text
bank_managment_system/
│
├── 📄 bank.sql                        # Full schema: DDL, constraints, sample data
├── 📘 README.md                       # You are here
├── 📜 LICENSE                         # MIT License
│
├── 📂 docs/
│   ├── 🗺️ bank-er-diagram.drawio     # Editable ER diagram (draw.io source)
│   ├── 🖼️ bank-er-diagram.png        # Exported PNG (rendered in this README)
│   └── 🎨 bank-er-diagram.svg        # Exported SVG (optional, for print)
│
└── .github/
    └── workflows/
        └── 🔐 devskim.yml             # Automated security scanning
```

---

## 🗺️ Roadmap

- [x] 🏗️ Initial schema design (9 core tables)
- [x] 🔐 DevSkim security workflow
- [x] 🗺️ ER diagram (draw.io source + PNG export)
- [ ] 📝 Data dictionary for every column
- [ ] ✅ Enforce 3NF — replace `BranchRole` VARCHAR keys with numeric IDs
- [ ] 💰 Migrate `money` → `DECIMAL(15,2)` for portability
- [ ] 🔒 Add `ON DELETE` / `ON UPDATE` referential actions
- [ ] 🧪 Seed data script (`seed.sql`) with realistic test data
- [ ] 📊 Stored procedures for transfers, deposits & withdrawals
- [ ] 👁️ Reporting views (`vw_CustomerBalance`, `vw_BranchSummary`)
- [ ] 🔑 Role-based access control (RBAC) grant scripts
- [ ] 🐳 `docker-compose.yml` for one-command local setup

---

## 🤝 Contributing

```bash
git clone https://github.com/<YOUR_USERNAME>/bank_managment_system.git
git checkout -b feat/your-feature-name
git commit -m "feat: add stored procedure for withdrawals"
git push origin feat/your-feature-name
```

### 📐 Guidelines

- ✅ Follow **ANSI SQL** where possible for portability
- ✅ Use the [Conventional Commits](https://www.conventionalcommits.org/) format
- ✅ One logical change per Pull Request
- ✅ Keep table and column names **consistent and correctly spelled**
- ✅ Document new tables in this README's [Schema Overview](#️-schema-overview)
- ✅ If you modify the schema, **update both `bank-er-diagram.drawio` and the PNG export**

---

## 📜 License

Distributed under the **MIT License**. See [`LICENSE`](./LICENSE) for more information.

---

## 📬 Contact

<div align="center">

**Project Maintainer**

[![GitHub](https://img.shields.io/badge/GitHub-enatietomas100--hub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/enatietomas100-hub)

📌 **Repository:** [bank_managment_system](https://github.com/enatietomas100-hub/bank_managment_system)

</div>

---

<div align="center">

### ⭐ Found this useful? Give the repo a star!

<sub>Built with ❤️ and a healthy respect for referential integrity.</sub>

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:2C5364,50:203A43,100:0F2027&height=120&section=footer" width="100%" alt="footer"/>

</div>
