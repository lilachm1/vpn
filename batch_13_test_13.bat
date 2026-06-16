@echo off
setlocal
echo ====================================
echo Running Test 13: Site Selector Disabled While Connected
echo ====================================

SET "PROJECT_DIR=C:\Automation\vpn_prod"
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"
SET "YAML_FILE=%PROJECT_DIR%\13_vpn_site_selector_disabled_connected.yaml"
SET "LOG_BASE=C:\Users\LilachMor\.maestro\tests"

adb shell pm clear com.unplugged.vpn
call maestro test "%YAML_FILE%"
SET "TEST_EXIT=%ERRORLEVEL%"

IF "%TEST_EXIT%"=="0" (
    echo PASSED  Test 13 - Site Selector Disabled While Connected >> "%REPORT_FILE%"
    GOTO :show_report
)

echo FAILED  Test 13 - Site Selector Disabled While Connected >> "%REPORT_FILE%"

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
echo Test 13 completed. Current report:
echo ====================================
type "%REPORT_FILE%"
echo ====================================
echo.
ENDLOCAL ^& EXIT /B %TEST_EXIT%
