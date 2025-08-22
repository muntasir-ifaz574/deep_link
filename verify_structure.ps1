Write-Host "Verifying directory structure for garibook-test..."

$dirs = @(".well-known", "one_way", "round_way" ,"offer", "hourly", "airport_rental", "return_trip")
foreach ($dir in $dirs) {
    if (Test-Path $dir) {
        Write-Host "✓ Directory $dir exists"
    }
    else {
        Write-Host "✗ Directory $dir is missing"
        exit 1
    }
}

$files = @(
    ".well-known\assetlinks.json",
    "one_way\index.html",
    "hourly\index.html",
    "round_way\index.html",
    "airport_rental\index.html",
    "return_trip\index.html",
    "offer\index.html",
    "index.html"
)
foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "✓ File $file exists"
    }
    else {
        Write-Host "✗ File $file is missing"
        exit 1
    }
}

if ((Get-Content .well-known\assetlinks.json) -match '"package_name":\s*"com.garibook.user"') {
    Write-Host "✓ assetlinks.json contains correct package_name"
}
else {
    Write-Host "✗ assetlinks.json missing or incorrect package_name"
    exit 1
}

if ((Get-Content .well-known\assetlinks.json) -match "YOUR_SHA256_FINGERPRINT") {
    Write-Host "✗ Replace YOUR_SHA256_FINGERPRINT in assetlinks.json"
    exit 1
}

if ((Get-Content .well-known\apple-app-site-association) -match '"/one_way"' `
    -and (Get-Content .well-known\apple-app-site-association) -match '"/offer"' `
    -and (Get-Content .well-known\apple-app-site-association) -match '"/hourly"' `
    -and (Get-Content .well-known\apple-app-site-association) -match '"/round_way"' `
    -and (Get-Content .well-known\apple-app-site-association) -match '"/airport_rental"' `
    -and (Get-Content .well-known\apple-app-site-association) -match '"/return_trip"') {
    Write-Host "✓ apple-app-site-association contains correct paths"
} else {
    Write-Host "✗ apple-app-site-association missing required paths"
    exit 1
}

Write-Host "Verification complete!"
