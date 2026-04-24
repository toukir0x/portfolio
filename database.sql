-- ============================================
--  Toukir Ahmed Portfolio – MySQL Schema
-- ============================================

CREATE DATABASE IF NOT EXISTS portfolio_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE portfolio_db;

-- ── Profile ──────────────────────────────────
CREATE TABLE profile (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(100)  NOT NULL,
  title       VARCHAR(150)  NOT NULL,
  bio         TEXT          NOT NULL,
  email       VARCHAR(100)  NOT NULL,
  phone       VARCHAR(20),
  address     VARCHAR(200),
  linkedin    VARCHAR(255),
  github      VARCHAR(255),
  avatar_url  VARCHAR(255),
  resume_url  VARCHAR(255),
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ── Skills ───────────────────────────────────
CREATE TABLE skill_categories (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(80)  NOT NULL,
  icon       VARCHAR(10),
  sort_order INT DEFAULT 0
);

CREATE TABLE skills (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  category_id INT NOT NULL,
  name        VARCHAR(80)  NOT NULL,
  level       TINYINT DEFAULT 80 COMMENT '0-100 proficiency',
  sort_order  INT DEFAULT 0,
  FOREIGN KEY (category_id) REFERENCES skill_categories(id) ON DELETE CASCADE
);

-- ── Projects ─────────────────────────────────
CREATE TABLE projects (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  title        VARCHAR(150) NOT NULL,
  description  TEXT         NOT NULL,
  thumbnail    VARCHAR(255),
  live_url     VARCHAR(255),
  github_url   VARCHAR(255),
  featured     TINYINT(1) DEFAULT 0,
  sort_order   INT DEFAULT 0,
  created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tags (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  project_id INT NOT NULL,
  tag        VARCHAR(60) NOT NULL,
  FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

-- ── Experience ───────────────────────────────
CREATE TABLE experience (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  type        ENUM('work','education','certification') NOT NULL,
  title       VARCHAR(150) NOT NULL,
  organization VARCHAR(150) NOT NULL,
  location    VARCHAR(100),
  start_date  DATE,
  end_date    DATE,
  current     TINYINT(1) DEFAULT 0,
  description TEXT,
  sort_order  INT DEFAULT 0
);

-- ── Contact Messages ─────────────────────────
CREATE TABLE contact_messages (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(100) NOT NULL,
  email      VARCHAR(100) NOT NULL,
  subject    VARCHAR(200),
  message    TEXT         NOT NULL,
  is_read    TINYINT(1) DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ── Page Views (analytics) ───────────────────
CREATE TABLE page_views (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  page       VARCHAR(100) NOT NULL,
  ip_hash    VARCHAR(64),
  viewed_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
--  Seed Data – Toukir Ahmed
-- ============================================

INSERT INTO profile (name, title, bio, email, phone, address, linkedin, github) VALUES (
  'Md Toukir Ahmed',
  'Full Stack Developer',
  'BSc in Computer Science & Engineering from Green University of Bangladesh. Passionate about building modern web applications. Experienced with React, Spring Boot, PHP, and Vue.js. Completed an internship at Iching Software Lab working with the Quasar framework.',
  'toukirahmed876@gmail.com',
  '01679672058',
  'Khanchan, Rupgonj, Narayangonj, Bangladesh',
  'https://bd.linkedin.com/in/toukir-ahmed-tousher',
  'https://github.com/toukirahmedtushar'
);

INSERT INTO skill_categories (name, icon, sort_order) VALUES
  ('Languages',   '⌨',  1),
  ('Frameworks',  '⚙',  2),
  ('Web',         '🌐', 3),
  ('Database & Tools', '🗄', 4),
  ('Soft Skills', '💡', 5);

INSERT INTO skills (category_id, name, level, sort_order) VALUES
  (1,'Java',85,1),(1,'JavaScript',90,2),(1,'PHP',80,3),(1,'Python',60,4),(1,'C',70,5),
  (2,'React JS',90,1),(2,'Spring Boot',75,2),(2,'Vue.js',80,3),(2,'Quasar',75,4),
  (3,'HTML',95,1),(3,'CSS',90,2),(3,'Bootstrap',85,3),(3,'TailwindCSS',88,4),
  (4,'MySQL',85,1),(4,'Git',88,2),(4,'VS Code',95,3),(4,'LaTeX',70,4),
  (5,'Communication',90,1),(5,'Teamwork',92,2),(5,'Problem-Solving',88,3);

INSERT INTO projects (title, description, live_url, github_url, featured, sort_order) VALUES
  ('MyProfileHub','Full-stack skill & project tracker with complete authentication (registration, login, session management) using PHP & MySQL. Dynamic dashboard for managing skills and projects via REST APIs.','#','https://github.com/toukirahmedtushar',1,1),
  ('Food Delivery App','E-commerce food delivery platform with modern responsive UI, cart management, and order flow built entirely in React JS.','#','https://github.com/toukirahmedtushar',1,2),
  ('Pabna Bazar','Organic products e-commerce shop with clean interface, product filtering, and smooth navigation built with React and TailwindCSS.','#','https://github.com/toukirahmedtushar',1,3),
  ('E-Commerce Clothes Shop','Online clothing store with product listing, filtering, and cart functionality using vanilla JavaScript and TailwindCSS.','#','https://github.com/toukirahmedtushar',0,4),
  ('Weather App','Real-time weather application integrating OpenWeather API with a user-friendly responsive interface.','#','https://github.com/toukirahmedtushar',0,5),
  ('Health Tracer App','Health tracking application with accessible, responsive UI built with HTML, CSS, and Bootstrap.','#','https://github.com/toukirahmedtushar',0,6);

INSERT INTO project_tags (project_id, tag) VALUES
  (1,'React JS'),(1,'PHP'),(1,'MySQL'),(1,'nginx'),
  (2,'React JS'),(2,'CSS'),
  (3,'React JS'),(3,'TailwindCSS'),
  (4,'HTML'),(4,'CSS'),(4,'JavaScript'),(4,'TailwindCSS'),
  (5,'React'),(5,'JavaScript'),(5,'Weather API'),
  (6,'HTML'),(6,'CSS'),(6,'Bootstrap');

INSERT INTO experience (type, title, organization, location, start_date, end_date, current, description, sort_order) VALUES
  ('work','Frontend Developer Intern','Iching Software Lab','Bangladesh','2025-11-17','2025-12-24',0,'Worked with Vue.js and the Quasar framework to build enterprise-grade frontend features.',1),
  ('education','BSc in Computer Science & Engineering','Green University of Bangladesh','Dhaka','2021-01-01','2025-02-28',0,'Relevant coursework: Data Structures, Algorithms, OOP, Database Management, Project Management.',2),
  ('certification','Java Training Program','IIT, Jahangirnagar University (EDGE Project)','Dhaka','2024-11-01','2025-02-28',0,'80-hour intensive training on Java programming and software development fundamentals under Bangladesh Computer Council.',3),
  ('education','Higher Secondary Certificate','Islami University Technical College','Tangail','2018-01-01','2020-12-31',0,'GPA: 4.68',4),
  ('education','Secondary School Certificate','Anuhala High School','Tangail','2015-01-01','2017-12-31',0,'GPA: 4.67',5);
