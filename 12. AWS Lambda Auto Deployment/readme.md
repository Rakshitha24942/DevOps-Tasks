# 🚀 Task 12: AWS Lambda - Hello World

This task demonstrates how to create and test a basic AWS Lambda function using the AWS Console.

---

## ✅ Objective

Create a simple "Hello World" Lambda function using Python and invoke it with a test event.

---

## 📌 Prerequisites

- AWS account with Lambda access
- IAM role with `AWSLambdaBasicExecutionRole` policy
- Region: `ap-south-1` (Mumbai)

---

## 🛠️ Steps

### 1. Create IAM Role for Lambda

1. Go to [IAM Console](https://console.aws.amazon.com/iam/)
2. Create a role with:
   - **Trusted entity**: AWS Service
   - **Use case**: Lambda
   - **Permissions**: Attach policy `AWSLambdaBasicExecutionRole`
3. Name it: `lambda-basic-execution-role`

---

### 2. Create Lambda Function

1. Go to [Lambda Console](https://console.aws.amazon.com/lambda/)
2. Click **Create function**
3. Choose:
   - Author from scratch
   - Name: `my-first-lambda`
   - Runtime: `Python 3.12`
   - Execution role: Use existing role → `lambda-basic-execution-role`
4. Click **Create function**

---

### 3. Add Hello World Code

Replace the default code with:

```python
def lambda_handler(event, context):
    name = event.get("name", "Guest")
    return {
        'statusCode': 200,
        'body': f'Hello, {name}!'
    }
```

Click **Deploy**

---

### 4. Create a Test Event

1. Click the **Test** button
2. In the "Configure test event" modal:
   - Event name: `Testevent`
   - Replace event JSON with:

```json
{
  "name": "Rakshitha"
}
```

3. Click **Save**
4. Click **Test** again to invoke the function

---

### 5. Verify Output

- You should see:
  - **Execution succeeded**
  - **Response**:
    ```json
    {
      "statusCode": 200,
      "body": "Hello, Rakshitha!"
    }
    ```

---

### 6. View Logs in CloudWatch

- From Lambda Console:
  - Go to **Monitor** tab → Click **View logs in CloudWatch**
  - Or click the **logs** link after test execution
- Logs show:
  - Start & end of function
  - Any `print` or `logger.info()` statements

---

## 🧾 Notes

- No need to stop Lambda or IAM role — costs are usage-based
- IAM roles do not incur charges
- You can delete the function if no longer needed

---

## ✅ Task Status: **Completed**

- [x] Lambda created  
- [x] Test event executed  
- [x] Response verified  
- [x] Logs checked
