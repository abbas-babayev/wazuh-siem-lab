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
