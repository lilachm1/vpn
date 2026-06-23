@echo off

set START=%1
set END=%2

if "%START%"=="" set START=1

set PROJECT_DIR=C:\Automation\vpn_prod
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"

if exist "%REPORT_FILE%" del "%REPORT_FILE%"

echo ==========================================
echo Running VPN Prod Tests
echo ==========================================
echo.

REM Dispatch to start position by exact test name
if "%START%"=="1"  goto :batch1
if "%START%"=="2"  goto :batch2
if "%START%"=="3"  goto :batch3
if "%START%"=="4"  goto :batch4
if "%START%"=="5"  goto :batch5
if "%START%"=="6"  goto :batch6
if "%START%"=="7a" goto :batch7a
if "%START%"=="7b" goto :batch7b
if "%START%"=="7c" goto :batch7c
if "%START%"=="7d" goto :batch7d
if "%START%"=="7e" goto :batch7e
if "%START%"=="8"  goto :batch8
if "%START%"=="9a" goto :batch9a
if "%START%"=="9b" goto :batch9b
if "%START%"=="9c" goto :batch9c
if "%START%"=="9d" goto :batch9d
if "%START%"=="9e" goto :batch9e
if "%START%"=="10" goto :batch10
if "%START%"=="11" goto :batch11
if "%START%"=="12" goto :batch12
if "%START%"=="15" goto :batch15
if "%START%"=="16" goto :batch16
if "%START%"=="20" goto :batch20
if "%START%"=="21" goto :batch21
if "%START%"=="22" goto :batch22
if "%START%"=="23" goto :batch23
if "%START%"=="25" goto :batch25
goto :batch1

:batch1
echo [1] Test 1: App Launch Onboarding First Start...
call "%PROJECT_DIR%\batch_1_test_1.bat"
if "%END%"=="1" goto :done

:batch2
echo [2] Test 2: AM Disconnected Shows Basic...
call "%PROJECT_DIR%\batch_2_test_2.bat"
if "%END%"=="2" goto :done

:batch3
echo [3] Test 3: AM Basic User Shows Basic...
call "%PROJECT_DIR%\batch_3_test_3.bat"
if "%END%"=="3" goto :done

:batch4
echo [4] Test 4: AM Premium User Shows Premium...
call "%PROJECT_DIR%\batch_4_test_4.bat"
if "%END%"=="4" goto :done

:batch5
echo [5] Test 5: Reconnect After Disconnect...
call "%PROJECT_DIR%\batch_5_test_5.bat"
if "%END%"=="5" goto :done

:batch6
echo [6] Test 6: Open Site Selection Screen...
call "%PROJECT_DIR%\batch_6_test_6.bat"
if "%END%"=="6" goto :done

:batch7a
echo [7a] Test 7a: WireGuard Servers Part 1...
call "%PROJECT_DIR%\batch_7a_test_7a.bat"
if "%END%"=="7a" goto :done

:batch7b
echo [7b] Test 7b: WireGuard Servers Part 2...
call "%PROJECT_DIR%\batch_7b_test_7b.bat"
if "%END%"=="7b" goto :done

:batch7c
echo [7c] Test 7c: WireGuard Servers Part 3...
call "%PROJECT_DIR%\batch_7c_test_7c.bat"
if "%END%"=="7c" goto :done

:batch7d
echo [7d] Test 7d: WireGuard Servers Part 4...
call "%PROJECT_DIR%\batch_7d_test_7d.bat"
if "%END%"=="7d" goto :done

:batch7e
echo [7e] Test 7e: WireGuard Servers Part 5...
call "%PROJECT_DIR%\batch_7e_test_7e.bat"
if "%END%"=="7e" goto :done

:batch8
echo [8] Test 8: Select Connect ALL OpenVPN Servers...
call "%PROJECT_DIR%\batch_8_test_8.bat"
if "%END%"=="8" goto :done

:batch9a
echo [9a] Test 9a: Liberty Mode Servers Part 1...
call "%PROJECT_DIR%\batch_9a_test_9a.bat"
if "%END%"=="9a" goto :done

:batch9b
echo [9b] Test 9b: Liberty Mode Servers Part 2...
call "%PROJECT_DIR%\batch_9b_test_9b.bat"
if "%END%"=="9b" goto :done

:batch9c
echo [9c] Test 9c: Liberty Mode Servers Part 3...
call "%PROJECT_DIR%\batch_9c_test_9c.bat"
if "%END%"=="9c" goto :done

:batch9d
echo [9d] Test 9d: Liberty Mode Servers Part 4...
call "%PROJECT_DIR%\batch_9d_test_9d.bat"
if "%END%"=="9d" goto :done

:batch9e
echo [9e] Test 9e: Liberty Mode Servers Part 5...
call "%PROJECT_DIR%\batch_9e_test_9e.bat"
if "%END%"=="9e" goto :done

:batch10
echo [10] Test 10: Auto Select Site...
call "%PROJECT_DIR%\batch_10_test_10.bat"
if "%END%"=="10" goto :done

:batch11
echo [11] Test 11: Cancel Site Selection...
call "%PROJECT_DIR%\batch_11_test_11.bat"
if "%END%"=="11" goto :done

:batch12
echo [12] Test 12: Protocol Switch Clears Site...
call "%PROJECT_DIR%\batch_12_test_12.bat"
if "%END%"=="12" goto :done

:batch15
echo [15] Test 15: Open Settings...
call "%PROJECT_DIR%\batch_15_test_15.bat"
if "%END%"=="15" goto :done

:batch16
echo [16] Test 16: App Version Displayed In Settings...
call "%PROJECT_DIR%\batch_16_test_16.bat"
if "%END%"=="16" goto :done

:batch20
echo [20] Test 20: Settings Support Flow...
call "%PROJECT_DIR%\batch_20_test_20.bat"
if "%END%"=="20" goto :done

:batch21
echo [21] Test 21: Open Source Legals...
call "%PROJECT_DIR%\batch_21_test_21.bat"
if "%END%"=="21" goto :done

:batch22
echo [22] Test 22: No Internet Main Screen...
call "%PROJECT_DIR%\batch_22_test_22.bat"
if "%END%"=="22" goto :done

:batch23
echo [23] Test 23: No Internet Sites Screen...
call "%PROJECT_DIR%\batch_23_test_23.bat"
if "%END%"=="23" goto :done

:batch25
echo [25] Test 25: Check For Updates No Network...
call "%PROJECT_DIR%\batch_25_test_25.bat"

:done
echo.
echo ==========================================
echo ALL BATCHES COMPLETED. Final report:
echo ==========================================
type "%REPORT_FILE%"
echo ==========================================
pause
