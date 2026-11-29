# Gym Management System — BCA Minor Project Report

**Student:** [Student Name]  
**Roll No.:** [Roll Number]  
**Programme:** Bachelor of Computer Applications  
**College / University:** [Institution]  
**Academic Session:** [Session]  
**Project Guide:** [Guide Name]

## Certificate
This is to certify that the project entitled **Gym Management System** is a bona fide work carried out by [Student Name] in partial fulfilment of the requirements of the BCA programme under my guidance.

Project Guide: ____________________  Head of Department: ____________________

## Declaration
I declare that this report describes an academic software project developed for learning purposes. I have reviewed the implementation and will verify its operation in my own local environment before submission.

## Abstract
The Gym Management System is a web-based application designed to organise routine gym administration. It centralises member details, membership plans, trainer information, payments and attendance in a relational database. An administrator can maintain operational records and view summary reports. A linked member account can see an individual membership, payment history and attendance history. HTML, CSS and JavaScript provide the interface, PHP handles server-side operations, and MySQL stores persistent data. The application is intended for local demonstration using XAMPP.

## 1. Introduction
Fitness centres handle recurring administration such as member onboarding, plan assignment, membership validity, fee collection, trainer allocation and attendance. Manual files and scattered registers can slow down data retrieval and reporting. This project consolidates these activities into one database-backed web application.

## 2. Problem Statement
Manual administration can create scattered records, missed expiry dates, inconsistent payment histories and slow attendance or revenue reporting. The proposed system provides a central interface for these basic workflows.

## 3. Objectives
1. Maintain member information in a central database.
2. Create and manage membership plans with price and duration.
3. Maintain trainer details and member assignments.
4. Record payment amount, date, method and reference.
5. Record daily member attendance.
6. Display membership expiry information and summary reports.
7. Provide a restricted member portal.

## 4. Scope
The project includes administrator authentication, dashboard, member CRUD, plan management, trainer management, payment recording, attendance check-in, summary reports and a member portal. Online payment gateways, biometric attendance, automated SMS/email alerts, payroll and multi-branch management are outside the present scope.

## 5. Feasibility
**Technical:** PHP and MySQL are supported by XAMPP and are suitable for a small web application.  
**Economic:** The selected development stack is available without paid licences for an academic demonstration.  
**Operational:** The interface groups common tasks into separate modules.

## 6. Requirements
| Category | Requirement |
|---|---|
| Hardware | Dual-core processor, 4 GB RAM recommended, 500 MB free storage |
| Operating system | Windows, macOS or Linux |
| Web server | Apache / XAMPP |
| Backend | PHP 8+ |
| Database | MySQL 5.7+ or compatible MariaDB |
| Browser | Current Chrome, Firefox, Safari or Edge |

## 7. Technologies
- **HTML5:** structure, forms and tables.
- **CSS3:** responsive layout and visual styling.
- **JavaScript:** table search, confirmation prompts and client-side form validation.
- **PHP:** authentication, sessions, form processing and database access.
- **MySQL:** relational data storage.
- **XAMPP:** local Apache/PHP/database environment.

## 8. System Modules
### 8.1 Authentication
The login module checks submitted credentials against stored password hashes. A successful login regenerates the session identifier and routes the user according to role. Protected pages verify the session role.

### 8.2 Dashboard
The dashboard displays total members, active memberships, monthly revenue and trainer count. It also displays recent payments, upcoming expiries and a six-month revenue overview.

### 8.3 Member Management
The administrator can add, edit, search and delete member records. Plan and trainer assignments use foreign keys. Membership end dates can be entered or calculated from the selected plan duration.

### 8.4 Membership Plans
Plans contain a name, price, duration and description. The administrator can add and edit plans. Referential constraints protect plans that are assigned to members.

### 8.5 Trainer Management
The trainer directory stores name, email, phone and specialization, and shows how many members are assigned to each trainer.

### 8.6 Payments
The administrator records an amount, date, payment method and optional transaction reference against a member. A transaction history and collection total are displayed.

### 8.7 Attendance
The administrator records a member check-in by date. A unique database constraint on member and date prevents duplicate daily records; repeating a check-in updates the existing time.

### 8.8 Member Portal and Reports
A linked member account can view membership status, plan, expiry date, payment history, attendance history and assigned trainer. Reports summarise membership status and monthly collections.

## 9. Database Design
The database is named `gym_management` and contains six tables:

| Table | Purpose |
|---|---|
| users | username, password hash and role |
| members | member profile and plan/trainer assignments |
| membership_plans | package name, price and duration |
| trainers | trainer details and specialization |
| payments | amount, date, method and reference |
| attendance | member check-in by date |

One membership plan can be assigned to many members. One trainer can be assigned to many members. A member can have multiple payment and attendance records. Foreign keys maintain referential integrity.

## 10. System Flow
1. A user opens the application and submits login credentials.
2. PHP verifies the password hash in MySQL.
3. The role determines the destination page.
4. The administrator maintains member, plan and trainer records.
5. Payments and attendance are saved to MySQL.
6. Dashboard and report pages query and display summaries.
7. Logout destroys the session.

## 11. Testing Plan
| Test | Action | Expected result |
|---|---|---|
| Admin login | Enter valid admin credentials | Admin dashboard opens |
| Invalid login | Enter incorrect credentials | Error displayed; no session access |
| Add member | Submit valid member details | Member appears in list |
| Edit member | Change member details | Updated details appear |
| Add plan | Save plan name, price and duration | Plan becomes selectable |
| Add trainer | Save trainer details | Trainer appears in directory |
| Record payment | Save valid member payment | Transaction appears in history |
| Attendance | Check in a member | Attendance row appears |
| Duplicate check-in | Repeat check-in on same date | Existing row is updated |
| Protected page | Open admin route while signed out | Redirect to login |

**Testing note:** These are planned test cases, not a claim that every end-to-end case has passed. Execute them with XAMPP and MySQL, record actual pass/fail results, and add screenshots from your own run before submission.

## 12. Limitations
This is an academic prototype, not a production-ready commercial system. It does not yet include CSRF protection, login throttling, password recovery, online payment processing, automated notifications or an audit log. Member accounts must be linked to member records. Public deployment requires security hardening, HTTPS, backups and monitoring.

## 13. Future Enhancements
- CSRF protection, rate limiting and audit logs
- Online payment gateway
- Expiry reminders by email or SMS
- QR or biometric attendance
- Workout and diet plans
- Trainer schedules and payroll
- PDF/Excel report export
- Multi-branch support

## 14. Conclusion
The Gym Management System demonstrates how PHP and MySQL can organise common gym administration tasks in one web application. It integrates member, plan, trainer, payment and attendance records with dashboard summaries and a member portal.

## Bibliography
1. PHP Manual — https://www.php.net/manual/en/
2. MySQL Reference — https://dev.mysql.com/doc/
3. MDN Web Docs — https://developer.mozilla.org/
4. XAMPP — https://www.apachefriends.org/
5. W3C — https://www.w3.org/

## Appendix: Before submission
Replace the bracketed student and institution fields, execute the test plan and record actual results, add screenshots from your local application, and follow your college's formatting and binding requirements.
