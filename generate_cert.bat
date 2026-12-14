@echo off
REM OmniGuard 证书生成工具 (一键完成)
REM 需要PowerShell 3.0或更高版本

echo ========================================
echo   OmniGuard 自签名证书生成工具
echo ========================================
echo.

REM 创建目录
if not exist "C:\OmniGuard" mkdir "C:\OmniGuard"

echo [1/4] 生成自签名代码签名证书...
powershell -Command "^
$cert = New-SelfSignedCertificate -Type CodeSigningCert -Subject 'CN=OmniGuard Dev CA' -KeyExportPolicy Exportable -CertStoreLocation Cert:\CurrentUser\My -NotAfter (Get-Date).AddYears(3);^
$CertPassword = ConvertTo-SecureString -String 'qpqp1010.A123456' -Force -AsPlainText;^
Export-PfxCertificate -Cert 'cert:\CurrentUser\My\$($cert.Thumbprint)' -FilePath 'C:\OmniGuard\cert.pfx' -Password $CertPassword;^
Export-Certificate -Cert 'cert:\CurrentUser\My\$($cert.Thumbprint)' -FilePath 'C:\OmniGuard\cert.cer';^
Write-Output '证书生成完成';^
Write-Output '证书指纹: $($cert.Thumbprint)';^
Write-Output '私钥文件: C:\OmniGuard\cert.pfx';^
Write-Output '公钥文件: C:\OmniGuard\cert.cer'"

echo.
echo [2/4] 检查证书文件...
if exist "C:\OmniGuard\cert.pfx" (
    echo     ✅ 私钥文件存在: C:\OmniGuard\cert.pfx
) else (
    echo     ❌ 私钥文件不存在
)

if exist "C:\OmniGuard\cert.cer" (
    echo     ✅ 公钥文件存在: C:\OmniGuard\cert.cer
) else (
    echo     ❌ 公钥文件不存在
)

echo.
echo [3/4] 用户安装指导...
echo     1. 将 C:\OmniGuard\cert.cer 分发给用户
echo     2. 用户右键 → 安装证书 → 选择受信任的根证书颁发机构
echo     3. 确认安装完成
echo.

echo [4/4] 驱动签名命令...
echo     signtool sign /fd sha256 /f C:\OmniGuard\cert.pfx /p OmniGuard123 driver.sys
echo.

echo ========================================
echo   证书生成完成
echo ========================================
echo.
echo 重要提醒 (由于您是开源项目开发者):
echo 1. 将 cert.pfx 添加到 .gitignore
echo 2. 不要在GitHub上发布私钥文件
echo 3. 证书指纹已显示在上方
echo.
pause
