@echo off
REM ========================================
REM Database Export Script for Shop-Ease
REM ========================================

echo.
echo ========================================
echo  Shop-Ease Database Export Tool
echo ========================================
echo.

REM Set variables
SET DB_NAME=ecommerce
SET DB_USER=root
SET DB_PASSWORD=dm17102002
SET BACKUP_DIR=%CD%
SET TIMESTAMP=%date:~-4%%date:~3,2%%date:~0,2%_%time:~0,2%%time:~3,2%%time:~6,2%
SET TIMESTAMP=%TIMESTAMP: =0%
SET BACKUP_FILE=%BACKUP_DIR%\ecommerce_backup_%TIMESTAMP%.sql

echo Exporting database: %DB_NAME%
echo To file: %BACKUP_FILE%
echo.

REM Check if mysqldump exists
where mysqldump >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: mysqldump not found!
    echo Please install MySQL or add MySQL bin directory to PATH
    echo Example: C:\Program Files\MySQL\MySQL Server 8.0\bin
    pause
    exit /b 1
)

REM Export database
echo Starting export...
mysqldump -u %DB_USER% -p%DB_PASSWORD% %DB_NAME% > "%BACKUP_FILE%"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo  Export Successful!
    echo ========================================
    echo.
    echo File saved to: %BACKUP_FILE%

    REM Get file size
    for %%A in ("%BACKUP_FILE%") do set FILE_SIZE=%%~zA
    echo File size: %FILE_SIZE% bytes

    echo.
    echo Next steps:
    echo 1. Upload this file to PlanetScale
    echo 2. Or use: mysql -h HOST -u USER -pPASSWORD DB ^< "%BACKUP_FILE%"
    echo.
) else (
    echo.
    echo ========================================
    echo  Export Failed!
    echo ========================================
    echo.
    echo Please check:
    echo - MySQL is running
    echo - Database name is correct: %DB_NAME%
    echo - Username/password are correct
    echo.
)

pause
