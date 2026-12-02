# IronPulse — Gym Management System

A BCA minor project built with HTML5, CSS3, JavaScript, PHP (PDO) and MySQL/MariaDB. It is designed to run locally with XAMPP.

## Project features

- Administrator and member login with role-based sessions
- Admin dashboard with membership, trainer and revenue summaries
- Member registration, search, edit and delete
- Membership plan management
- Trainer management and member assignment
- Payment recording and transaction history
- Daily attendance check-in and register
- Membership expiry information and reports
- Member portal for membership, payment and attendance information

## Source code is included in this repository

The PHP, CSS, JavaScript and SQL files are available individually for review:

```text
.
├── index.php
├── login.php
├── logout.php
├── config/
│   └── database.php
├── includes/
│   ├── functions.php
│   ├── header.php
│   ├── footer.php
│   └── sidebar.php
├── admin/
│   ├── dashboard.php
│   ├── members.php
│   ├── plans.php
│   ├── trainers.php
│   ├── payments.php
│   ├── attendance.php
│   └── reports.php
├── member/
│   └── dashboard.php
├── assets/
│   ├── css/
│   │   └── style.css
│   └── js/
│       └── app.js
├── database/
│   └── gym_management.sql
└── docs/
    ├── PROJECT_REPORT.md
    └── VIVA_QUESTIONS.md
```

A compressed application source archive is also provided as `gym-management-system-app.tar.xz`. The individual files above are the primary source for browsing and code review.

## Technology stack

- Front end: HTML5, CSS3 and JavaScript
- Back end: PHP using PDO
- Database: MySQL / MariaDB
- Local server: Apache through XAMPP

## Run locally on macOS (XAMPP)

1. Install XAMPP and open XAMPP Manager.
2. Under **Manage Servers**, start **Apache Web Server** and **MySQL Database**.
3. Copy this project folder into:

   `/Applications/XAMPP/xamppfiles/htdocs/gym-management-system`

4. Import `database/gym_management.sql` into MySQL. You can use phpMyAdmin or run the following Terminal command with the default XAMPP credentials:

   ```bash
   /Applications/XAMPP/xamppfiles/bin/mysql -h 127.0.0.1 -u root < "/Applications/XAMPP/xamppfiles/htdocs/gym-management-system/database/gym_management.sql"
   ```

5. Check `config/database.php`. The default local settings are host `127.0.0.1`, database `gym_management`, username `root`, and an empty password. Change them if your local MySQL setup differs.
6. Open this address in Safari or another browser:

   `http://localhost/gym-management-system/`

## Run locally on Windows (XAMPP)

1. Start Apache and MySQL from the XAMPP Control Panel.
2. Extract/copy the project into `C:\\xampp\\htdocs\\gym-management-system`.
3. Import `database/gym_management.sql` using phpMyAdmin.
4. Check the database settings in `config/database.php`.
5. Open `http://localhost/gym-management-system/`.

## Demo login accounts

- Admin: username `admin`, password `admin123`
- Member: username `aarav`, password `member123`

These are demonstration credentials for local evaluation only. Do not deploy this project publicly with the default credentials.

## Database tables

The SQL script creates these tables: `users`, `membership_plans`, `trainers`, `members`, `payments` and `attendance`.

## Documentation

- [Project report](docs/PROJECT_REPORT.md)
- [Viva questions and answers](docs/VIVA_QUESTIONS.md)

The formatted report and presentation are maintained as separate submission deliverables; the Markdown report and viva guide are included in this repository for convenient review.

## Verification and limitations

The application has been run locally using XAMPP. Administrator login, dashboard metrics, member listing, member creation and member editing have been checked. The PHP files were checked for syntax errors. Payment submission, attendance submission and delete actions should be tested as part of a full acceptance test.

This is an academic local prototype, not a production-ready commercial system. It does not currently implement CSRF protection, login throttling, password reset, online payment processing, email/SMS notifications or an audit log. Before production use, add security hardening, HTTPS, backups, monitoring and proper account provisioning.

## Academic project

BCA Minor Project — IronPulse Gym Management System
