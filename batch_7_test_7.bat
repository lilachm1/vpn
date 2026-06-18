@echo off
setlocal
echo ====================================
echo Running Test 7: Select Connect ALL WireGuard Servers
echo ====================================

SET "PROJECT_DIR=C:\Automation\vpn_prod"
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"
SET "LOG_BASE=C:\Users\LilachMor\.maestro\tests"

adb shell pm clear com.unplugged.vpn

for %%P in (7a 7b 7c 7d 7e 7h) do (
    echo --- Running part %%P ---
    call maestro test "%PROJECT_DIR%\%%P_vpn_wireguard_servers_part*.yaml"
    SET "TEST_EXIT=!ERRORLEVEL!"
    IF "!TEST_EXIT!" NEQ "0" (
        echo FAILED  Test 7 - Select Connect ALL WireGuard Servers [part %%P] >> "%REPORT_FILE%"
        FOR /F "delims=" %%D IN ('dir /b /ad /o-d "%LOG_BASE%"') DO (
            SET "LATEST_LOG_DIR=%%D"
            GOTO :found_log_%%P
        )
        :found_log_%%P
        powershell -ExecutionPolicy Bypass -File "%PROJECT_DIR%\extract_failure.ps1" ^
            -LogFile "%LOG_BASE%\!LATEST_LOG_DIR!\maestro.log" ^
            -YamlFile "%PROJECT_DIR%\%%P_vpn_wireguard_servers_part*.yaml" ^
            -ReportFile "%REPORT_FILE%"
        adb shell pm clear com.unplugged.vpn
        call maestro test "%PROJECT_DIR%\cleanup_after_failure.yaml"
        GOTO :show_report
    )
)

echo PASSED  Test 7 - Select Connect ALL WireGuard Servers >> "%REPORT_FILE%"

:show_report
echo.
echo ====================================
echo Test 7 completed. Current report:
echo ====================================
type "%REPORT_FILE%"
echo ====================================
echo.
ENDLOCAL & EXIT /B %TEST_EXIT%
