# Task 17: Linux Firewall with UFW

## ✅ Objective
To secure an Ubuntu EC2 instance using UFW (Uncomplicated Firewall) by allowing only necessary ports and blocking all others.

## 🛠️ Tools Used
- Ubuntu 22.04 EC2 Instance
- UFW (Uncomplicated Firewall)

## 🧱 Steps Performed

### 1. ✅ Connected to EC2 Instance via SSH
```bash
ssh -i "yourkey.pem" ubuntu@<public-ip>
```

### 2. ✅ Checked and Installed UFW
```bash
sudo apt update
sudo apt install ufw -y
sudo ufw status
```

### 3. ✅ Set Secure Default Policies
```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

### 4. ✅ Allowed SSH Access (Port 22)
```bash
sudo ufw allow ssh
```

> Ensures I stay connected to the instance after enabling the firewall.

### 5. ✅ (Optional) Allowed Web Server Ports
```bash
sudo ufw allow 80/tcp   # HTTP
sudo ufw allow 443/tcp  # HTTPS
```

> Only needed if hosting a website or app.

### 6. ✅ Enabled the Firewall
```bash
sudo ufw enable
```

> Confirmed with `y` when prompted.

### 7. ✅ Verified Firewall Rules and Status
```bash
sudo ufw status verbose
```

**Sample Output:**
```
Status: active
Default: deny (incoming), allow (outgoing)

To                         Action      From
--                         ------      ----
22/tcp                     ALLOW IN    Anywhere
80/tcp                     ALLOW IN    Anywhere
443/tcp                    ALLOW IN    Anywhere
```

## ✅ Outcome
- The EC2 instance is protected by UFW.
- Only ports 22 (SSH), 80 (HTTP), and 443 (HTTPS) are open.
- All other incoming connections are blocked by default.

## 📌 Notes
- UFW configuration is persistent — it will remain active after reboot.
- If EC2 instance is stopped and restarted, update your public IP before SSH.

## 🧪 To Show in Demo
```bash
# Start instance (from AWS Console)
# SSH into instance
ssh -i "yourkey.pem" ubuntu@<new-ip>

# Show firewall status
sudo ufw status verbose
```

✅ Task 17 Completed.
