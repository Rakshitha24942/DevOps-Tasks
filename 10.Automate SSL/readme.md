# Task 10: Automate SSL using Let's Encrypt

## 📌 Objective

Secure a web application using HTTPS by automating the issuance and renewal of SSL certificates with **Let's Encrypt** and **Certbot**.

## 🧰 Tools & Technologies

- Let's Encrypt (SSL Certificate Authority)  
- Certbot (for certificate management)  
- NGINX Web Server  
- DuckDNS (Free Dynamic DNS Service)  
- Ubuntu Server (EC2)

## 🔧 Steps Followed

1. **Configure DuckDNS Subdomain**
   - Registered subdomain: `rakshitha123.duckdns.org`
   - Mapped the domain to my EC2 public IP using the DuckDNS token.
   - Verified domain mapping using `curl ifconfig.me` and opening `http://rakshitha123.duckdns.org`

2. **Install NGINX**
   ```bash
   sudo apt update
   sudo apt install nginx -y
   ```

3. **Check NGINX Status**
   ```bash
   sudo systemctl status nginx
   ```

4. **Install Certbot with NGINX plugin**
   ```bash
   sudo apt install certbot python3-certbot-nginx -y
   ```

5. **Obtain SSL Certificate**
   ```bash
   sudo certbot --nginx -d rakshitha123.duckdns.org
   ```

6. **Verify Auto-Renewal (Dry Run)**
   ```bash
   sudo certbot renew --dry-run
   ```

7. **Allow NGINX through Firewall (if needed)**
   ```bash
   sudo ufw allow 'Nginx Full'
   ```

## ✅ Output Verification

- Successfully accessed: `https://rakshitha123.duckdns.org`
- Saw the NGINX welcome page with a **lock icon** in the browser indicating a valid SSL certificate.
- Certificate issued by Let's Encrypt and auto-renewal scheduled.
- HTTP is redirected to HTTPS automatically.

## 📅 Renewal Info

- Certificate valid for 90 days.
- Auto-renewal handled by Certbot's systemd timer or cron.

## 📝 Notes

- DuckDNS used as a free domain name solution.
- SSL setup is automated via Certbot, no manual renewal required.
