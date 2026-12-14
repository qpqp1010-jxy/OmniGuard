# OmniGuard 驱动测试环境

## 测试环境说明

本报告为OmniGuard项目创建驱动测试环境，使用免费自签名证书方案。

## 目录结构

```
Driver_Signing\
├── certs\           # 证书目录
├── drivers\         # 驱动文件目录
├── test\            # 测试工具目录
└── docs\            # 文档目录
```

## 使用方法

运行测试脚本:

cmd
cd Driver_Signing
test\run_test_env.bat

## 注意事项

1. 需要管理员权限
2. 系统显示测试模式水印
3. 仅用于开发测试，不可发布
