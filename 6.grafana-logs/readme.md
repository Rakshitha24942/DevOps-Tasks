# Grafana Logs Monitoring with Loki & Promtail

This setup uses Docker Compose to run Grafana, Loki, and Promtail for viewing logs from local files.

---

## 📁 Project Structure

```
6.grafana-logs/
│
├── docker-compose.yml
├── promtail-config.yaml
├── logs/
│   └── test.log
└── README.md
```

---

## 🧰 Requirements

- Docker
- Docker Compose

---

## ▶️ Run the Setup

```bash
cd "6.grafana-logs"
docker-compose up -d
```

---

## 🌐 Access Grafana

- Visit: [http://localhost:3001](http://localhost:3001)
- Login: `admin` / `admin`
- Set up **Loki** as the data source if not already

---

## 🔍 View Logs

- Go to **Explore**
- Choose datasource: `loki`
- Use query:

```logql
{job="windowslogs"}
```

---

## 📝 Promtail Config

Promtail reads logs from `logs/*.log`:

```yaml
scrape_configs:
  - job_name: windows-logs
    static_configs:
      - targets: [localhost]
        labels:
          job: windowslogs
          __path__: /var/log/*.log
```

---

## 🧹 Stop & Clean

```bash
docker-compose down
```

---

## 📌 Notes

- Edit `test.log` or add more `.log` files in the `logs/` folder.
- Refresh Grafana to see updates.

