@echo off
REM OmniGuard 测试自动化工具
REM 生成测试驱动签名证书并启用测试签名模式

echo ========================================
echo   OmniGuard 驱动测试工具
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

echo [1/4] 开启测试签名...
bcdedit /set testsigning on >nul 2>&1
if %errorLevel% equ 0 (
    echo     启动测试签名模式成功
) else (
    echo     [警告] 启动测试签名失败
)

echo.
echo [2/4] 生成自签名驱动证书...
set /a counter=0
for /f "tokens=2,3,4,5 delims=/ " %%a in ('date /t') do set dt=%%c%%a%%b
for /f "tokens=2" %%a in ('time /t') do set tm=%%a
set timestamp=%dt%_%tm%
set cert_name=OmniGuard_Test_Cert_%timestamp%

REM 创建证书存放临时目录
if not exist "%temp%\OmniGuard" mkdir "%temp%\OmniGuard"

REM 生成自签名证书
powershell -Command "New-SelfSignedCertificate -Type CodeSigningCert -Subject '%cert_name%' -CertStoreLocation Cert:\CurrentUser\My -NotAfter (Get-Date).AddDays(365) -FriendlyName 'OmniGuard Test Signing'" >nul 2>&1

if %errorLevel% equ 0 (
    echo     自签名证书生成成功
) else (
    echo     [错误] 证书生成失败
)

echo.
echo [3/4] 导出证书...
REM 查找刚生成的证书
powershell -Command "Get-ChildItem Cert:\CurrentUser\My | Where-Object { $_.Subject -like '*OmniGuard*' } | Export-Certificate -FilePath '%temp%\OmniGuard\cert.cer' -ErrorAction SilentlyContinue" >nul 2>&1
if exist "%temp%\OmniGuard\cert.cer" (
    echo     证书导出成功
) else (
    echo     [警告] 证书导出失败
)

echo.
echo [4/4] 安装证书到受信任的根证书颁发机构...
REM 将证书添加到受信任的根证书颁发机构
if exist "%temp%\OmniGuard\cert.cer" (
    certutil -addstore Root "%temp%\OmniGuard\cert.cer" >nul 2>&1
    echo     证书安装成功
) else (
    echo     [跳过] 证书不存在
)

echo.
echo [5/5] 验证环境...
REM 检查签名工具
if exist "%ProgramFiles(x86)%\Windows Kits\10\bin\10.0.19041.0\x64\signtool.exe" (
    echo     找到 signtool
) else if exist "%ProgramFiles(x86)%\Windows Kits\10\bin\10.0.22621.0\x64\signtool.exe" (
    echo     找到 signtool
) else (
    echo     [警告] 不知道 signtool 位置
)

echo.
echo ========================================
echo   测试签名环境已配置完成
echo ========================================
echo.
echo [提示] 重启电脑后测试签名生效
echo [证书文件] %temp%\OmniGuard\cert.cer
echo.
echo [下一步]
echo 1. 重启电脑
echo 2. 签名驱动文件: signtool sign /fd sha256 /f cert.cer driver.sys
echo 3. 安装驱动测试
echo.
pause
