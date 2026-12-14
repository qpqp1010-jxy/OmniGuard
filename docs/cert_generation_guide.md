# OmniGuard 私钥或证书生成流程指南

## 您的需求

作为开源项目开发者，您需要：
1. 生成私钥和证书（免费）
2. 引导用户自行安装验证
3. 保持项目完全开源

## 流程图

```
生成私钥/证书 → 导出证书 → 用户验证安装 → 驱动签名
```

## 详细步骤

### 第一步：生成自签名证书

**使用 PowerShell，以管理员身份运行：**

```powershell
# 1. 生成代码签名证书
$cert = New-SelfSignedCertificate -Type CodeSigningCert `
    -Subject "CN=OmniGuard Dev CA" `
    -KeyExportPolicy Exportable `
    -CertStoreLocation Cert:\CurrentUser\My `
    -NotAfter (Get-Date).AddYears(3)

# 2. 查看证书指纹
Write-Host "证书指纹: $($cert.Thumbprint)"

# 3. 导出生成.pfx私钥文件
$CertPassword = ConvertTo-SecureString -String "OmniGuard123" -Force -AsPlainText
Export-PfxCertificate -Cert "cert:\CurrentUser\My\$($cert.Thumbprint)" `
    -FilePath "C:\OmniGuard\cert.pfx" `
    -Password $CertPassword

# 4. 导出.cer证书文件公开
Export-Certificate -Cert "cert:\CurrentUser\My\$($cert.Thumbprint)" `
    -FilePath "C:\OmniGuard\cert.cer"
```

### 第二步：用户安装证书

**指导用户：**

```cmd
# 用户需要手动安装：
1. 下载 cert.cer 文件
2. 右键 → 安装证书
3. 选择"受信任的根证书颁发机构"
4. 确认安装
```

### 第三步：创建驱动CAT文件

**使用 inf2cat 工具（Windows SDK 包含）：**

```cmd
# 生成CAT文件
inf2cat.exe /driver:"C:\OmniGuard\drivers\10_x64" /os:10_x64 /v
```

### 第四步：使用证书签名驱动

**使用 signtool 工具：**

```cmd
# 签名驱动
signtool sign /fd sha256 /f cert.pfx /p "OmniGuard123" /t http://timestamp.digicert.com driver.sys

# 验证签名
signtool verify /pa /v driver.sys
```

## 关键要点

### 方案优缺点

| 方面 | 说明 |
|------|------|
| **成本** | **完全免费** |
| **安全性** | 用户自愿信任 |
| **代码透明** | 任何人都可审查 |
| **证书有效** | 3年有效期 |
| **分发** | 用户自行安装 |

### 必须提醒用户

1. 用户需要管理员权限
2. 安装证书后可能需要重启
3. 这是自签名证书，不是商业证书
4. 系统可能会显示安全警告

## 文档说明（GitHub项目说明）

在README中添加：

```markdown
## 驱动签名说明

本项目作为开源软件，使用自签名证书：
- 证书完全开源，可供任何人审查
- 用户自行决定是否安装验证
- 代码完全透明，无任何商业限制

用户安装证书后，系统将信任我们签名的驱动。
```

## 如果用户需要撤销证书

**撤销证书吊销列表：**
```cmd
# 如果用户不再需要，可以卸载证书
certutil -deletecert "<证书指纹>"
```

## 总结

**完整的免费流程：**
1. 生成证书密钥对
2. 用户自行安装证书
3. 使用私钥签名驱动
4. 系统验证签名

**您可以添加 .pfx 到 `gitignore`，避免私钥泄露到GitHub。**
