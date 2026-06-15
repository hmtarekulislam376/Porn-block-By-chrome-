# Ensure the script is running as Administrator
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Please run this script as an Administrator!"
    Break
}

# Setting up paths
$basePath = "HKLM:\SOFTWARE\Policies\Google\Chrome"
$extPath = "$basePath\ExtensionInstallForcelist"

try {
    # 1. Create Chrome policy directory if it doesn't exist
    if (!(Test-Path $basePath)) {
        New-Item -Path $basePath -Force | Out-Null
        Write-Host "Base path created successfully." -ForegroundColor Cyan
    }

    # 2. Create Extension directory if it doesn't exist
    if (!(Test-Path $extPath)) {
        New-Item -Path $extPath -Force | Out-Null
        Write-Host "Extension path created successfully." -ForegroundColor Cyan
    }

    # 3. Apply policies (Force Install Extension, Disable Incognito, Disable Guest)
    New-ItemProperty -Path $extPath -Name "1" -Value "okccmkdinkhjllmjipmlllnbohaffpil;https://clients2.google.com/service/update2/crx" -PropertyType String -Force | Out-Null
    New-ItemProperty -Path $basePath -Name "IncognitoModeAvailability" -Value 1 -PropertyType DWord -Force | Out-Null
    New-ItemProperty -Path $basePath -Name "BrowserGuestModeEnabled" -Value 0 -PropertyType DWord -Force | Out-Null

    Write-Host "All policies applied successfully! Please restart Chrome." -ForegroundColor Green
}
catch {
    Write-Error "An error occurred: $_"
}
