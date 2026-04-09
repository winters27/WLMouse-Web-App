# WLMouse.ps1 — Next-Gen Isolated Web App Launcher
$ErrorActionPreference = 'Stop'

# ===== CONFIG =====
$Url           = 'https://gm.wlmouse.gg/#/project/items'
$DesiredWidth  = 1270
$DesiredHeight = 880
# Isolated profile directory ensures Edge respects launch arguments and prevents background-process hooking failures.
$ProfileDir    = "$env:LOCALAPPDATA\WLMouseWebApp_Profile"
# ==================

# Edge path resolution
$edge64  = 'C:\Program Files\Microsoft\Edge\Application\msedge.exe'
$edge32  = 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe'
$EdgeExe = if (Test-Path $edge64) { $edge64 } elseif (Test-Path $edge32) { $edge32 } else { 'msedge.exe' }

# Calculate exact Center Coordinates natively
Add-Type -AssemblyName System.Windows.Forms
$wa = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
$x  = [math]::Round(($wa.Width - $DesiredWidth) / 2) + $wa.Left
$y  = [math]::Round(($wa.Height - $DesiredHeight) / 2) + $wa.Top

# Build isolated launch arguments with aggressive optimization flags to minimize processes
$ArgsLine = @(
    "--app=`"$Url`"",
    "--window-size=$DesiredWidth,$DesiredHeight",
    "--window-position=$x,$y",
    "--user-data-dir=`"$ProfileDir`"",
    "--disable-extensions",
    "--disable-plugins",
    "--disable-background-networking",
    "--disable-sync",
    "--disable-translate",
    "--disable-default-apps",
    "--disable-component-extensions-with-background-pages",
    "--no-default-browser-check",
    "--no-first-run",
    "--disable-client-side-phishing-detection",
    "--disable-features=IsolateOrigins,site-per-process" # Disables strict sandboxing which spawns extra renderers
) -join ' '

# Launch (Instant, robust, requires no API hooking or WMI queries)
Start-Process -FilePath $EdgeExe -ArgumentList $ArgsLine
