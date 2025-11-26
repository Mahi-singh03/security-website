# Image Compression Script for Windows PowerShell
# Requires ImageMagick to be installed
# Download from: https://imagemagick.org/script/download.php

param(
    [switch]$NoBackup = $false,
    [int]$Quality = 75
)

Write-Host @"
========================================
    Image Compression Tool
========================================
" -ForegroundColor Cyan

$scriptDir = Split-Path -Parent $MyInvocation.MyCommandPath
$imageDir = Join-Path $scriptDir "images"

Write-Host "Image Directory: $imageDir`n" -ForegroundColor Yellow

# Check if ImageMagick is installed
try {
    $magick = Get-Command magick -ErrorAction Stop
    Write-Host "✓ ImageMagick found at: $($magick.Source)`n" -ForegroundColor Green
} catch {
    Write-Host "✗ ERROR: ImageMagick not found!" -ForegroundColor Red
    Write-Host "`nPlease install ImageMagick from: https://imagemagick.org/script/download.php"
    Write-Host "Make sure to check 'Install legacy utilities' during installation`n"
    Read-Host "Press Enter to exit"
    exit 1
}

# Create backup
if (-not $NoBackup) {
    $backupDir = Join-Path $scriptDir "images_backup"
    if (-not (Test-Path $backupDir)) {
        New-Item -ItemType Directory -Path $backupDir | Out-Null
    }
    
    Write-Host "Backing up original images..." -ForegroundColor Yellow
    Copy-Item "$imageDir\*.*" $backupDir -Force
    Write-Host "✓ Backed up to: $backupDir`n" -ForegroundColor Green
}

# Get image files
$jpgFiles = Get-ChildItem $imageDir -Include "*.jpg", "*.jpeg" -ErrorAction SilentlyContinue
$pngFiles = Get-ChildItem $imageDir -Include "*.png" -ErrorAction SilentlyContinue

$totalBefore = 0
$totalAfter = 0

# Compress JPEGs
if ($jpgFiles) {
    Write-Host "Processing JPEG files..." -ForegroundColor Cyan
    foreach ($file in $jpgFiles) {
        $sizeBefore = $file.Length
        $totalBefore += $sizeBefore
        
        Write-Host "  Compressing $($file.Name)..." -ForegroundColor Gray
        & magick $file.FullName -quality $Quality -strip -interlace Plane -sampling-factor "4:2:0" $file.FullName 2>$null
        
        $sizeAfter = (Get-Item $file.FullName).Length
        $totalAfter += $sizeAfter
        $reduction = [math]::Round(((1 - ($sizeAfter / $sizeBefore)) * 100), 1)
        
        Write-Host "    Before: $(([math]::Round($sizeBefore/1KB, 1))) KB | After: $(([math]::Round($sizeAfter/1KB, 1))) KB | Saved: $reduction%`n" -ForegroundColor Green
    }
}

# Compress PNGs
if ($pngFiles) {
    Write-Host "Processing PNG files..." -ForegroundColor Cyan
    foreach ($file in $pngFiles) {
        $sizeBefore = $file.Length
        $totalBefore += $sizeBefore
        
        Write-Host "  Compressing $($file.Name)..." -ForegroundColor Gray
        & magick $file.FullName -strip -colors 256 -depth 8 $file.FullName 2>$null
        
        $sizeAfter = (Get-Item $file.FullName).Length
        $totalAfter += $sizeAfter
        $reduction = [math]::Round(((1 - ($sizeAfter / $sizeBefore)) * 100), 1)
        
        Write-Host "    Before: $(([math]::Round($sizeBefore/1KB, 1))) KB | After: $(([math]::Round($sizeAfter/1KB, 1))) KB | Saved: $reduction%`n" -ForegroundColor Green
    }
}

# Summary
$totalReduction = [math]::Round(((1 - ($totalAfter / $totalBefore)) * 100), 1)

Write-Host @"
========================================
✓ Compression Complete!
========================================

Total Before: $([math]::Round($totalBefore/1MB, 2)) MB
Total After:  $([math]::Round($totalAfter/1MB, 2)) MB
Total Saved:  $totalReduction%

Next steps:
  1. Check images look good in browser
  2. Test at: https://pagespeedinsights.web.dev/
  3. Deploy to production

" -ForegroundColor Green

Read-Host "Press Enter to exit"
