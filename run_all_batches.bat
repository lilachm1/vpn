@echo off

set START=%1

REM Default start test to 1 if not specified
if "%START%"=="" set START=1

set PROJECT_DIR=C:\Automation\vpn_prod
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"

if exist "%REPORT_FILE%" del "%REPORT_FILE%"

echo ==========================================
echo Running VPN Prod Tests
echo Starting from test: %START%
echo ==========================================
echo.

:batch1
if %START% gtr 1 goto :batch2
echo [1/25] Test 1: App Launch Onboarding First Start...
call "%PROJECT_DIR%\batch_1_test_1.bat"

:batch2
if %START% gtr 2 goto :batch3
echo [2/25] Test 2: AM Disconnected Shows Basic...
call "%PROJECT_DIR%\batch_2_test_2.bat"

:batch3
if %START% gtr 3 goto :batch4
echo [3/25] Test 3: AM Basic User Shows Basic...
call "%PROJECT_DIR%\batch_3_test_3.bat"

:batch4
if %START% gtr 4 goto :batch5
echo [4/25] Test 4: AM Premium User Shows Premium...
call "%PROJECT_DIR%\batch_4_test_4.bat"

:batch5
if %START% gtr 5 goto :batch6
echo [5/25] Test 5: Reconnect After Disconnect...
call "%PROJECT_DIR%\batch_5_test_5.bat"

:batch6
if %START% gtr 6 goto :batch7
echo [6/25] Test 6: Open Site Selection Screen...
call "%PROJECT_DIR%\batch_6_test_6.bat"

:batch7
if %START% gtr 7 goto :batch8
echo [7/25] Test 7: Select Connect ALL WireGuard Servers...
call "%PROJECT_DIR%\batch_7_test_7.bat"

:batch8
if %START% gtr 8 goto :batch9
echo [8/25] Test 8: Select Connect ALL OpenVPN Servers...
call "%PROJECT_DIR%\batch_8_test_8.bat"

:batch9
if %START% gtr 9 goto :batch10
echo [9/25] Test 9: Select Connect ALL Liberty Mode Servers...
call "%PROJECT_DIR%\batch_9_test_9.bat"

:batch10
if %START% gtr 10 goto :batch11
echo [10/25] Test 10: Auto Select Site...
call "%PROJECT_DIR%\batch_10_test_10.bat"

:batch11
if %START% gtr 11 goto :batch12
echo [11/25] Test 11: Cancel Site Selection...
call "%PROJECT_DIR%\batch_11_test_11.bat"

:batch12
if %START% gtr 12 goto :batch13
echo [12/25] Test 12: Protocol Switch Clears Site...
call "%PROJECT_DIR%\batch_12_test_12.bat"

:batch13
if %START% gtr 13 goto :batch14
echo [13/25] Test 13: Site Selector Disabled While Connected...
call "%PROJECT_DIR%\batch_13_test_13.bat"

:batch14
if %START% gtr 14 goto :batch15
echo [14/25] Test 14: Change Site Then Reconnect...
call "%PROJECT_DIR%\batch_14_test_14.bat"

:batch15
if %START% gtr 15 goto :batch16
echo [15/25] Test 15: Open Settings...
call "%PROJECT_DIR%\batch_15_test_15.bat"

:batch16
if %START% gtr 16 goto :batch17
echo [16/25] Test 16: App Version Displayed In Settings...
call "%PROJECT_DIR%\batch_16_test_16.bat"

:batch17
if %START% gtr 17 goto :batch18
echo [17/25] Test 17: Check For Updates Up To Date...
call "%PROJECT_DIR%\batch_17_test_17.bat"

:batch18
if %START% gtr 18 goto :batch19
echo [18/25] Test 18: Logout Cancel...
call "%PROJECT_DIR%\batch_18_test_18.bat"

:batch19
if %START% gtr 19 goto :batch20
echo [19/25] Test 19: Logout Confirm...
call "%PROJECT_DIR%\batch_19_test_19.bat"

:batch20
if %START% gtr 20 goto :batch21
echo [20/25] Test 20: Settings Support Flow...
call "%PROJECT_DIR%\batch_20_test_20.bat"

:batch21
if %START% gtr 21 goto :batch22
echo [21/25] Test 21: Open Source Legals...
call "%PROJECT_DIR%\batch_21_test_21.bat"

:batch22
if %START% gtr 22 goto :batch23
echo [22/25] Test 22: No Internet Main Screen...
call "%PROJECT_DIR%\batch_22_test_22.bat"

:batch23
if %START% gtr 23 goto :batch24
echo [23/25] Test 23: No Internet Sites Screen...
call "%PROJECT_DIR%\batch_23_test_23.bat"

:batch24
if %START% gtr 24 goto :batch25
echo [24/25] Test 24: VPN Permission Denied...
call "%PROJECT_DIR%\batch_24_test_24.bat"

:batch25
if %START% gtr 25 goto :done
echo [25/25] Test 25: Check For Updates No Network...
call "%PROJECT_DIR%\batch_25_test_25.bat"

:done
echo.
echo ==========================================
echo ALL BATCHES COMPLETED. Final report:
echo ==========================================
type "%REPORT_FILE%"
echo ==========================================
pause
