# Unlock User

A lightweight, multi-domain Active Directory troubleshooting utility engineered to rapidly locate, evaluate, and clear locked user accounts across an entire domain forest matrix. 

The script dynamically processes input as either an email address or a standard user identifier, queries all active forest domains, and launches an immediate local text confirmation log.

## Features
* **Adaptive Identity Matching:** Analyzes runtime string configurations to query objects seamlessly using either corporate SMTP mail mappings or raw `SamAccountName` attributes.
* **Forest-Wide Traversal Infrastructure:** Programmatically loops through all trusted domain controllers identified across the discovered organizational forest (`Get-ADForest`).
* **Pre-flight State Verification:** Evaluates the active `LockedOut` boolean attribute state before running modifications, returning informative confirmation logging if the target account is already clear.
* **Automated Clear Sequences:** Directly binds to target domain hosts to invoke isolated `Unlock-ADAccount` operations safely.
* **Isolated Reporting Log:** Generates a secure temporary tracking receipt (`Unlock_Result.txt`) on the host file system and launches it headlessly via Notepad to provide real-time operational feedback.

## Prerequisites
* **Windows OS** with PowerShell 5.1+
* **RSAT Active Directory Tools** installed (`ActiveDirectory` module).
* **Cross-Domain Administrative Privileges** sufficient to manage and unlock targeted account objects across different forest trees.

## Usage
1. Open an elevated PowerShell terminal console and execute the script.
2. Provide the targeted account **Username** or corporate **Email Address** when prompted by the interactive console host.
3. The script will crawl your active forest domains, verify active lockout indicators, clear existing restrictions, and automatically display an execution status file via Windows Notepad.
