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
if %START% gtr 1 goto :batch3
echo.
echo [1/32] Test 01: App Launch Onboarding First Start...
call "%PROJECT_DIR%\batch_01_test_01.bat"

:batch3
if %START% gtr 3 goto :batch4
echo.
echo [3/33] Test 03: AM Disconnected Shows Basic...
call "%PROJECT_DIR%\batch_03_test_03.bat"

:batch4
if %START% gtr 4 goto :batch5
echo.
echo [4/33] Test 04: AM Basic User Shows Basic...
call "%PROJECT_DIR%\batch_04_test_04.bat"

:batch5
if %START% gtr 5 goto :batch6
echo.
echo [5/33] Test 05: AM Premium User Shows Premium...
call "%PROJECT_DIR%\batch_05_test_05.bat"

:batch6
if %START% gtr 6 goto :batch7
echo.
echo [6/33] Test 06: Connect VPN Grant Permission...
call "%PROJECT_DIR%\batch_06_test_06.bat"

:batch7
if %START% gtr 7 goto :batch8
echo.
echo [7/33] Test 07: Verify Connected State UI...
call "%PROJECT_DIR%\batch_07_test_07.bat"

:batch8
if %START% gtr 8 goto :batch9
echo.
echo [8/33] Test 08: Disconnect VPN...
call "%PROJECT_DIR%\batch_08_test_08.bat"

:batch9
if %START% gtr 9 goto :batch10
echo.
echo [9/33] Test 09: Reconnect After Disconnect...
call "%PROJECT_DIR%\batch_09_test_09.bat"

:batch10
if %START% gtr 10 goto :batch11
echo.
echo [10/33] Test 10: Network Stats Update...
call "%PROJECT_DIR%\batch_10_test_10.bat"

:batch11
if %START% gtr 11 goto :batch12
echo.
echo [11/33] Test 11: Connection Timer Increments...
call "%PROJECT_DIR%\batch_11_test_11.bat"

:batch12
if %START% gtr 12 goto :batch13
echo.
echo [12/33] Test 12: IP Location Shown...
call "%PROJECT_DIR%\batch_12_test_12.bat"

:batch13
if %START% gtr 13 goto :batch14
echo.
echo [13/33] Test 13: Stats Zero When Disconnected...
call "%PROJECT_DIR%\batch_13_test_13.bat"

:batch14
if %START% gtr 14 goto :batch15
echo.
echo [14/33] Test 14: Open Site Selection Screen...
call "%PROJECT_DIR%\batch_14_test_14.bat"

:batch15
if %START% gtr 15 goto :batch16
echo.
echo [15/33] Test 15: Select Connect ALL WireGuard Servers...
call "%PROJECT_DIR%\batch_15_test_15.bat"

:batch16
if %START% gtr 16 goto :batch17
echo.
echo [16/33] Test 16: Select Connect ALL OpenVPN Servers...
call "%PROJECT_DIR%\batch_16_test_16.bat"

:batch17
if %START% gtr 17 goto :batch18
echo.
echo [17/33] Test 17: Select Connect ALL Liberty Mode Servers...
call "%PROJECT_DIR%\batch_17_test_17.bat"

:batch18
if %START% gtr 18 goto :batch19
echo.
echo [18/33] Test 18: Auto Select Site...
call "%PROJECT_DIR%\batch_18_test_18.bat"

:batch19
if %START% gtr 19 goto :batch20
echo.
echo [19/33] Test 19: Cancel Site Selection...
call "%PROJECT_DIR%\batch_19_test_19.bat"

:batch20
if %START% gtr 20 goto :batch21
echo.
echo [20/33] Test 20: Protocol Switch Clears Site...
call "%PROJECT_DIR%\batch_20_test_20.bat"

:batch21
if %START% gtr 21 goto :batch22
echo.
echo [21/33] Test 21: Site Selector Disabled While Connected...
call "%PROJECT_DIR%\batch_21_test_21.bat"

:batch22
if %START% gtr 22 goto :batch23
echo.
echo [22/33] Test 22: Change Site Then Reconnect...
call "%PROJECT_DIR%\batch_22_test_22.bat"

:batch23
if %START% gtr 23 goto :batch24
echo.
echo [23/33] Test 23: Open Settings...
call "%PROJECT_DIR%\batch_23_test_23.bat"

:batch24
if %START% gtr 24 goto :batch25
echo.
echo [24/33] Test 24: App Version Displayed In Settings...
call "%PROJECT_DIR%\batch_24_test_24.bat"

:batch25
if %START% gtr 25 goto :batch26
echo.
echo [25/33] Test 25: Check For Updates Up To Date...
call "%PROJECT_DIR%\batch_25_test_25.bat"

:batch26
if %START% gtr 26 goto :batch27
echo.
echo [26/33] Test 26: Logout Cancel...
call "%PROJECT_DIR%\batch_26_test_26.bat"

:batch27
if %START% gtr 27 goto :batch28
echo.
echo [27/33] Test 27: Logout Confirm...
call "%PROJECT_DIR%\batch_27_test_27.bat"

:batch28
if %START% gtr 28 goto :batch29
echo.
echo [28/33] Test 28: Settings Support Flow...
call "%PROJECT_DIR%\batch_28_test_28.bat"

:batch29
if %START% gtr 29 goto :batch30
echo.
echo [29/33] Test 29: Open Source Legals...
call "%PROJECT_DIR%\batch_29_test_29.bat"

:batch30
if %START% gtr 30 goto :batch31
echo.
echo [30/33] Test 30: No Internet Main Screen...
call "%PROJECT_DIR%\batch_30_test_30.bat"

:batch31
if %START% gtr 31 goto :batch32
echo.
echo [31/33] Test 31: No Internet Sites Screen...
call "%PROJECT_DIR%\batch_31_test_31.bat"

:batch32
if %START% gtr 32 goto :batch33
echo.
echo [32/33] Test 32: VPN Permission Denied...
call "%PROJECT_DIR%\batch_32_test_32.bat"

:batch33
if %START% gtr 33 goto :done
echo.
echo [33/33] Test 33: Check For Updates No Network...
call "%PROJECT_DIR%\batch_33_test_33.bat"

:done
echo.
echo ==========================================
echo ALL BATCHES COMPLETED. Final report:
echo ==========================================
type "%REPORT_FILE%"
echo ==========================================
pause
