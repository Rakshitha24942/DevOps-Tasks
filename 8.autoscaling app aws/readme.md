# 🚀 Auto Scaling Flask App on AWS with ALB and EC2

This project demonstrates the deployment of a simple Flask web application on AWS using EC2, Auto Scaling Groups (ASG), Launch Templates, and an Application Load Balancer (ALB) to ensure high availability and scalability.

---

## 📌 Project Objective

Deploy a minimal Flask app on AWS EC2 instances that automatically scale in/out based on demand using Auto Scaling Group, and distribute traffic evenly through an Application Load Balancer.

---

## ⚙️ Technologies Used

- AWS EC2
- AWS Launch Templates
- Auto Scaling Group (ASG)
- Application Load Balancer (ALB)
- Target Groups
- Ubuntu 20.04
- Python3 / Flask

---

## 📁 Project Structure

```
project-root/
├── README.md
└── app.py       # Flask application
```

---

## 🐍 Flask App (app.py)

```python
from flask import Flask
app = Flask(__name__)

@app.route('/')
def home():
    return "Flask App is Running!", 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=80)
```

---

## ☁️ AWS Setup Instructions

### ✅ 1. Create Launch Template
- Base AMI: Ubuntu 20.04
- Instance type: t2.micro
- User Data Script:

```bash
#!/bin/bash
sudo apt update -y
sudo apt install python3-pip -y
pip3 install flask

cat <<EOF > /home/ubuntu/app.py
from flask import Flask
app = Flask(__name__)
@app.route('/')
def home():
    return "Flask App is Running!", 200
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)
EOF

nohup python3 /home/ubuntu/app.py > /home/ubuntu/log.txt 2>&1 &
```

---

### ✅ 2. Create Target Group
- Protocol: HTTP
- Port: 80
- Target type: Instance
- Health check path: `/`

---

### ✅ 3. Create Application Load Balancer (ALB)
- Internet-facing
- At least 2 subnets in different AZs
- Listener: HTTP (port 80)
- Forward to the above Target Group

---

### ✅ 4. Create Auto Scaling Group (ASG)
- Use the above Launch Template
- Attach it to the Target Group
- Set:
  - Min Capacity: 1
  - Desired Capacity: 1–2
  - Max Capacity: 2 or more

---

## 🖥️ Accessing the App

After setup, visit your **ALB DNS name** in the browser:

```
http://<your-alb-dns-name>.amazonaws.com
```

Expected output:
```
Flask App is Running!
```

---

## 💸 How to Stop Billing

To avoid unwanted charges:
- Go to **EC2 > Auto Scaling Groups**
- Edit your group:
  - Set **Min = 0**, **Desired = 0**, **Max = 0**
- This stops all EC2 instances (zero cost), but keeps your setup safe for future use.

---

## 📅 For Future Use

To resume the setup before a presentation:
- Set **Desired = 1 or more**
- ASG will launch new EC2s and serve traffic again

---

## 📷 Screenshots (Optional)
Include:
- Launch Template screenshot
- ALB & Target Group status
- Auto Scaling Group instances
- App running on browser

---

## 🏁 Status

✅ Completed and tested successfully  
✅ Ready for deployment and demonstration


