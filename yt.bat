@echo off
setlocal enabledelayedexpansion

if "%~1"=="" (
    echo Usage: yt.bat [URL]
    echo Downloads the video/audio from the URL as highest quality MP3
    echo.
    echo Example: yt.bat https://www.youtube.com/watch?v=VIDEO_ID
    exit /b 1
)

set "URL=%*"
set "DOWNLOAD_DIR=C:\Users\%USERNAME%\Downloads"

echo Downloading: %URL%
echo Saving to: %DOWNLOAD_DIR%
echo.

yt-dlp.exe -x --audio-format mp3 --audio-quality 0 -o "%DOWNLOAD_DIR%\%%(title)s.%%(ext)s" "%URL%"
exit /b %ERRORLEVEL%

