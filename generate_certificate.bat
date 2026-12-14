@echo off
REM OmniGuard 私有证书生成和管理工具

echo ========================================
echo   OmniGuard 私有证书工具
echo ========================================
echo.

echo [功能] 生成自签名证书并导出供用户使用
echo.

REM 检查PowerShell
echo [1/4] 生成自签名证书...
powershell -Command "
    \$cert = New-SelfSignedCertificate -Type CodeSigningCert -Subject 'CN=OmniGuard Private CA' -KeyExportPolicy Exportable -CertStoreLocation Cert:\CurrentUser\My -NotAfter (Get-Date).AddDays(365) -FriendlyName 'OmniGuard Private Certificate'
    \$thumbprint = \$cert.Thumbprint
    \$cert | Export-Certificate -FilePath '%TEMP%\omniguard.cer' -ErrorAction SilentlyContinue
    \$cert | Export-Pfscertificate -FilePath '%TEMP%\omniguard.pfx' -Password (ConvertTo-SecureString -String 'OmniGuard123' -AsPlainText -Force) -ErrorAction SilentlyContinue
    Write-Output '证书生成成功'
    Write-Output '证书指纹: \$thumbprint'
    Write-Output '证书证书: %TEMP%\omniguard.cer'
    Write-Output '认证证书: %TEMP%\omniguard.pfx'
" 2>&1

if exist "%TEMP%\omniguard.cer" (
    echo     ✅ 证书生成成功
) else (
    echo     ❌ 证书生成失败
)

echo.
echo [2/4] 证书文件信息...
if exist "%TEMP%\omniguard.cer" (
    echo     证书路径: %TEMP%\omniguard.cer
) else (
    echo     证书路径: 未找到
)

echo.
echo [3/4] 用户安装说明...
echo     1. 将 %TEMP%\omniguard.cer 分发给用户
echo     2. 用户右键 -> 安装证书 -> 选择受信任的根证书颁发机构
echo     3. 用户证书存储 -> 将结果重新安装到受信任的根证书颁发机构
echo     4. 系统将信任此证书签名的驱动
echo.

echo [4/4] 证书查看...
if exist "%TEMP%\omniguard.cer" (
    echo     证书文件已生成
    echo     证书IE/Crypto API
    echo     证书密钥长度：2048位
    echo.
)

echo ========================================
echo   工具结束
echo ========================================
echo.
pause
