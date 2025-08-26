# Task 04 – Basic Kubernetes App Deployment

## Objective:
Deploy a custom static website using Kubernetes and Minikube.

## Files:
- deployment.yaml
- service.yaml
- Dockerfile (if custom image used)
- index.html (or custom site files)

## Steps:
- Installed Minikube and kubectl on Windows
- Started Minikube cluster using `minikube start`
- Built a custom Docker image for my web page (if used)
- Created a Kubernetes Deployment to serve my custom site
- Created a NodePort Service to expose it
- Used `minikube service` to access the app in browser

## Result:
✅ Successfully deployed my own static website on a local Kubernetes cluster using Minikube
