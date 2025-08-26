# ✅ Task 25 – Slack Alerts for CI/CD

# 🎯 Objective:
# Set up Slack alerts in GitHub Actions to receive CI/CD workflow status notifications in a Slack channel.

---

# -----------------------------
# 🧱 1. Create Slack Channel
# -----------------------------
# ➤ Go to your Slack workspace
# ➤ Create a new public or private channel (e.g., #ci-cd-alert)

---

# -----------------------------
# ⚙️ 2. Create Slack App and Webhook
# -----------------------------
# ➤ Visit https://api.slack.com/apps
# ➤ Click “Create New App” → From scratch
# ➤ Name it (e.g., CI-CD-Notifier), choose your workspace
# ➤ Under “Features”, click **Incoming Webhooks**
# ➤ Turn on **Activate Incoming Webhooks**
# ➤ Scroll down and click **Add New Webhook to Workspace**
# ➤ Select your channel (e.g., #ci-cd-alert) → Click **Allow**
# ➤ Copy the generated **Webhook URL**

---

# -----------------------------
# 🔐 3. Add Slack Webhook to GitHub Secrets
# -----------------------------
# ➤ Go to your GitHub repository
# ➤ Navigate to Settings → Secrets and variables → Actions
# ➤ Click **New repository secret**
# ➤ Name: `SLACK_WEBHOOK`
# ➤ Value: *paste the webhook URL you copied from Slack*

---

# -----------------------------
# 📝 4. Create GitHub Actions Workflow
# -----------------------------
# ➤ In your GitHub repository, create the file below:

Path: `.github/workflows/ci-slack.yml`

```yaml
name: CI/CD with Slack Alerts

on:
  push:
    branches:
      - main

jobs:
  slackNotification:
    runs-on: ubuntu-latest
    steps:
      - name: Slack Notification
        uses: 8398a7/action-slack@v3
        with:
          status: ${{ job.status }}
        env:
          SLACK_WEBHOOK_URL: ${{ secrets.SLACK_WEBHOOK }}
```

---

# -----------------------------
# 💾 5. Commit and Push the Workflow File
# -----------------------------
git add .github/workflows/ci-slack.yml  
git commit -m "Added Slack notification workflow"  
git push origin main

# ➤ This push will automatically trigger the GitHub Actions workflow

---

# -----------------------------
# ✅ 6. Verify Slack Notification
# -----------------------------
# ➤ Go to the **Actions** tab of your GitHub repo
# ➤ Confirm that the CI/CD workflow ran successfully
# ➤ Now open your Slack channel (`#ci-cd-alert`)
# ➤ You should see a message like:

🚀 CI/CD Job Completed!

---

# 🧹 7. Clean Up (Optional)
# -----------------------------
# ➤ To delete the workflow:
rm .github/workflows/ci-slack.yml  
git commit -am "Removed Slack workflow"  
git push

# ➤ To remove the Slack secret:
#   GitHub → Settings → Secrets → Delete `SLACK_WEBHOOK`

---

# ✅ Task 25 Completed:
Slack alerts for CI/CD GitHub Actions are successfully integrated and functional!