# OmniGuard 证书解决方案

## 问题说明

用户询问：能否使用私有证书，让用户安装对应的证书来避免购买商业证书？

## 答案

**可以！这确实是一个可行的方案。**

## 方案详情

### 方案A：私有证书+用户信任安装（推荐）

**工作原理：**
1. 开发者生成自签名证书
2. 用户安装证书到信任根
3. 驱动使用私有证书签名
4. Windows信任私有证书

**成本：完全免费（如果用户愿意手动安装证书）**

**缺点：**
- 每个用户需要手动安装证书
- 安装过程复杂，用户体验差
- 需要用户有管理员权限
- 浏览器/系统可能警告"不受信任的发布者"

### 方案B：企业内部分发（适用于商业项目）

**适用场景：**
- 公司内部使用
- 企业IT部门管理
- 范围可控的用户群

**实现方法：**
1. 签发企业私有证书
2. 通过组策略自动分发
3. 用户无需手动安装

### 我们使用的方案

对于OmniGuard项目，推荐**方案A**：
- 使用 PowerShell 生成自签名证书
- 将证书分发给测试用户
- 用户安装到信任的根证书颁发机构

## 实施步骤

### 第1步：生成证书
```powershell
# 管理员PowerShell
New-SelfSignedCertificate -Type CodeSigningCert -Subject "CN=OmniGuard" -CertStoreLocation Cert:\CurrentUser\My
```

### 第2步：导出证书
```powershell
$cert = Get-ChildItem Cert:\CurrentUser\My | Where-Object { $_.Subject -like "*OmniGuard*" }
Export-Certificate -Cert $cert -FilePath "omniguard.cer"
```

### 第3步：用户安装证书
用户需要打开MMC控制台，将证书安装到"受信任的根证书颁发机构"

### 第4步：签名驱动
```cmd
signtool sign /fd sha256 /f omniGuard.pfx driver.sys
```

## 注意事项

**支持的能力范围：**
- ✅ 开发者信任
- ✅ 用户内控
- ✅ 测试环境
- ❌ 商业发布信任
- ❌ 自动更新发布

**未来建议：**
- 获得商业证书预算时：升级方案
- 项目商业化时：必须购买EV证书

## 总结

使用私有证书是可行的，问题在于用户信任。
用户需要手动安装证书到信任根，才能实现驱动安装。
这在开发测试阶段足够，但商业发布需要购买证书。
