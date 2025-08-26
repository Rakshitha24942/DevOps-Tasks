# Load Balancer with HAProxy

This project implements a basic **load balancer using HAProxy** as part of Task 7 by Rakshitha HL.

---

## Overview

- Two static web servers (`web1` and `web2`) serve simple HTML pages using Nginx.
- HAProxy acts as a load balancer, distributing incoming requests between these two services.
- Everything is containerized using Docker and orchestrated via `docker-compose`.

---

## Folder Structure

```
7.load-balancer-haproxy/
├── docker-compose.yml
├── haproxy.cfg
├── web1/
│   └── index.html
└── web2/
    └── index.html
```

---

## How It Works

- HAProxy listens on port `8080`.
- Requests to `http://localhost:8080` are distributed to `web1` and `web2` using round-robin.
- Refreshing the page will alternate responses between:
  - `Hello from Web 1`
  - `Hello from Web 2`

---

## Usage

1. Make sure Docker and Docker Compose are installed.

2. Create the required files:

**docker-compose.yml**
```yaml
services:
  web1:
    image: nginx:alpine
    volumes:
      - ./web1:/usr/share/nginx/html
    expose:
      - 80

  web2:
    image: nginx:alpine
    volumes:
      - ./web2:/usr/share/nginx/html
    expose:
      - 80

  haproxy:
    image: haproxy:latest
    ports:
      - "8080:80"
    volumes:
      - ./haproxy.cfg:/usr/local/etc/haproxy/haproxy.cfg
    depends_on:
      - web1
      - web2
```

**haproxy.cfg**
```
global
    daemon
    maxconn 256

defaults
    mode http
    timeout connect 5000ms
    timeout client 50000ms
    timeout server 50000ms

frontend http-in
    bind *:80
    default_backend servers

backend servers
    balance roundrobin
    server web1 web1:80 check
    server web2 web2:80 check
```

**web1/index.html**
```html
<!DOCTYPE html>
<html>
<head><title>Web 1</title></head>
<body><h1>Hello from Web 1</h1></body>
</html>
```

**web2/index.html**
```html
<!DOCTYPE html>
<html>
<head><title>Web 2</title></head>
<body><h1>Hello from Web 2</h1></body>
</html>
```

---

## Run the Project

```bash
docker compose up -d
```

Open your browser and go to:  
**http://localhost:8080**

---

## Stop the Project

```bash
docker compose down
```

---

## Notes

- This setup is great for beginners to understand how load balancers work in a containerized environment.
- You can add more backend servers in the HAProxy config to scale further.

