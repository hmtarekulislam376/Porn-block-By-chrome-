# Porn Block & Secure Browsing Setup via Chrome Policy

This repository provides a 2-step solution using PowerShell scripts to force install content-blocking extensions in Google Chrome, disable Incognito/Guest mode, and lock down Windows Firewall so that **only** Chrome can access the internet.

## Features
- **Force Extension Installation:** Automatically installs your preferred blocking extension.
- **Disable Incognito & Guest Mode:** Prevents users from bypassing the extension.
- **System-wide Firewall Lockdown:** Blocks all outbound internet traffic except for Google Chrome and DNS resolution.

---

## How to Use

> ⚠️ **Warning:** These scripts modify Windows Registry and Firewall settings. You must run them as an **Administrator**.

### Step 1: Apply Chrome Registry Policies
This script forces Chrome to load the blocking extension and disables Incognito/Guest modes.

1. Open **PowerShell** as Administrator.
2. Run the `setup-chrome-policy.ps1` script.

### Step 2: Configure Windows Firewall
This script blocks all apps from accessing the internet except Google Chrome.

1. Keep the Administrator **PowerShell** window open.
2. Run the `configure-firewall.ps1` script.
3. Restart Google Chrome for the changes to take effect.

---

## Disclaimer
This project is shared for educational and personal productivity purposes. Make sure you back up your firewall settings before running system-wide modifications.
