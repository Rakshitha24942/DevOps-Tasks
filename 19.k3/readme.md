# Task 19: K3s Lightweight Kubernetes Setup on EC2

## ✅ Objective

To set up a single-node Kubernetes cluster using **K3s** on an Ubuntu EC2 instance.

## 🛠️ Tools Used

* Ubuntu 22.04 EC2 Instance
* K3s (Lightweight Kubernetes)

## 🧱 Steps Performed

### 1. ✅ Launch EC2 Instance & SSH

```bash
ssh -i "your-key.pem" ubuntu@<your-ec2-public-ip>
```

### 2. ✅ Update System and Install `curl`

```bash
sudo apt update
sudo apt install curl -y
```

### 3. ✅ Install K3s

```bash
curl -sfL https://get.k3s.io | sh -
```

### 4. ✅ Verify K3s Installation

```bash
# Check node status
sudo kubectl get nodes

# Check system pods
sudo kubectl get pods -A
```

### 5. ✅ Create Deployment

```bash
sudo k3s kubectl create deployment nginx --image=nginx
```

### 6. ✅ Expose Deployment with NodePort

```bash
sudo k3s kubectl expose deployment nginx --port=80 --type=NodePort
```

### 7. ✅ Check Exposed Service

```bash
sudo k3s kubectl get svc
```

> Note the `NodePort` port, e.g., `31283`. Access your app via: `http://<your-ec2-ip>:31283`

## ✅ Output Example

```bash
NAME         TYPE        CLUSTER-IP     EXTERNAL-IP   PORT(S)        AGE
kubernetes   ClusterIP   10.43.0.1      <none>        443/TCP        23m
nginx        NodePort    10.43.20.209   <none>        80:31283/TCP   64s
```

## 📌 Notes

* Make sure to open the NodePort range `30000-32767` in your EC2 security group.
* If you face permission issues with `kubectl`, use `sudo k3s kubectl`.

## 🧪 Demo Checklist

```bash
# After connecting to EC2:
sudo kubectl get nodes
sudo kubectl get pods -A
sudo kubectl get svc
```

✅ Task 19 Completed.
