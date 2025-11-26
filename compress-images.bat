@echo off
REM Image Compression Script for Windows
REM Requires ImageMagick to be installed
REM Download from: https://imagemagick.org/script/download.php

echo.
echo ========================================
echo    Image Compression Tool
echo ========================================
echo.
echo This script will compress images in the images folder
echo Current directory: %cd%
echo.

REM Check if ImageMagick is installed
where magick >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: ImageMagick is not installed or not in PATH
    echo Please install from: https://imagemagick.org/script/download.php
    echo Make sure to check "Install legacy utilities" during installation
    pause
    exit /b 1
)

echo ✓ ImageMagick found!
echo.
echo Starting image compression...
echo.

REM Create backup folder
if not exist "images_backup" (
    mkdir images_backup
    echo Created backup folder
)

REM Copy originals to backup
copy "images\*.*" "images_backup\" >nul 2>nul
echo ✓ Backed up original images to images_backup\
echo.

REM Compress JPGs
echo Processing JPEG files...
for /r "images" %%F in (*.jpg *.jpeg) do (
    echo   Compressing %%~nxF...
    magick "%%F" -quality 75 -strip -interlace Plane -sampling-factor 4:2:0 "%%F"
)

REM Compress PNGs
echo.
echo Processing PNG files...
for /r "images" %%F in (*.png) do (
    echo   Compressing %%~nxF...
    magick "%%F" -strip -colors 256 -depth 8 "%%F"
)

echo.
echo ========================================
echo ✓ Compression complete!
echo ========================================
echo.
echo Backup saved in: images_backup\
echo.
echo Next steps:
echo   1. Check images look good in browser
echo   2. Compare sizes: dir images
echo   3. Test at https://pagespeedinsights.web.dev/
echo.
pause
