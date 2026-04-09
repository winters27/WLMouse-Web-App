# WL Mouse Hub - Web App Wrapper

A lightweight, optimized PowerShell launcher that wraps the [WL Mouse Hub Web App](https://gm.wlmouse.gg/) into a standalone desktop application window using Microsoft Edge's App Mode (`--app`), removing the browser interface without needing the overhead of Electron or Tauri.

## Features & Optimizations over Akitsu-Web-App

- **Zero-Dependency Native Feel**: Creates a standalone desktop window entirely separate from your Edge browsing sessions via Windows native P/Invoke.
- **Drastically Optimized Polling**: Bypasses the slow `Get-CimInstance` enumerations that scan all strings of all Edge instances. This wrapper injects pure WQL filtering (`LIKE '%--app=%'`) directly at the WMI provider level, fetching the exact process instantly.
- **Robust Window Binding Retries**: Includes short-circuit logic that polls specifically for `TopLevelWindows` generation. When an Edge Renderer spawns, it takes a few hundred milliseconds before `user32` handles are painted. The wrapper now catches this accurately, ensuring the window positions perfectly on 100% of launches. 

## Usage

Simply run:

```powershell
.\WLMouse.ps1
```

Right-click `WLMouse.ps1`, choose **Run with PowerShell**, or create a shortcut to it for seamless Desktop integration. You can use the provided `WLMouse.ico` for the shortcut icon!

## How it works

1. `msedge.exe` is invoked asynchronously bypassing the standard UI renderer. 
2. A WMI WQL filter locates the spawned WebApp window in milliseconds.
3. Win32 APIs (`user32.dll`) hook into the window, pulling it from the ether.
4. Calculations are made via `System.Windows.Forms` to mathematically center the 1200x800 resolution directly into the exact center of the user's Primary Monitor Working Area.
