# Task 22: Docker Registry Hosting on EC2

## ✅ Objective
Set up a private Docker Registry on an Ubuntu EC2 instance, push and pull Docker images, and optionally deploy a web UI to browse the registry.

## 🧱 Complete Steps with Commands

```bash
# 1. Connect to your EC2 instance
ssh -i "your-key.pem" ubuntu@<your-ec2-public-ip>

# 2. Update system and install Docker
sudo apt update
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker

# 3. Run Docker Registry container on port 5000
sudo docker run -d -p 5000:5000 --name registry registry:2

# 4. Configure Docker daemon to allow insecure registry on your IP
echo '{
  "insecure-registries": ["<your-ec2-public-ip>:5000"]
}' | sudo tee /etc/docker/daemon.json

sudo systemctl restart docker

# 5. Pull a Docker image (nginx) from Docker Hub
sudo docker pull nginx

# 6. Tag the image for your private registry
sudo docker tag nginx <your-ec2-public-ip>:5000/my-nginx

# 7. Push the image to your private registry
sudo docker push <your-ec2-public-ip>:5000/my-nginx

# 8. Verify the pushed image in the registry
curl http://localhost:5000/v2/_catalog

# Optional: 9. Run Docker Registry UI for browsing images on port 8080
sudo docker run -d -p 8080:80 \
  -e REGISTRY_URL=http://<your-ec2-public-ip>:5000 \
  --name registry-ui \
  joxit/docker-registry-ui:latest

# 10. Open your browser and visit the UI
# http://<your-ec2-public-ip>:8080

# Optional: 11. To stop and remove containers
sudo docker stop registry registry-ui
sudo docker rm registry registry-ui
