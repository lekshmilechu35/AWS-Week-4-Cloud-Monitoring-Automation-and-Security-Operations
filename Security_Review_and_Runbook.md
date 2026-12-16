# AWS Week 4 – Security Review and Operational Runbook

## 1. Security Review

### EC2 Security Group
- Inbound rules: No inbound rules configured.
- Outbound rules: All traffic allowed.
- Remote administration: AWS Systems Manager Session Manager.
- No public SSH access configured.

### IAM Role
IAM role: `Week4-EC2-SSM-Role`

Attached policies:
- `AmazonSSMManagedInstanceCore`
- `CloudWatchAgentServerPolicy`

These policies support secure Systems Manager access and CloudWatch monitoring.

## 2. Monitoring Configuration

- CloudWatch dashboard: `Week4-Monitoring-Dashboard`
- CPU alarm: `Week4-High-CPU-Alarm`
- Metric: EC2 CPUUtilization
- Statistic: Average
- Period: 5 minutes
- Threshold: Greater than 70%
- CloudWatch log group: `/week4/ec2/system`
- Log retention: 1 day

## 3. Operational Runbook

### Connect to EC2
1. Open AWS EC2 Console.
2. Select Monitoring-Server.
3. Choose Connect.
4. Open Session Manager.

### Run System Health Check
Execute:

`cd /home/ssm-user`

`./system_health_check.sh`

### Check CPU Monitoring
1. Open CloudWatch.
2. Navigate to Alarms.
3. Check Week4-High-CPU-Alarm.
4. Review the CPU metric and alarm status.

### Review Logs
1. Open CloudWatch Logs.
2. Open `/week4/ec2/system`.
3. Select the instance log stream.
4. Review available events.

### Diagnose a Service Issue
Use:

`sudo systemctl status SERVICE_NAME`

Review logs using:

`sudo journalctl -u SERVICE_NAME --no-pager`

### Recovery
If an approved service has stopped unexpectedly, investigate the cause and restart it when appropriate:

`sudo systemctl start SERVICE_NAME`

Verify its status afterward.

## 4. Cost and Security Considerations
- CloudWatch log retention configured for 1 day.
- No unnecessary inbound access configured.
- Systems Manager used instead of SSH.
- Temporary fault simulation service removed after testing.
- Review AWS resource usage to avoid unnecessary charges.

## 5. Conclusion
This review demonstrates AWS monitoring, IAM permissions, security group inspection, operational troubleshooting, and incident response practices.