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
