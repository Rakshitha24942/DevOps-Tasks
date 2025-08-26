# 🚀 WordPress Deployment with Docker Compose

This project deploys a WordPress site using Docker Compose. It includes both WordPress and MySQL containers configured to work together.

---

## 📦 Project Structure

```
wordpress-docker/
├── docker-compose.yml
└── README.md
```

---

## 🧰 Prerequisites

- Docker installed  
- Docker Compose installed (`docker compose version` or `docker-compose --version`)

---

## ⚙️ Setup Steps

### 1. Create Project Folder

```bash
mkdir wordpress-docker
cd wordpress-docker
```

### 2. Create `docker-compose.yml` File

```yaml
version: '3.1'

services:
  db:
    image: mysql:5.7
    restart: always
    environment:
      MYSQL_DATABASE: wordpress
      MYSQL_USER: wordpress
      MYSQL_PASSWORD: wordpress
      MYSQL_ROOT_PASSWORD: rootpass
    volumes:
      - db_data:/var/lib/mysql

  wordpress:
    depends_on:
      - db
    image: wordpress:latest
    ports:
      - "8080:80"
    restart: always
    environment:
      WORDPRESS_DB_HOST: db:3306
      WORDPRESS_DB_NAME: wordpress
      WORDPRESS_DB_USER: wordpress
      WORDPRESS_DB_PASSWORD: wordpress

volumes:
  db_data:
```

---

## ▶️ Run the Application

```bash
docker-compose up -d
```

This command starts both the WordPress and MySQL containers in detached mode.

---

## 🌐 Access WordPress

Open your browser and go to:

```
http://localhost:8080
```

Then:

1. Choose your language  
2. Enter:
   - Site Title
   - Admin Username
   - Password
   - Email (any format is fine for local use)
3. Click **Install WordPress**
4. Log in at `http://localhost:8080/wp-admin`

---

## 🧼 Stop the Application

To stop and remove the containers:

```bash
docker-compose down
```

Your data remains saved in the `db_data` volume.

---

## ✅ Task Completed

You have successfully deployed WordPress using Docker Compose.
