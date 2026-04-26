# Wazuh SIEM Lab: Server + 3 Agents

## Overview

This project demonstrates a deployed Wazuh SIEM lab with centralized monitoring of multiple endpoints.

The environment includes one Wazuh server and three agents across Windows and Linux systems. The main goal was to practice SIEM deployment, endpoint visibility, log collection, File Integrity Monitoring, MITRE ATT&CK mapping, and basic SOC investigation workflows.

## Lab Architecture

| Component | System |
|---|---|
| Wazuh Server | Ubuntu Server 24 |
| Agent 1 | Windows 10 |
| Agent 2 | Debian 13 |
| Agent 3 | Debian 13 |
| Environment | Virtualized lab environment |

## Implemented Features

- Wazuh server installation and configuration
- Three Wazuh agents deployed and connected
- Windows and Linux endpoint monitoring
- Security event collection
- File Integrity Monitoring (FIM)
- MITRE ATT&CK mapping
- Security Configuration Assessment (SCA)
- Basic alert investigation
- Agent troubleshooting and service verification

## Screenshots

### Agents Overview

![Agents Overview](screenshots/dashboard.png)

### Windows Agent Details

![Windows Agent](screenshots/agent-win10.png)

### Security Events Dashboard

![Security Events](screenshots/security-events.png)

### MITRE ATT&CK Dashboard

![MITRE ATT&CK](screenshots/mitre.png)

### File Integrity Monitoring

![FIM](screenshots/fim.png)

## Test Scenarios

| Test Case | Description | Expected Result | Status |
|---|---|---|---|
| Agent connection | Registered three endpoints in Wazuh | Agents appear as active | Completed |
| Agent shutdown | Turned off one monitored machine | Agent eventually becomes disconnected | Completed |
| Admin/root login | Logged in with privileged account | Authentication activity appears in logs | Completed |
| Failed login attempts | Entered wrong credentials several times | Authentication failure events generated | Completed |
| File modification | Changed monitored files | FIM detects modified file | Completed |
| Software installation | Installed a package such as neofetch | Package/activity logs collected | Completed |
| Service manipulation | Started/stopped system services | System activity logged | Completed |
| Suspicious command execution | Ran commands such as whoami, ipconfig/ifconfig, net user, sudo | Command/security events reviewed | Completed |

## Custom Rules

Custom detection logic was prepared for:

- Suspicious command execution
- Critical file modification
- Authentication failures
- Privilege escalation indicators
- New software execution

Example rules are stored in:

```text
rules/custom_rules.xml
```

## Troubleshooting Notes

During the lab, several issues were reviewed:

- Agents not appearing immediately in the dashboard
- Delay between endpoint activity and Wazuh alerts
- Agent active/disconnected status not updating instantly
- FIM events requiring correct monitored paths
- Windows/Linux log differences

Troubleshooting steps included:

- Checking Wazuh agent service status
- Verifying manager IP address in the agent configuration
- Restarting Wazuh manager and agent services
- Checking firewall/network connectivity
- Reviewing agent registration and dashboard filters

## Skills Demonstrated

- SIEM deployment
- Endpoint monitoring
- Windows and Linux administration
- Wazuh agent configuration
- Log analysis
- File Integrity Monitoring
- MITRE ATT&CK basics
- SOC investigation workflow
- Troubleshooting and documentation

## Conclusion

This lab helped me understand how Wazuh collects endpoint telemetry, how agents communicate with the manager, and how a SOC analyst can use Wazuh dashboards to investigate security events, monitor endpoints, and validate system activity.
