@echo off
setlocal
echo ====================================
echo Running Test 33: Check For Updates No Network
echo ====================================

SET "PROJECT_DIR=C:\Automation\vpn_prod"
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"
SET "YAML_FILE=%PROJECT_DIR%\33_vpn_check_for_updates_no_network.yaml"
SET "LOG_BASE=C:\Users\LilachMor\.maestro\tests"

adb shell cmd connectivity airplane-mode enable

call maestro test "%YAML_FILE%"
SET "TEST_EXIT=%ERRORLEVEL%"
adb shell cmd connectivity airplane-mode disable

IF "%TEST_EXIT%"=="0" (
    echo PASSED  Test 33 - Check For Updates No Network >> "%REPORT_FILE%"
    GOTO :show_report
)

echo FAILED  Test 33 - Check For Updates No Network >> "%REPORT_FILE%"

FOR /F "delims=" %%D IN ('dir /b /ad /o-d "%LOG_BASE%"') DO (
    SET "LATEST_LOG_DIR=%%D"
    GOTO :found_log
)
:found_log
powershell -ExecutionPolicy Bypass -File "%PROJECT_DIR%\extract_failure.ps1" ^
    -LogFile "%LOG_BASE%\%LATEST_LOG_DIR%\maestro.log" ^
    -YamlFile "%YAML_FILE%" ^
    -ReportFile "%REPORT_FILE%"
call maestro test "%PROJECT_DIR%\cleanup_after_failure.yaml"

:show_report
echo.
echo ====================================
echo Test 33 completed. Current report:
echo ====================================
type "%REPORT_FILE%"
echo ====================================
echo.
ENDLOCAL & EXIT /B %TEST_EXIT%
