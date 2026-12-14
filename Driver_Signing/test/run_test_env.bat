@echo off
REM OmniGuard 驱动测试环境
echo.
echo ========================================
echo   OmniGuard 驱动测试环境
echo ========================================
echo.

echo [1/3] 检查证书...
if exist "certs\test_cert.pfx" (
    echo     证书存在: certs\test_cert.pfx
) else (
    echo     证书生成中...
    call create_test_cert.bat
)

echo.
echo [2/3] 导出驱动...
echo     示例驱动: drivers\sample_driver.sys
echo.
echo [3/3] 签名驱动...
if exist "certs\test_cert.pfx" (
    if exist "drivers\sample_driver.sys" (
        echo     开始签名驱动...
        signtool sign /fd sha256 /f certs\test_cert.pfx /p OmniGuard123 drivers\sample_driver.sys
        echo     签名完成
    ) else (
        echo     驱动文件不存在
    )
) else (
    echo     证书文件不存在
)

echo.
echo ========================================
echo   测试环境准备完成
echo ========================================
echo.
echo [文件清单]
echo   证书: certs\test_cert.pfx
echo   驱动: drivers\sample_driver.sys
echo   签名: 使用测试证书
echo.
pause
