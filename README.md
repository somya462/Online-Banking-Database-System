# 🏦 Secure Online Banking System

A professional-grade, web-based banking portal built with **Streamlit** and **MySQL**. This project focuses on high-security financial operations, intuitive user experience, and a modern "Fintech" visual interface.

## 🚀 Key Features

* **Secure Authentication:** Password-protected login and account registration.
* **Portal Architecture:** Clean separation of concerns with dedicated dashboards for account summaries and transaction management.
* **Advanced Security Layers:**
    * **Role-Based Access:** Sensitive features like Balance Check, Mini Statements, and Transaction History require multi-factor password verification.
    * **Data Integrity:** Implemented SQL stored procedures and transaction-level constraints (`CHECK` constraints) to ensure atomic and safe banking operations.
* **Modern UI/UX:**
    * **Glassmorphism Design:** Uses semi-transparent glass cards for a premium, clean interface.
    * **Responsive Experience:** Animated gradient background providing a sophisticated financial aesthetic.
    * **Export Functionality:** Secure, server-side PDF generation for mini-statements with robust Unicode handling.

## 🛠 Tech Stack

* **Frontend:** Streamlit, Custom CSS/HTML5
* **Backend:** Python
* **Database:** MySQL (Stored Procedures, Foreign Keys, Constraints)
* **PDF Engine:** FPDF

## 📦 Project Structure

```text
/
├── app.py             # Main application logic
├── db_connect.py      # Database connection configuration (Credentials isolated)
├── database.sql       # MySQL schema and stored procedures
├── .gitignore         # Security: Excludes credentials
└── README.md          # Project documentation

🔐 Security & Data Integrity
The application is designed with a "Security-First" philosophy:

Environment Security: Database credentials are isolated and excluded from version control.

Input Sanitization: PDF generation includes Unicode sanitization to prevent encoding errors.

Transactional Consistency: Uses SQL CALL procedures to ensure balance updates are consistent and atomic.

💻 Installation & Setup

Clone the repository:
git clone <your-repository-url>

Install dependencies:
pip install streamlit mysql-connector-python fpdf python-dotenv

Setup Database:
Run the provided database.sql script in your MySQL environment.

Configure Environment:
Create a .env file and add your database credentials (DB_PASSWORD).

Run the App:
streamlit run app.py