# Network Speed Monitor

A lightweight PowerShell script that monitors real-time download speeds for Ethernet and Wi-Fi adapters.

## Features

- Real-time download speed monitoring (MB/s)
- Individual Ethernet and Wi-Fi speeds
- Combined download speed
- Configurable refresh interval
- No external dependencies

## Usage

```powershell
.\network-monitor.ps1
```

Change the refresh interval (in seconds):

```powershell
.\network-monitor.ps1 -Interval 2
```

Press `Ctrl+C` to stop monitoring.

## Requirements

- Windows 10 / 11
- PowerShell 5.1 or later
