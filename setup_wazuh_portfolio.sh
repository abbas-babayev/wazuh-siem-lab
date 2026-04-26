#!/usr/bin/env bash
set -e

cd /home/vonesec/Desktop/wazuh-siem-lab

mkdir -p screenshots docs architecture rules

cat > README.md <<'EOF'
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
EOF

cat > docs/installation.md <<'EOF'
# Installation Notes

## Server

Wazuh server was installed on Ubuntu Server 24.

Main components:

- Wazuh Manager
- Wazuh Dashboard
- Wazuh Indexer

## Agents

Three agents were deployed:

- Windows 10 agent
- Debian 13 agent
- Debian 13 agent

## General Steps

1. Installed Wazuh server.
2. Accessed Wazuh Dashboard from the browser.
3. Installed Wazuh agent on Windows 10.
4. Installed Wazuh agent on Debian 13 systems.
5. Configured agents to communicate with the Wazuh manager.
6. Verified agent registration.
7. Confirmed that all three agents appeared as active.
8. Reviewed security events, FIM, SCA, and MITRE ATT&CK dashboards.

## Useful Service Commands

### Linux agent

```bash
sudo systemctl status wazuh-agent
sudo systemctl restart wazuh-agent
sudo journalctl -u wazuh-agent -xe
```

### Wazuh manager

```bash
sudo systemctl status wazuh-manager
sudo systemctl restart wazuh-manager
sudo tail -f /var/ossec/logs/ossec.log
```

### Windows agent

```powershell
Get-Service WazuhSvc
Restart-Service WazuhSvc
```
EOF

cat > docs/testing.md <<'EOF'
# Test Scenarios

## 1. Agent Shutdown Test

One agent machine was turned off to verify whether Wazuh detects the endpoint as disconnected.

Expected result:

- Agent status changes after timeout.
- Dashboard shows the agent as disconnected.

## 2. Privileged Login Test

Logged in as an administrator/root-level user.

Expected result:

- Authentication activity appears in security events.
- MITRE mapping may show related tactics such as Privilege Escalation or Initial Access depending on the event type.

## 3. Failed Authentication Test

Several failed login attempts were generated.

Expected result:

- Authentication failure alerts are shown.
- Events appear in the security dashboard.

## 4. File Integrity Monitoring Test

A monitored file was changed.

Expected result:

- Wazuh detects file modification.
- FIM event appears in the dashboard.

## 5. Software Installation Test

Installed software/package on an endpoint.

Example:

```bash
sudo apt install neofetch
```

Expected result:

- Package/activity logs are collected.
- Related system events can be reviewed.

## 6. Service Manipulation Test

Started and stopped services on Linux/Windows endpoints.

Expected result:

- Service activity is logged.
- Related events can be investigated.

## 7. Suspicious Command Execution Test

Executed commands commonly used during enumeration.

Examples:

```bash
whoami
id
hostname
ip a
sudo -l
```

Windows examples:

```powershell
whoami
hostname
ipconfig
net user
```

Expected result:

- Some activity appears in logs depending on enabled log sources and rules.
EOF

cat > docs/architecture.md <<'EOF'
# Architecture

## Lab Design

The lab contains one Wazuh server and three monitored agents.

```text
+----------------------+
|   Wazuh Server       |
|   Ubuntu Server 24   |
|   Manager/Dashboard  |
+----------+-----------+
           |
           |
  -------------------------------
  |              |              |
  v              v              v
+---------+   +----------+   +----------+
| Win 10  |   | Debian 13|   | Debian 13|
| Agent 1 |   | Agent 2  |   | Agent 3  |
+---------+   +----------+   +----------+
```

## Components

- Wazuh Server: receives logs, processes events, and provides dashboard visibility.
- Windows Agent: sends Windows security and system events.
- Linux Agents: send Linux authentication, system, and file integrity data.
- Dashboard: used for event review, MITRE mapping, FIM, and SCA results.
EOF

cat > rules/custom_rules.xml <<'EOF'
<group name="custom_rules">

  <rule id="100001" level="7">
    <if_sid>5710</if_sid>
    <match>sudo</match>
    <description>Possible privilege escalation detected: sudo activity observed</description>
    <mitre>
      <id>T1548</id>
    </mitre>
  </rule>

  <rule id="100002" level="5">
    <match>neofetch</match>
    <description>New software execution detected: neofetch command observed</description>
  </rule>

  <rule id="100003" level="8">
    <if_sid>550</if_sid>
    <description>Critical file modified on monitored endpoint</description>
    <mitre>
      <id>T1565</id>
    </mitre>
  </rule>

  <rule id="100004" level="7">
    <match>/etc/passwd</match>
    <description>Linux account database file activity detected</description>
    <mitre>
      <id>T1098</id>
    </mitre>
  </rule>

  <rule id="100005" level="6">
    <match>net user</match>
    <description>Windows user enumeration command detected</description>
    <mitre>
      <id>T1087</id>
    </mitre>
  </rule>

</group>
EOF

cat > .gitignore <<'EOF'
.DS_Store
Thumbs.db
*.log
*.tmp
.env
EOF

echo "Project files created."
echo "Check that screenshots are named:"
echo "screenshots/dashboard.png"
echo "screenshots/agent-win10.png"
echo "screenshots/security-events.png"
echo "screenshots/mitre.png"
echo "screenshots/fim.png"

git init
git add .
git commit -m "Add Wazuh SIEM lab project" || true
echo "Now create an empty GitHub repo named wazuh-siem-lab, then run:"
echo "git branch -M main"
echo "git remote add origin git@github.com:abbas-babayev/wazuh-siem-lab.git"
echo "git push -u origin main"
