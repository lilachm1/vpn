@echo off
setlocal
echo ====================================
echo Running Test 1: App Launch Onboarding First Start
echo ====================================

SET "PROJECT_DIR=C:\Automation\vpn_prod"
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"
SET "YAML_FILE=%PROJECT_DIR%\1_vpn_app_launch_onboarding.yaml"
SET "LOG_BASE=C:\Users\LilachMor\.maestro\tests"

adb shell pm clear com.unplugged.vpn
adb shell appops set com.unplugged.vpn ESTABLISH_VPN_SERVICE allow
call maestro test "%YAML_FILE%"
SET "TEST_EXIT=%ERRORLEVEL%"

IF "%TEST_EXIT%"=="0" (
    echo PASSED  Test 1 - App Launch Onboarding First Start >> "%REPORT_FILE%"
    GOTO :show_report
)

echo FAILED  Test 1 - App Launch Onboarding First Start >> "%REPORT_FILE%"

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
echo Test 1 completed. Current report:
echo ====================================
type "%REPORT_FILE%"
echo ====================================
echo.
ENDLOCAL ^& EXIT /B %TEST_EXIT%
