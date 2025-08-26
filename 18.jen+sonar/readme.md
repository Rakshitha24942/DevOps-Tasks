# Task 18: Jenkins + SonarQube Integration

This document guides you through integrating SonarQube with Jenkins on an Ubuntu EC2 instance. After completing this task, Jenkins will automatically analyze code quality using SonarQube.

---

## Prerequisites

- Ubuntu EC2 instance with Java 17+ installed
- Jenkins installed and running on the EC2 instance
- SonarQube installed and running on the EC2 instance
- Basic Linux and Jenkins knowledge

---

## Step 1: Generate SonarQube Token

1. Open SonarQube UI in browser:  
   `http://<your-ec2-ip>:9000`

2. Login as admin (default: `admin` / `admin`)

3. Click your user icon (top right) → **My Account** → **Security**

4. Click **Generate Tokens**

5. Enter token name, e.g., `jenkins-token`

6. Click **Generate** and copy the token (you will use this in Jenkins)

---

## Step 2: Configure Jenkins SonarQube Integration

### 2.1 Install SonarQube Scanner Plugin

- In Jenkins UI, go to **Manage Jenkins** → **Manage Plugins**
- Under **Available**, search for **SonarQube Scanner**
- Install the plugin and restart Jenkins if needed

### 2.2 Add SonarQube Server in Jenkins

- Go to **Manage Jenkins** → **Configure System**
- Scroll to **SonarQube servers** section
- Click **Add SonarQube**
  - Name: `MySonarQube`
  - Server URL: `http://<your-ec2-ip>:9000`
  - Credentials: Add the token generated in Step 1 (as “Secret Text” credential)
- Check **Enable injection of SonarQube server configuration into the build environment**
- Click **Save**

### 2.3 Configure SonarQube Scanner Tool

- Go to **Manage Jenkins** → **Global Tool Configuration**
- Scroll to **SonarQube Scanner**
- Click **Add SonarQube Scanner**
  - Name: `SonarScanner`
  - Check **Install automatically**
- Click **Save**

---

## Step 3: Create Jenkins Job to Run SonarQube Analysis

1. In Jenkins, click **New Item**

2. Enter job name, e.g., `sonarqube-demo`

3. Select **Freestyle project** and click **OK**

4. (Optional) Skip **Source Code Management** if you want a demo without Git

5. Scroll down to **Build Environment** section  
   - Check **Prepare SonarQube Scanner environment**

6. Scroll to **Build** section  
   - Click **Add build step** → **Execute SonarQube Scanner**

7. In the **Analysis properties** box, paste:

    ```
    sonar.projectKey=demo
    sonar.projectName=Demo Project
    sonar.projectVersion=1.0
    sonar.sources=.
    ```

8. (Optional) Before SonarQube Scanner step, add **Execute shell** build step with:

    ```bash
    echo "public class Demo {}" > Demo.java
    ```

9. Click **Save**

---

## Step 4: Run Job and Verify Results

- In Jenkins job page, click **Build Now**

- Wait for the build to complete successfully (status: SUCCESS)

- Open SonarQube UI:  
  `http://<your-ec2-ip>:9000/dashboard?id=demo`

- You should see the analysis results of your demo project

---

## Troubleshooting Tips

- Ensure SonarQube service is running (`sudo systemctl status sonarqube`)

- Make sure Jenkins can access SonarQube URL and token is valid

- SonarQube requires Java 17 or later and at least 2GB RAM for smooth operation

---

# Congratulations! 🎉

You have completed the Jenkins + SonarQube integration and can now automate code quality scans.

---

If you want help writing Jenkins pipelines or scanning real projects, feel free to ask!
