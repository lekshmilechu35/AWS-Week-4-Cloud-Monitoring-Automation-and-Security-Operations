# IT Simplera Solutions
# AWS Week 4 – Cloud Monitoring, Automation and Security Operations

## Project Overview

This project was completed as part of my AWS Cloud Computing Internship. It focuses on cloud infrastructure monitoring, log management, Bash automation, incident troubleshooting, and security operations using Amazon Web Services (AWS).

## Objectives

- Monitor EC2 instance performance using Amazon CloudWatch.
- Configure CPU utilization alarms.
- Collect system logs using CloudWatch Agent.
- Create a CloudWatch monitoring dashboard.
- Automate system health checks using Bash scripting.
- Simulate service failure and perform recovery.
- Review IAM permissions and security group configurations.

## AWS Environment

| Configuration | Details |
|---|---|
| Cloud Provider | Amazon Web Services |
| Region | US East (N. Virginia) |
| EC2 Instance | Monitoring-Server |
| Instance Type | t3.micro |
| Operating System | Amazon Linux 2023 |
| Security Group | Week4sg |
| IAM Role | Week4-EC2-SSM-Role |
| Remote Access | AWS Systems Manager Session Manager |

## AWS Services and Tools Used

- Amazon EC2
- Amazon CloudWatch
- CloudWatch Agent
- AWS Systems Manager
- AWS IAM
- Security Groups
- Bash Shell Scripting
- Linux systemd and journalctl

## Tasks Completed

### 1. EC2 Monitoring

- Inspected EC2 CPU utilization metrics.
- Created a CloudWatch alarm named `Week4-High-CPU-Alarm`.
- Configured the alarm to trigger when average CPU utilization exceeds 70% over a 5-minute period.

### 2. CloudWatch Dashboard

Created `Week4-Monitoring-Dashboard` with a CPU utilization line graph to monitor EC2 performance.

### 3. CloudWatch Agent and Log Management

- Installed and configured CloudWatch Agent.
- Collected `/var/log/cloud-init-output.log`.
- Created log group `/week4/ec2/system`.
- Configured log retention for 1 day.
- Verified log streams and events.

### 4. Bash Automation – System Health Check

Created `system_health_check.sh` to collect:

- Hostname
- System date and time
- System uptime
- Disk usage
- Memory usage
- CPU information

**Execution:**

```bash
chmod +x system_health_check.sh
./system_health_check.sh
```

The output was saved in `system_health_output.txt`.

### 5. Fault Simulation and Incident Recovery

- Created a temporary systemd service named `week4-test`.
- Started and verified the service.
- Stopped the service to simulate a controlled failure.
- Diagnosed the service using `systemctl` and `journalctl`.
- Restarted the service and verified recovery.
- Saved incident logs in `incident_logs.txt`.
- Removed the temporary service after testing.

### 6. Security Review

**Security Group – Week4sg**
- Inbound rules: No inbound rules configured.
- Outbound rules: All traffic allowed.
- Remote administration through Session Manager.

**IAM Role – Week4-EC2-SSM-Role**

Attached policies:
- `AmazonSSMManagedInstanceCore`
- `CloudWatchAgentServerPolicy`


## Project Outcomes

Successfully completed hands-on exercises involving:

- EC2 infrastructure monitoring.
- CloudWatch metrics, alarms, and dashboards.
- Centralized log collection and retention.
- Bash-based system health monitoring.
- Linux service troubleshooting and recovery.
- AWS IAM and security group review.

## Learning Outcomes

This project provided practical experience with AWS monitoring tools, Linux administration, Bash scripting, incident response, and basic cloud security operations.


## Author

**Lekshmi A.**
IT SIMPLERA SOLUTIONS
AWS Cloud Computing Internship – Week 4
