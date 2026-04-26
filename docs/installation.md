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
