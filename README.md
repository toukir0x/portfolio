# 🖥️ Md Toukir Ahmed — Portfolio

Full-stack developer portfolio built with **React** (Vite) + **PHP REST API** + **MySQL**.

---

## 📁 Project Structure

```
portfolio/
├── database.sql              ← Run this first to create DB + seed data
├── frontend/                 ← React app (Vite)
│   ├── index.html
│   ├── package.json
│   ├── vite.config.js
│   └── src/
│       ├── main.jsx
│       ├── App.jsx
│       ├── App.css
│       ├── utils/api.js      ← API service layer
│       ├── hooks/useApi.js   ← Data-fetching hook
│       └── components/
│           ├── Navbar.jsx
│           ├── Hero.jsx
│           ├── Skills.jsx
│           ├── Projects.jsx
│           ├── Timeline.jsx
│           ├── Contact.jsx
│           └── Footer.jsx
└── backend/                  ← PHP REST API
    ├── .htaccess
    ├── config/
    │   └── database.php      ← Edit DB credentials here
    ├── middleware/
    │   └── cors.php          ← CORS + response helpers
    └── api/
        ├── profile.php       ← GET /api/profile.php
        ├── skills.php        ← GET /api/skills.php
        ├── projects.php      ← GET /api/projects.php
        ├── experience.php    ← GET /api/experience.php
        ├── contact.php       ← POST /api/contact.php
        └── analytics.php    ← POST/GET /api/analytics.php
```

---

## ⚡ Quick Setup (Local — XAMPP / WAMP)

### 1. Database
1. Open **phpMyAdmin** → go to SQL tab
2. Paste and run the contents of `database.sql`
3. This creates `portfolio_db` with all tables + seeded data

### 2. PHP Backend
1. Copy the entire `portfolio/` folder into your XAMPP `htdocs`:
   ```
   C:/xampp/htdocs/portfolio/
   ```
2. Open `backend/config/database.php` and update:
   ```php
   define('DB_USER', 'root');   // your MySQL username
   define('DB_PASS', '');       // your MySQL password
   ```
3. Make sure Apache + MySQL are running in XAMPP

### 3. React Frontend
```bash
cd frontend
npm install
npm run dev
```
Open **http://localhost:5173**

The Vite dev server automatically proxies `/api` calls to `http://localhost/portfolio/backend/api`.

---

## 🚀 Production Build

```bash
cd frontend
npm run build
```
This outputs the built React app to `backend/public/`. Point your web server document root to `backend/public/` and all API calls will hit the PHP files in `backend/api/`.

---

## 🔌 REST API Endpoints

| Method | Endpoint              | Description                         |
|--------|-----------------------|-------------------------------------|
| GET    | `/api/profile.php`    | Portfolio owner info                |
| GET    | `/api/skills.php`     | Skills grouped by category          |
| GET    | `/api/projects.php`   | All projects with tags              |
| GET    | `/api/projects.php?featured=1` | Featured projects only   |
| GET    | `/api/experience.php` | All experience / education          |
| GET    | `/api/experience.php?type=work` | Filter by type             |
| POST   | `/api/contact.php`    | Submit contact form                 |
| POST   | `/api/analytics.php`  | Track a page view                   |
| GET    | `/api/analytics.php`  | Get view counts per page            |

### Contact POST body
```json
{
  "name":    "John Doe",
  "email":   "john@example.com",
  "subject": "Job opportunity",
  "message": "Hello Toukir..."
}
```

---

## ✏️ Customization

- **Update your info**: Edit the seed data in `database.sql` and re-run, or update directly via phpMyAdmin
- **Add a project**: `INSERT INTO projects ...` + `INSERT INTO project_tags ...`
- **Change accent color**: Edit `--accent` in `frontend/src/App.css`
- **Production domain**: Update `$allowed_origins` in `backend/middleware/cors.php`

---

## 🛠️ Tech Stack

| Layer     | Technology                  |
|-----------|-----------------------------|
| Frontend  | React 18, Vite, CSS variables |
| Backend   | PHP 8+, PDO                 |
| Database  | MySQL 8 / MariaDB           |
| Server    | Apache (XAMPP/WAMP) or Nginx |
