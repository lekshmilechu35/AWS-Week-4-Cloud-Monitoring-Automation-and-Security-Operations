# AWS Week 4 – Incident Report

## Project: Cloud Monitoring, Automation and Security Operations

### 1. Objective
To monitor an EC2 instance, simulate a service failure, identify the issue through system logs, and restore normal operation.

### 2. Environment
- Cloud Provider: Amazon Web Services (AWS)
- Region: US East (N. Virginia)
- EC2 Instance: Monitoring-Server
- Operating System: Amazon Linux 2023
- Instance Type: t3.micro

### 3. Incident Description
A temporary systemd service named `week4-test` was created to simulate a service failure.

The service was started successfully and then deliberately stopped to simulate an operational issue.

### 4. Detection and Diagnosis
The service status was checked using:

`systemctl status week4-test`

System logs were collected using:

`journalctl -u week4-test --no-pager`

The logs confirmed that the service had stopped successfully.

### 5. Recovery
The service was restarted using:

`sudo systemctl start week4-test`

The service status was verified as active (running).

### 6. Evidence
The incident logs were saved in `incident_logs.txt`.

### 7. Cleanup
After collecting the evidence, the temporary test service was stopped, disabled, and its service file was removed.

### 8. Conclusion
The exercise demonstrated controlled fault simulation, systemd service management, log-based diagnosis, recovery, and incident documentation.