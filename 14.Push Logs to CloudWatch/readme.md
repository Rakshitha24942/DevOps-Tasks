# Task 14: Push Logs to CloudWatch

## Objective
Configure an Ubuntu EC2 instance to push system logs (`/var/log/syslog`) to AWS CloudWatch Logs using the CloudWatch Agent.

## Prerequisites
- AWS account with permissions to create EC2 instances and IAM roles
- Basic knowledge of SSH and AWS Console

## Steps

### 1. Launch EC2 Instance
- Launch an Ubuntu EC2 instance.  
- Attach an IAM Role with `CloudWatchLogsFullAccess` policy.

### 2. Install CloudWatch Agent
```bash
wget https://s3.amazonaws.com/amazoncloudwatch-agent/ubuntu/amd64/latest/amazon-cloudwatch-agent.deb
sudo dpkg -i amazon-cloudwatch-agent.deb
```

### 3. Create CloudWatch Agent Config File
Create `/opt/aws/amazon-cloudwatch-agent/bin/config.json` with the following content:
```json
{
  "logs": {
    "logs_collected": {
      "files": {
        "collect_list": [
          {
            "file_path": "/var/log/syslog",
            "log_group_name": "UbuntuLogs",
            "log_stream_name": "{instance_id}"
          }
        ]
      }
    }
  }
}
```

### 4. Start the CloudWatch Agent
```bash
sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
-a fetch-config \
-m ec2 \
-c file:/opt/aws/amazon-cloudwatch-agent/bin/config.json \
-s
```

### 5. Verify the Agent is Running
```bash
sudo systemctl status amazon-cloudwatch-agent
```

### 6. Check Logs in AWS CloudWatch Console
- Go to **AWS Console → CloudWatch → Log Groups**
- Locate the `UbuntuLogs` log group
- Verify logs from `/var/log/syslog` are streaming

## Outcome
- Successfully configured CloudWatch Agent on Ubuntu EC2 to stream system logs to CloudWatch Logs.
- Logs centralized and accessible in AWS CloudWatch.

## Notes
- Default SSH user for Ubuntu EC2 instances is `ubuntu`.
- IAM Role attached to EC2 instance must have `CloudWatchLogsFullAccess` permissions.
- CloudWatch Agent installs under `/opt/aws/amazon-cloudwatch-agent/`.
