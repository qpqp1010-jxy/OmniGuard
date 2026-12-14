@echo off
REM OmniGuard 测试驱动签名工具
REM 为OmniGuard项目生成免费的自签名测试证书

echo ========================================
echo   OmniGuard 驱动测试签名称 | 免费方案
echo ========================================
echo.

REM 检查管理员权限
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [错误] 需要管理员权限运行
    echo [解决方法] 右键 -> 以管理员身份运行
    pause
    exit /b 1
)

echo [1/6] 创建签名目录...
setlocal enableextensions
set "SIGN_DIR=%cd%\Driver_Signing"
if not exist "%SIGN_DIR%" mkdir "%SIGN_DIR%"
echo     创建目录: %SIGN_DIR%

echo.
echo [2/6] 生成自签名代码签名证书...
set /a counter=0
for /f "tokens=2,3,4 delims=/ " %%a in ('date /t') do set dt=%%c.%%a.%%b
for /f "tokens=2" %%a in ('time /t') do set tm=%%a
set timestamp=%dt%_%tm%
set cert_name=OmniGuard_Test_Cert_%dt%_%tm%

REM 创建证书存放临时目录
if not exist "%SIGN_DIR%\certs" mkdir "%SIGN_DIR%\certs"

REM 使用PowerShell生成自签名证书
powershell -Command "
    \$cert = New-SelfSignedCertificate -Type CodeSigningCert -Subject 'CN=%cert_name%' -CertStoreLocation Cert:\CurrentUser\My -NotAfter (Get-Date).AddDays(365) -FriendlyName 'OmniGuard Test Signing'
    export-certificate -Cert \$cert -FilePath '%SIGN_DIR%\certs\test_cert.crt'
    export-pfscertificate -Cert \$cert -FilePath '%SIGN_DIR%\certs\test_cert.pfx' -Password (ConvertTo-SecureString -String 'OmniGuard123' -AsPlainText -Force)
" >nul 2>&1

if exist "%SIGN_DIR%\certs\test_cert.pfx" (
    echo     证书生成成功
) else (
    echo     [警告] 证书生成失败
)

echo.
echo [3/6] 开启系统测试签名模式...
bcdedit /set testsigning on >nul 2>&1
echo     测试签名模式已开启

echo.
echo [4/6] 安装证书到受信任的根证书颁发机构...
if exist "%SIGN_DIR%\certs\test_cert.crt" (
    certutil -addstore Root "%SIGN_DIR%\certs\test_cert.crt" >nul 2>&1
    if %errorLevel% equ 0 (
        echo     证书安装成功
    ) else (
        echo     [警告] 证书安装失败
    )
) else (
    echo     [跳过] 证书不存在
)

echo.
echo [5/6] 创建示例驱动文件...
echo.
echo. [驱动程序示例] > "%SIGN_DIR%\example_driver.sys"
echo. [驱动描述] >> "%SIGN_DIR%\example_driver.sys"

echo.
echo [6/6] 使用证书签名驱动文件...
if exist "%SIGN_DIR%\example_driver.sys" (
    signtool sign /fd sha256 /f "%SIGN_DIR%\certs\test_cert.pfx" /p OmniGuard123 "%SIGN_DIR%\example_driver.sys" >nul 2>&1
    if %errorLevel% equ 0 (
        echo     驱动签名成功
    ) else (
        echo     [警告] 驱动签名失败
    )
) else (
    echo     [跳过] 驱动不存在
)

echo.
echo ========================================
echo   测试签名环境已配置完成
echo ========================================
echo.
echo [证书文件] %SIGN_DIR%\certs\test_cert.pfx
echo [驱动文件] %SIGN_DIR%\example_driver.sys
echo [密码] OmniGuard123
echo.
echo [提示] 重启电脑后测试签名生效
echo.
echo [下一步]
echo 1. 重启电脑
echo 2. 可以在 %SIGN_DIR% 目录找到签名工具
echo 3. 后续签名: signtool sign /fd sha256 /f "%SIGN_DIR%\certs\test_cert.pfx" /p OmniGuard123 driver.sys
echo.
pause
