# PowerShell script to help set up Android SDK cmdline-tools
# Run this script as Administrator for system-wide changes, or run normally for user-level changes

Write-Host "=== Flutter Android SDK Setup ===" -ForegroundColor Cyan
Write-Host ""

$sdkPath = "$env:LOCALAPPDATA\Android\Sdk"
$androidHome = $env:ANDROID_HOME

# Check if SDK exists
if (Test-Path $sdkPath) {
    Write-Host "[√] Android SDK found at: $sdkPath" -ForegroundColor Green
} else {
    Write-Host "[X] Android SDK not found at: $sdkPath" -ForegroundColor Red
    Write-Host "Please install Android Studio first." -ForegroundColor Yellow
    exit 1
}

# Check ANDROID_HOME environment variable
if ($androidHome) {
    Write-Host "[√] ANDROID_HOME is set to: $androidHome" -ForegroundColor Green
} else {
    Write-Host "[!] ANDROID_HOME is not set" -ForegroundColor Yellow
    Write-Host "Setting ANDROID_HOME for current session..." -ForegroundColor Yellow
    $env:ANDROID_HOME = $sdkPath
    
    # Ask if user wants to set it permanently
    $response = Read-Host "Do you want to set ANDROID_HOME permanently? (Y/N)"
    if ($response -eq 'Y' -or $response -eq 'y') {
        [System.Environment]::SetEnvironmentVariable("ANDROID_HOME", $sdkPath, "User")
        Write-Host "[√] ANDROID_HOME set permanently" -ForegroundColor Green
    }
}

# Check for cmdline-tools
$cmdlineToolsPath = "$sdkPath\cmdline-tools\latest"
if (Test-Path "$cmdlineToolsPath\bin\sdkmanager.bat") {
    Write-Host "[√] cmdline-tools found at: $cmdlineToolsPath" -ForegroundColor Green
} else {
    Write-Host "[X] cmdline-tools NOT found" -ForegroundColor Red
    Write-Host ""
    Write-Host "To install cmdline-tools:" -ForegroundColor Yellow
    Write-Host "1. Open Android Studio" -ForegroundColor White
    Write-Host "2. Go to File → Settings → Appearance & Behavior → System Settings → Android SDK" -ForegroundColor White
    Write-Host "3. Click 'SDK Tools' tab" -ForegroundColor White
    Write-Host "4. Check 'Android SDK Command-line Tools (latest)'" -ForegroundColor White
    Write-Host "5. Click Apply" -ForegroundColor White
    Write-Host ""
    Write-Host "OR download manually from:" -ForegroundColor Yellow
    Write-Host "https://developer.android.com/studio#command-line-tools-only" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "After downloading, extract to: $cmdlineToolsPath" -ForegroundColor Yellow
}

# Check PATH
$pathEnv = [System.Environment]::GetEnvironmentVariable("Path", "User")
$cmdlineToolsBin = "$sdkPath\cmdline-tools\latest\bin"
$platformToolsBin = "$sdkPath\platform-tools"

if ($pathEnv -like "*$cmdlineToolsBin*") {
    Write-Host "[√] cmdline-tools/bin is in PATH" -ForegroundColor Green
} else {
    Write-Host "[!] cmdline-tools/bin is NOT in PATH" -ForegroundColor Yellow
    if (Test-Path $cmdlineToolsBin) {
        $response = Read-Host "Add cmdline-tools/bin to PATH? (Y/N)"
        if ($response -eq 'Y' -or $response -eq 'y') {
            $newPath = "$pathEnv;$cmdlineToolsBin"
            [System.Environment]::SetEnvironmentVariable("Path", $newPath, "User")
            Write-Host "[√] Added to PATH (restart terminal for changes to take effect)" -ForegroundColor Green
        }
    }
}

if ($pathEnv -like "*$platformToolsBin*") {
    Write-Host "[√] platform-tools is in PATH" -ForegroundColor Green
} else {
    Write-Host "[!] platform-tools is NOT in PATH" -ForegroundColor Yellow
    if (Test-Path $platformToolsBin) {
        $response = Read-Host "Add platform-tools to PATH? (Y/N)"
        if ($response -eq 'Y' -or $response -eq 'y') {
            $newPath = "$pathEnv;$platformToolsBin"
            [System.Environment]::SetEnvironmentVariable("Path", $newPath, "User")
            Write-Host "[√] Added to PATH (restart terminal for changes to take effect)" -ForegroundColor Green
        }
    }
}

Write-Host ""
Write-Host "=== Next Steps ===" -ForegroundColor Cyan
Write-Host "1. Install cmdline-tools (see instructions above)" -ForegroundColor White
Write-Host "2. Open a NEW terminal window" -ForegroundColor White
Write-Host "3. Run: flutter doctor --android-licenses" -ForegroundColor White
Write-Host "4. Run: flutter doctor" -ForegroundColor White

