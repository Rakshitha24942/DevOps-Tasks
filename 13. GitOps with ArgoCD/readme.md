# Task 13: GitOps with ArgoCD

This task demonstrates how to deploy a Kubernetes application using **ArgoCD** and **GitOps** methodology.

---

## ✅ Prerequisites

- Minikube running
- ArgoCD installed
- GitHub repository created (e.g. `my-nginx-app`) with deployment YAML
- ArgoCD exposed on localhost via port-forward

---

## 📁 Project Structure

```
13.gitops-with-argocd/
└── my-nginx-app/
    └── deployment.yaml
```

---

## ⚙️ Commands Used

### 1. Start Minikube

```bash
minikube start
```

> If resource error shows:
- Increase Docker memory: Docker Desktop > Settings > Resources > Set Memory > 3GB+
- Restart Docker and Minikube

---

### 2. Install ArgoCD

```bash
kubectl create namespace argocd

kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

---

### 3. Expose ArgoCD UI

```bash
kubectl port-forward svc/argocd-server -n argocd 8080:443
```

Then visit: [https://localhost:8080](https://localhost:8080)

---

### 4. Get ArgoCD admin password

> For Windows PowerShell:

```powershell
$encoded = kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}"
[System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($encoded))
```

---

### 5. Create GitHub repo and push YAML

Create and push this to GitHub under repo (e.g., `my-nginx-app`):

```yaml
# deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: my-nginx-app
spec:
  replicas: 2
  selector:
    matchLabels:
      app: my-nginx-app
  template:
    metadata:
      labels:
        app: my-nginx-app
    spec:
      containers:
        - name: nginx
          image: nginx
          ports:
            - containerPort: 80
```

---

### 6. Create ArgoCD Application YAML

```yaml
# argo-nginx-app.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: my-nginx-app
  namespace: argocd
spec:
  project: default
  source:
    repoURL: 'https://github.com/YOUR_USERNAME/my-nginx-app'
    targetRevision: HEAD
    path: .
  destination:
    server: https://kubernetes.default.svc
    namespace: default
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
```

> Replace `YOUR_USERNAME` with your actual GitHub username.

---

### 7. Apply Application YAML

```bash
kubectl apply -f argo-nginx-app.yaml
```

---

## ✅ Verification

- Go to [https://localhost:8080](https://localhost:8080)
- Log in with `admin` and the password from earlier
- You should see the `my-nginx-app` deployed
- Status should be: ✅ **Synced**, ✅ **Healthy**

---

## 🏁 Task Status

✅ **Completed Task 13: GitOps with ArgoCD**
