@echo off
setlocal enabledelayedexpansion

if "%~1"=="" (
    echo Usage: ytv.bat [URL]
    echo Downloads the video from the URL at highest quality
    echo.
    echo Example: ytv.bat https://www.youtube.com/watch?v=VIDEO_ID
    exit /b 1
)

set "URL=%*"
set "DOWNLOAD_DIR=C:\Users\%USERNAME%\Downloads"

echo Downloading: %URL%
echo Saving to: %DOWNLOAD_DIR%
echo.

yt-dlp.exe -f "bestvideo+bestaudio/best" -o "%DOWNLOAD_DIR%\%%(title)s.%%(ext)s" "%URL%"
exit /b %ERRORLEVEL%

