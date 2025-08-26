# Task 16: Automate Database Backup on EC2 using Cron

## Objective  
Automate daily backups of a MySQL database on an Ubuntu EC2 instance using a shell script and cron jobs.

## Tools Used  
- AWS EC2 (Ubuntu)  
- MySQL Server  
- Bash scripting  
- Cron scheduler  

## Full Steps and Commands  

```bash
# 1. Connect to EC2 Instance via SSH
ssh -i "path/to/yourkey.pem" ubuntu@your-ec2-ip

# 2. Login to MySQL and create sample database and table
sudo mysql -u root -p
# Then inside MySQL prompt run:
CREATE DATABASE testdb;
USE testdb;
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50)
);
INSERT INTO users (name) VALUES ('Alice'), ('Bob');
EXIT;

# 3. Create backup directory
mkdir -p /home/ubuntu/db_backups

# 4. Create backup script file
nano /home/ubuntu/db_backups/backup.sh
# Paste this script (replace YourRootPassword):
#!/bin/bash
USER="root"
PASSWORD="YourRootPassword"
DATABASE="testdb"
BACKUP_DIR="/home/ubuntu/db_backups"
DATE=$(date +"%Y%m%d_%H%M")
mysqldump -u $USER -p$PASSWORD $DATABASE > $BACKUP_DIR/${DATABASE}_$DATE.sql
# Delete backups older than 7 days
find $BACKUP_DIR -type f -name "*.sql" -mtime +7 -exec rm {} \;

# Save and exit nano (Ctrl+O, Enter, Ctrl+X)

# 5. Make script executable
chmod +x /home/ubuntu/db_backups/backup.sh

# 6. Test script manually
/home/ubuntu/db_backups/backup.sh
ls -ltr /home/ubuntu/db_backups/

# 7. Setup cron job to run daily at 2 AM
crontab -e
# Add the following line at the end:
0 2 * * * /home/ubuntu/db_backups/backup.sh >> /home/ubuntu/db_backups/backup.log 2>&1
# Save and exit crontab

# 8. Verify backups and logs after scheduled run
ls -ltr /home/ubuntu/db_backups/
cat /home/ubuntu/db_backups/backup.log

# 9. (Optional) Download backups to local machine
scp -i "path/to/yourkey.pem" ubuntu@your-ec2-ip:/home/ubuntu/db_backups/* /local/path/to/save/
