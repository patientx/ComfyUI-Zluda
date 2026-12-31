@echo off
title ComfyUI-Zluda Installer (older GPUs, torch 2.2.1)
cd /d "%~dp0"

set "BRANCH=pre24patched-kitchen-fix"
set "REPO=https://github.com/patientx/ComfyUI-Zluda.git"

:: Kept in one block: switching branches can remove this file while it is running.
(
    where git >nul 2>&1
    if errorlevel 1 (
        echo [ERROR] Git is not installed or not in PATH.
        pause
        exit /b 1
    )

    if not exist ".git" (
        git init -q
        git remote add origin %REPO%
    )

    echo Downloading branch %BRANCH% ...
    git fetch origin +refs/heads/%BRANCH%:refs/remotes/origin/%BRANCH%
    if errorlevel 1 (
        echo [ERROR] Download failed. Check your connection and run this file again.
        pause
        exit /b 1
    )

    git rev-parse -q --verify HEAD >nul 2>&1
    if errorlevel 1 (
        rem Folder came from a ZIP download: overwrite its files with the branch.
        git checkout -q -f -B %BRANCH% origin/%BRANCH%
    ) else (
        git checkout -q %BRANCH% && git merge -q --ff-only origin/%BRANCH%
    )
    if errorlevel 1 (
        echo [ERROR] Could not switch to %BRANCH%. Use a fresh download in an empty folder.
        pause
        exit /b 1
    )

    call install-for-older-amd.bat
    pause
    exit /b
)
