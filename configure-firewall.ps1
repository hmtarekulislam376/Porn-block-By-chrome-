# Check for Administrator privileges
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "এই স্ক্রিপ্টটি অবশ্যই 'Run as Administrator' দিয়ে চালাতে হবে।"
    Break
}

Write-Host "Configuring firewall rules..." -ForegroundColor Cyan

# Remove old rules to avoid conflicts
Get-NetFirewallRule -DisplayName "Allow Chrome Outbound" -ErrorAction SilentlyContinue | Remove-NetFirewallRule
Get-NetFirewallRule -DisplayName "Allow DNS" -ErrorAction SilentlyContinue | Remove-NetFirewallRule

# Find Chrome Installation Path
$chromePaths = @(
    "${env:ProgramFiles}\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe"
)
$chromePath = $chromePaths | Where-Object { Test-Path $_ } | Select-Object -First 1

if (!$chromePath) {
    Write-Error "Google Chrome খুঁজে পাওয়া যায়নি! পাথ চেক করুন।"
    Break
}

# Block all default outbound traffic
Set-NetFirewallProfile -Profile Domain,Public,Private -DefaultOutboundAction Block
Write-Host "Default Outbound Policy: BLOCK করা হয়েছে।" -ForegroundColor Red

# Allow Google Chrome through firewall
New-NetFirewallRule -DisplayName "Allow Chrome Outbound" `
                    -Direction Outbound `
                    -Program $chromePath `
                    -Action Allow `
                    -Profile Domain,Public,Private | Out-Null
Write-Host "Chrome-এর জন্য ইন্টারনেট অ্যাক্সেস এলাউ করা হয়েছে।" -ForegroundColor Green

# Allow DNS (Essential for browsing)
New-NetFirewallRule -DisplayName "Allow DNS" `
                    -Direction Outbound `
                    -Action Allow `
                    -Protocol UDP `
                    -RemotePort 53 | Out-Null
Write-Host "DNS অ্যাক্সেস এলাউ করা হয়েছে।" -ForegroundColor Green

Write-Host "`nসম্পূর্ণ হয়েছে! এখন শুধুমাত্র Chrome ইন্টারনেট ব্যবহার করতে পারবে।" -ForegroundColor Green
