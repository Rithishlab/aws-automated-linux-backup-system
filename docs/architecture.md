# AWS Automated Linux Backup System – Architecture

## 1. Project Objective
To automate Linux server file backups and store them securely in Amazon S3.

## 2. Architecture Components

### Amazon EC2
Provides the Ubuntu Linux virtual server.

### Linux Shell Script
Collects and compresses important files into backup archives.

### Cron Job
Automatically executes the backup script at scheduled intervals.

### AWS IAM Role
Provides secure permission for EC2 to access Amazon S3.

### Amazon S3
Stores the backup archives in cloud storage.

## 3. Workflow

1. Launch an Ubuntu EC2 instance.
2. Create sample files for backup.
3. Execute the Shell Script.
4. Compress files using TAR.
5. Schedule automatic execution using Cron.
6. Upload backup archives to Amazon S3.
7. Verify uploaded files and test restoration.

## 4. Security
- Use IAM roles instead of hardcoded AWS credentials.
- Apply least-privilege permissions.
- Keep backup storage private.

## 5. Project Status
Architecture planned. AWS implementation and testing pending.
