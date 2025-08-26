# ✅ Task 24 – Kubernetes Pod Autoscaling (HPA on EC2 with K3s)

# 🎯 Objective:
# Set up Kubernetes Horizontal Pod Autoscaler to automatically scale pods based on CPU usage.

# -----------------------------
# 🧱 1. Connect to EC2 instance
# -----------------------------
ssh -i "your-key.pem" ubuntu@<your-ec2-public-ip>

# -----------------------------
# 📦 2. Install K3s Kubernetes
# -----------------------------
curl -sfL https://get.k3s.io | sh -

# Optional: alias kubectl for easier use
alias kubectl='sudo k3s kubectl'

# -----------------------------
# ✅ 3. Check Kubernetes Node
# -----------------------------
kubectl get nodes

# -----------------------------
# 📊 4. Verify Metrics Server
# -----------------------------
kubectl top nodes     # Should return CPU and memory usage

# -----------------------------
# 🚀 5. Deploy Sample Nginx App
# -----------------------------
kubectl create deployment nginx --image=nginx

# -----------------------------
# 🌐 6. Expose the App (internal)
# -----------------------------
kubectl expose deployment nginx --port=80 --target-port=80 --type=ClusterIP

# -----------------------------
# ⚙️ 7. Set CPU requests/limits (required for HPA)
# -----------------------------
kubectl patch deployment nginx --patch '
spec:
  template:
    spec:
      containers:
      - name: nginx
        resources:
          requests:
            cpu: 100m
          limits:
            cpu: 200m
'

# -----------------------------
# 📈 8. Create the HPA
# -----------------------------
kubectl autoscale deployment nginx --cpu-percent=50 --min=1 --max=5

# -----------------------------
# 🔍 9. Check HPA Status
# -----------------------------
kubectl get hpa
kubectl describe hpa nginx
kubectl get hpa -w    # Watch autoscaling in real time

# -----------------------------
# 🔁 10. Generate Load (simulate traffic)
# -----------------------------
kubectl run -i --tty load-generator --image=busybox /bin/sh

# Inside the busybox pod shell:
while true; do wget -q -O- http://nginx.default.svc.cluster.local; done

# Leave this running to simulate high CPU load.

# -----------------------------
# ✅ 11. Watch Autoscaling Happen
# -----------------------------
# In a separate terminal or after exiting load-generator:
kubectl get hpa -w

# HPA should increase REPLICAS from 1 to 2...3 based on CPU

# -----------------------------
# 🧹 12. Clean up (optional)
# -----------------------------
kubectl delete deployment nginx
kubectl delete svc nginx
kubectl delete hpa nginx
kubectl delete pod load-generator

# ✅ Task 24 Completed: HPA scaled pods based on CPU usage in K3s on EC2
