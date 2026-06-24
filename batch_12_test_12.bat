@echo off
setlocal
echo ====================================
echo Running Test 12: No Internet Sites Screen
echo ====================================

SET "PROJECT_DIR=C:\Automation\vpn_prod"
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"
SET "YAML_FILE=%PROJECT_DIR%\12_vpn_no_internet_sites_screen.yaml"
SET "LOG_BASE=C:\Users\LilachMor\.maestro\tests"

adb shell pm clear com.unplugged.vpn
adb forward tcp:7001 tcp:7001

REM Enable airplane mode before test
adb shell settings put global airplane_mode_on 1
adb shell am broadcast -a android.intent.action.AIRPLANE_MODE --ez state true
timeout /t 3 /nobreak >nul

call maestro test "%YAML_FILE%"
SET "TEST_EXIT=%ERRORLEVEL%"

REM Always disable airplane mode after test
adb shell settings put global airplane_mode_on 0
adb shell am broadcast -a android.intent.action.AIRPLANE_MODE --ez state false
timeout /t 3 /nobreak >nul

IF "%TEST_EXIT%"=="0" (
    echo PASSED  Test 12 - No Internet Sites Screen >> "%REPORT_FILE%"
    GOTO :show_report
)

echo FAILED  Test 12 - No Internet Sites Screen >> "%REPORT_FILE%"

FOR /F "delims=" %%D IN ('dir /b /ad /o-d "%LOG_BASE%"') DO (
    SET "LATEST_LOG_DIR=%%D"
    GOTO :found_log
)
:found_log
powershell -ExecutionPolicy Bypass -File "%PROJECT_DIR%\extract_failure.ps1" ^
    -LogFile "%LOG_BASE%\%LATEST_LOG_DIR%\maestro.log" ^
    -YamlFile "%YAML_FILE%" ^
    -ReportFile "%REPORT_FILE%"
adb shell pm clear com.unplugged.vpn
call maestro test "%PROJECT_DIR%\cleanup_after_failure.yaml"

:show_report
echo.
echo ====================================
echo Test 12 completed. Current report:
echo ====================================
type "%REPORT_FILE%"
echo ====================================
echo.
ENDLOCAL ^& EXIT /B %TEST_EXIT%
