@echo off
REM OmniGuard 发布警告和解决方案
REM 修复编码问题

echo ========================================
echo   OmniGuard RELEASE WARNING TEST
echo ========================================
echo.

echo [WARNING] Budget limitations prevent official Microsoft driver signing.
echo [SOLUTION] Use built-in bat file to configure test environment:
echo.

echo 1. Run as Administrator
echo 2. Batch file will configure test signing automatically
echo 3. System will show "Test Mode" watermark
echo.

echo [PREFERRED FILES]
echo     1. test_sign.bat - Generate test certificate env
echo     2. create_test_cert.bat - Generate driver certificate
echo.

echo [LIMITATIONS]
echo     - For development testing only, not commercial release
echo     - Test Mode watermark will be displayed
echo.

echo Continue configuration? (Y/N)
set /p answer=
if /i "%answer%"=="Y" (
    echo.
    echo [START CONFIG] Opening test environment configuration...
    if exist "test_sign.bat" (
        call test_sign.bat
    ) else if exist "create_test_cert.bat" (
        call create_test_cert.bat
    ) else (
        echo [ERROR] Batch files not found
        pause
    )
) else (
    echo [SKIP] Configure later
    pause
)
