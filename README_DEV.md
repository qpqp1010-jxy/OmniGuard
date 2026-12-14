# OmniGuard 开发文档

## 项目概述

OmniGuard 重型安全防御引擎 - 完全开源项目

## 技术架构

- **8种语言混合架构**
- **全本地化运行**
- **IPC管道通信**
- **看门狗保护**
- **沙箱分析能力**
- **AI智能分析**

## 开发环境配置

**已安装的编译器：**
- Rust/Cargo 1.100.1 ✅
- Go 1.27.4 ✅
- Python 3.10.0 ✅
- NASM 3.02 ✅
- VS 2022 C++ ✅

## 证书说明

**开发测试：**
- 使用自签名测试证书
- 系统显示测试模式水印
- 仅用于本地开发验证

**商业发布：**
- 需购买EV代码签名证书
- 通过微软Attestation Signing
- 获得官方信任认证

## 证书文件位置

**证书目录：**
```
C:\OmniGuard\
├── cert.pfx  # 私钥 (不要上传)
└── cert.cer  # 公钥 (可公开)
```

**证书指纹：** A193EA0B170A933E7727FBF05D23E1B4D3E6078E

## 驱动签名命令

```cmd
# 使用证书签名驱动
signtool sign /fd sha256 /f C:\OmniGuard\cert.pfx /p qpqp1010.A123456 /t http://timestamp.digicert.com C:\path\to\driver.sys

# 验证驱动签名
signtool verify /pa /v C:\path\to\driver.sys
```

## 目录结构说明

```
DeepSeek Harness\
├── src/                    # 源代码
├── docs/                   # 技术文档
├── config/                 # 配置文件
├── tests/                  # 测试代码
└── build/                  # 构建脚本
```

## 下一步开发计划

1. 完成所有模块测试
2. 进行集成测试
3. 执行性能测试
4. 准备发布版本

---
**OmniGuard - 安全防御引擎**