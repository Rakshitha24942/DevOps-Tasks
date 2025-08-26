# Task 21: Custom systemd Service Creation

## ✅ Objective
Create a custom systemd service on an Ubuntu EC2 instance that runs a simple script periodically and logs its output.

## 🧱 Complete Steps with Commands

```bash
# 1. Connect to EC2 instance
ssh -i "yourkey.pem" ubuntu@<public-ip>

# 2. Create the script file
cat << 'EOF' | sudo tee /home/ubuntu/my_script.sh
#!/bin/bash
while true
do
  echo "$(date) - My custom service is running..." >> /var/log/my_service.log
  sleep 10
done
EOF

# 3. Make the script executable
sudo chmod +x /home/ubuntu/my_script.sh

# 4. Create the systemd service file
cat << 'EOF' | sudo tee /etc/systemd/system/myservice.service
[Unit]
Description=My Custom Service
After=network.target

[Service]
ExecStart=/home/ubuntu/my_script.sh
Restart=always
User=ubuntu

[Install]
WantedBy=multi-user.target
EOF

# 5. Reload systemd manager configuration
sudo systemctl daemon-reload

# 6. Enable service to start on boot
sudo systemctl enable myservice

# 7. Start the service
sudo systemctl start myservice

# 8. Check service status
sudo systemctl status myservice

# 9. View service log output
sudo tail -f /var/log/my_service.log

# To stop the service temporarily
sudo systemctl stop myservice
sudo systemctl disable myservice   # Optional

# To restart the service later (for demo)
sudo systemctl enable myservice
sudo systemctl start myservice
sudo systemctl status myservice
sudo tail -f /var/log/my_service.log
