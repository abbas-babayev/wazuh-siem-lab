# Architecture

The lab consists of a centralized Wazuh server and three monitored agents.

All endpoints send logs and security events to the Wazuh manager.

Communication is performed over standard Wazuh ports:
- 1514 (log collection)
- 1515 (agent registration)

The environment is deployed in a virtualized lab setup.

Components:

- Wazuh Server (Ubuntu Server 24)
- Windows 10 Agent
- Debian 13 Agent (x2)

The architecture simulates a small SOC-monitored infrastructure.
