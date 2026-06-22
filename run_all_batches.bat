@echo off

set START=%1
set END=%2

REM Default start to 1 and end to 27 if not specified
if "%START%"=="" set START=1
if "%END%"=="" set END=27

set PROJECT_DIR=C:\Automation\vpn_prod
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"

if exist "%REPORT_FILE%" del "%REPORT_FILE%"

echo ==========================================
echo Running VPN Prod Tests
echo From test: %START%  To test: %END%
echo ==========================================
echo.

:batch1
if %START% gtr 1 goto :batch2
echo [1/27] Test 1: App Launch Onboarding First Start...
call "%PROJECT_DIR%\batch_1_test_1.bat"
if %END% leq 1 goto :done

:batch2
if %START% gtr 2 goto :batch3
echo [2/27] Test 2: AM Disconnected Shows Basic...
call "%PROJECT_DIR%\batch_2_test_2.bat"
if %END% leq 2 goto :done

:batch3
if %START% gtr 3 goto :batch4
echo [3/27] Test 3: AM Basic User Shows Basic...
call "%PROJECT_DIR%\batch_3_test_3.bat"
if %END% leq 3 goto :done

:batch4
if %START% gtr 4 goto :batch5
echo [4/27] Test 4: AM Premium User Shows Premium...
call "%PROJECT_DIR%\batch_4_test_4.bat"
if %END% leq 4 goto :done

:batch5
if %START% gtr 5 goto :batch6
echo [5/27] Test 5: Reconnect After Disconnect...
call "%PROJECT_DIR%\batch_5_test_5.bat"
if %END% leq 5 goto :done

:batch6
if %START% gtr 6 goto :batch7
echo [6/27] Test 6: Open Site Selection Screen...
call "%PROJECT_DIR%\batch_6_test_6.bat"
if %END% leq 6 goto :done

:batch7
if %START% gtr 7 goto :batch8
echo [7/27] Test 7a: WireGuard Servers Part 1...
call "%PROJECT_DIR%\batch_7a_test_7a.bat"
if %END% leq 7 goto :done

:batch8
if %START% gtr 8 goto :batch9
echo [8/27] Test 7b: WireGuard Servers Part 2...
call "%PROJECT_DIR%\batch_7b_test_7b.bat"
if %END% leq 8 goto :done

:batch9
if %START% gtr 9 goto :batch10
echo [9/27] Test 7c: WireGuard Servers Part 3...
call "%PROJECT_DIR%\batch_7c_test_7c.bat"
if %END% leq 9 goto :done

:batch10
if %START% gtr 10 goto :batch11
echo [10/27] Test 7d: WireGuard Servers Part 4...
call "%PROJECT_DIR%\batch_7d_test_7d.bat"
if %END% leq 10 goto :done

:batch11
if %START% gtr 11 goto :batch12
echo [11/27] Test 7e: WireGuard Servers Part 5...
call "%PROJECT_DIR%\batch_7e_test_7e.bat"
if %END% leq 11 goto :done

:batch12
if %START% gtr 12 goto :batch13
echo [12/27] Test 8: Select Connect ALL OpenVPN Servers...
call "%PROJECT_DIR%\batch_8_test_8.bat"
if %END% leq 12 goto :done

:batch13
if %START% gtr 13 goto :batch14
echo [13/27] Test 9a: Liberty Mode Servers Part 1...
call "%PROJECT_DIR%\batch_9a_test_9a.bat"
if %END% leq 13 goto :done

:batch14
if %START% gtr 14 goto :batch15
echo [14/27] Test 9b: Liberty Mode Servers Part 2...
call "%PROJECT_DIR%\batch_9b_test_9b.bat"
if %END% leq 14 goto :done

:batch15
if %START% gtr 15 goto :batch16
echo [15/27] Test 9c: Liberty Mode Servers Part 3...
call "%PROJECT_DIR%\batch_9c_test_9c.bat"
if %END% leq 15 goto :done

:batch16
if %START% gtr 16 goto :batch17
echo [16/27] Test 9d: Liberty Mode Servers Part 4...
call "%PROJECT_DIR%\batch_9d_test_9d.bat"
if %END% leq 16 goto :done

:batch17
if %START% gtr 17 goto :batch18
echo [17/27] Test 9e: Liberty Mode Servers Part 5...
call "%PROJECT_DIR%\batch_9e_test_9e.bat"
if %END% leq 17 goto :done

:batch18
if %START% gtr 18 goto :batch19
echo [18/27] Test 10: Auto Select Site...
call "%PROJECT_DIR%\batch_10_test_10.bat"
if %END% leq 18 goto :done

:batch19
if %START% gtr 19 goto :batch20
echo [19/27] Test 11: Cancel Site Selection...
call "%PROJECT_DIR%\batch_11_test_11.bat"
if %END% leq 19 goto :done

:batch20
if %START% gtr 20 goto :batch21
echo [20/27] Test 12: Protocol Switch Clears Site...
call "%PROJECT_DIR%\batch_12_test_12.bat"
if %END% leq 20 goto :done

:batch21
if %START% gtr 21 goto :batch22
echo [21/27] Test 15: Open Settings...
call "%PROJECT_DIR%\batch_15_test_15.bat"
if %END% leq 21 goto :done

:batch22
if %START% gtr 22 goto :batch23
echo [22/27] Test 16: App Version Displayed In Settings...
call "%PROJECT_DIR%\batch_16_test_16.bat"
if %END% leq 22 goto :done

:batch23
if %START% gtr 23 goto :batch24
echo [23/27] Test 20: Settings Support Flow...
call "%PROJECT_DIR%\batch_20_test_20.bat"
if %END% leq 23 goto :done

:batch24
if %START% gtr 24 goto :batch25
echo [24/27] Test 21: Open Source Legals...
call "%PROJECT_DIR%\batch_21_test_21.bat"
if %END% leq 24 goto :done

:batch25
if %START% gtr 25 goto :batch26
echo [25/27] Test 22: No Internet Main Screen...
call "%PROJECT_DIR%\batch_22_test_22.bat"
if %END% leq 25 goto :done

:batch26
if %START% gtr 26 goto :batch27
echo [26/27] Test 23: No Internet Sites Screen...
call "%PROJECT_DIR%\batch_23_test_23.bat"
if %END% leq 26 goto :done

:batch27
if %START% gtr 27 goto :done
echo [27/27] Test 25: Check For Updates No Network...
call "%PROJECT_DIR%\batch_25_test_25.bat"

:done
echo.
echo ==========================================
echo ALL BATCHES COMPLETED. Final report:
echo ==========================================
type "%REPORT_FILE%"
echo ==========================================
pause
