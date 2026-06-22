@echo off
setlocal
echo ====================================
echo Running Test 9: Select Connect ALL Liberty Mode Servers
echo ====================================

SET "PROJECT_DIR=C:\Automation\vpn_prod"
SET "REPORT_FILE=%PROJECT_DIR%\test_report.txt"
SET "TEST_EXIT=0"

call "%PROJECT_DIR%\batch_9a_test_9a.bat"
SET "TEST_EXIT=%ERRORLEVEL%"
if %TEST_EXIT% NEQ 0 goto :done

call "%PROJECT_DIR%\batch_9b_test_9b.bat"
SET "TEST_EXIT=%ERRORLEVEL%"
if %TEST_EXIT% NEQ 0 goto :done

call "%PROJECT_DIR%\batch_9c_test_9c.bat"
SET "TEST_EXIT=%ERRORLEVEL%"
if %TEST_EXIT% NEQ 0 goto :done

call "%PROJECT_DIR%\batch_9d_test_9d.bat"
SET "TEST_EXIT=%ERRORLEVEL%"
if %TEST_EXIT% NEQ 0 goto :done

call "%PROJECT_DIR%\batch_9e_test_9e.bat"
SET "TEST_EXIT=%ERRORLEVEL%"

:done
ENDLOCAL & EXIT /B %TEST_EXIT%
