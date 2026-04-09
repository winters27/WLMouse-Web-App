# WL Mouse Hub - Web App Wrapper

> [!WARNING]
> **DEPRECATED**: This repository has been archived and generalized! 
> If you are looking to wrap a Web App in a native desktop executable, please use the master template repository: [Anti-Web-App](https://github.com/winters27/Anti-Web-App). It contains the full source code and a tutorial to compile a wrapper for *any* URL.
A lightweight, optimized PowerShell launcher that wraps the [WL Mouse Hub Web App](https://gm.wlmouse.gg/) into a standalone desktop application window using Microsoft Edge's App Mode (`--app`), removing the browser interface without needing the overhead of Electron or Tauri.

## Motivation
The main use case for this project is simply because I dislike having to open an entire Edge or Chrome browser just to use gaming web apps. It is far more convenient to have a native executable shortcut. This is especially useful for users who use browsers like Zen (a Firefox fork) as their daily driver over Chromium-based browsers, but still want to leverage the `msedge` engine natively bundled within Windows as a clean, hidden backend wrapper.

## Features & Optimizations over Akitsu-Web-App

- **Zero-Dependency Native Feel**: Creates a standalone desktop window entirely separate from your Edge browsing sessions via Windows native P/Invoke.
- **Drastically Optimized Polling**: Bypasses the slow `Get-CimInstance` enumerations that scan all strings of all Edge instances. This wrapper injects pure WQL filtering (`LIKE '%--app=%'`) directly at the WMI provider level, fetching the exact process instantly.
- **Robust Window Binding Retries**: Includes short-circuit logic that polls specifically for `TopLevelWindows` generation. When an Edge Renderer spawns, it takes a few hundred milliseconds before `user32` handles are painted. The wrapper now catches this accurately, ensuring the window positions perfectly on 100% of launches. 

## Usage

Simply double click `WLMouse.exe` for a perfectly silent, native launch! 

Alternatively, if you prefer Scripts, you can right-click `WLMouse.ps1` and choose **Run with PowerShell**.

### Compiling from Source
If you wish to re-compile the `.exe` yourself (for instance, if you change dimensions or arguments in the `.cs` file), run this command in your PowerShell terminal:
```powershell
& "C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /target:winexe /out:WLMouse.exe /win32icon:WLMouse.ico WLMouse.cs
```
This natively compiles the C# wrapper with the exact bundled icon and zero external dependencies!

## How it works

1. `msedge.exe` is invoked asynchronously bypassing the standard UI renderer. 
2. A WMI WQL filter locates the spawned WebApp window in milliseconds.
3. Win32 APIs (`user32.dll`) hook into the window, pulling it from the ether.
4. Calculations are made via `System.Windows.Forms` to mathematically center the 1200x800 resolution directly into the exact center of the user's Primary Monitor Working Area.
