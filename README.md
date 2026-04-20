# Splunk SIEM Alert Triage Lab

This repository contains the configuration files and scripts used to build a hands-on Splunk SIEM lab environment focused on detecting distributed brute force attacks against Windows systems.

## 🎯 Lab Objectives
* **Ingested and analyzed Windows event logs in Splunk Enterprise:** Configured Splunk Universal Forwarder to collect Windows Security Logs (specifically Event ID 4625).
* **Configured custom alerts for distributed Brute Force attacks:** Created `savedsearches.conf` to trigger high-severity alerts when multiple failed login attempts are detected within a 5-minute window.
* **Created interactive dashboards for live SOC L1 monitoring:** Designed an XML dashboard to provide real-time visualization of failed authentications, top targeted accounts, and source IP distribution.

## 🗂️ Repository Structure

* `/scripts` - Contains `generate_brute_force_logs.ps1`, a PowerShell script used to simulate Windows failed login events (Event ID 4625) for testing.
* `/splunk_configs` - Contains Splunk configuration files (`savedsearches.conf` and `dashboard.xml`) used to implement the detection logic and SOC dashboard.

## 🔬 Execution Steps

1. **Log Simulation:** Ran the PowerShell script on the target Windows machine to generate synthetic brute force traffic.
2. **Data Ingestion:** Verified that Splunk Enterprise successfully parsed the Windows Event Logs through the Universal Forwarder.
3. **Alert Configuration:** Deployed the custom alert via `savedsearches.conf`.
4. **Monitoring:** Analyzed the generated dashboard to triage the alerts and monitor live attack telemetry.
