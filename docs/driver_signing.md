# OmniGuard 驱动签名与发布指南

## 项目状态

根据项目开发.md文档要求，OmniGuard需要实现驱动签名机制以确保内核驱动在Windows系统上的安全加载。

## 发布方案对比

### 方案一：生产发布（推荐）

#### 必要条件
- **EV代码签名证书**（必须购买，价格约¥1150-6980/年）
  - 品牌推荐：Certum (~¥1150/年)、GlobalSign (~¥3100/年)、DigiCert (~¥6000/年)
  - 购买渠道：SSL盾、GDCA、CA授权代理商
  
- **微软硬件开发者账户**（免费注册）
  - 网址：https://partner.microsoft.com
  - 需要企业身份验证

#### 发布认证方式

**方式A：Attestation Signing（证明签名）**
- 费用：免费（微软审核服务）
- 审核时间：1-2个工作日
- 限制：
  - 仅支持Windows 10/11客户端
  - 不支持Windows Server
  - 无法通过Windows Update分发
  - 适合私有部署

**方式B：WHQL/HLK Certification（硬件认证）**
- 需要HLK测试设备/环境
- 完整的微软认证
- 支持Windows Update分发
- 认证成本：测试设备费用

#### 发布流程
```
1. 购买EV证书
2. 注册微软开发者账户
3. 生成驱动.CAT文件
4. 使用EV证书本地签名
5. 打包.CAB格式
6. Partner Center提交
7. 审核通过
8. 下载微软签名驱动
```

### 方案二：测试开发（免费）

#### 适用场景
- 本地开发测试
- 个人学习验证
- 项目功能测试

#### 实现步骤

**1. 使用测试脚本创建证书**
```cmd
REM 管理员身份运行
cd C:\Users\Administrator\Desktop\杀软
Driver_Signing\create_test_cert.bat
```

**2. 重启电脑开启测试模式**
- 系统会显示"测试模式"水印
- 允许加载未签名/自签名驱动

**3. 使用测试证书签名驱动**
```cmd
signtool sign /fd sha256 /f cert.pfx /p passwd driver.sys
```

#### 测试方案限制
- 不能在正常模式下使用（始终显示测试水印）
- 开机后需要重新开启测试签名
- 不适合公开发布
- 生产环境需要切换到EV证书方案

## 当前项目状态

### 已完成项
- ✅ 驱动层代码框架（Rust/C++/Assembly）
- ✅ 测试环境搭建
- ✅ NASM汇编器已安装
- ✅ VS 2022 C++编译环境已配置
- ✅ 测试证书生成脚本已创建

### 待完成项
- ❌ 购买EV代码签名证书（生产环境必需）
- ❌ 注册微软硬件开发者账户
- ❌ 完成Attestation/WHQL认证
- ❌ 最终发布驱动

### 编译器环境状态
- ✅ Rust/Cargo 1.100.1
- ✅ Go 1.27.4
- ✅ Python 3.10.0
- ✅ NASM 3.02
- ✅ VS 2022 VC编译链

## 建议

**当前阶段（开发测试）**：
- 使用免费测试证书（`Driver_Signing\create_test_cert.bat`）
- 开发调试完全够用

**正式发布阶段**：
- 购买EV证书 + Attestation Signing（最低成本）
- 或购买完整的WHQL认证方案

## 下一步操作

1. **如需发布**：购买EV证书（推荐Certum，约¥1150/年）
2. **如需测试**：运行 `Driver_Signing\create_test_cert.bat`

---
**文档结束**
