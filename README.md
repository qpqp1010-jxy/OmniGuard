# OmniGuard - 重型安全防御引擎

## 项目概述

OmniGuard 是一个企业级重型安全防御引擎，设计用于 Windows 10/11 平台。该项目模拟一个完整的安全防护系统，包含多语言混合架构、IPC 通信、实时监控、病毒分析等核心功能。

## 项目结构

```
OmniGuard/
├── docs/                    # 项目文档
├── src/                     # 源代码
│   ├── communication/       # 通信池模块 (Rust + Go + C++)
│   ├── scanner/             # 扫描引擎 (Rust + C++)
│   ├── monitor/             # 监控Agent (Go + Python)
│   ├── sandbox/             # 沙箱分析器 (Go + Python + Rust)
│   ├── watchdog/            # 看门狗模块 (C + Rust)
│   ├── ui/                  # UI界面 (Go + JavaScript + C++)
│   ├── ai/                  # AI分析 (Python + Java + Go)
│   └── driver/              # 驱动层 (C + Assembly + Rust)
├── config/                  # 配置文件
├── build/                   # 构建脚本
├── tests/                   # 测试代码
└── install/                 #  install/acinstall
```

## 核心特性

1. **全本地化运行**：所有数据处理在本地完成
2. **多语言混合架构**：使用 C++、Rust、Go、Python 协同工作
3. **IPC 管道通信**：组件间通过命名管道进行通信
4. **实时监控**：文件系统、进程、网络监控
5. **威胁检测**：病毒特征码扫描、启发式分析
6. **沙箱分析**：独立的病毒沙箱分析环境
7. **看门狗保护**：确保系统高可用性

## 文档说明

- `docs/architecture.md` - 架构设计文档
- `docs/api.md` - 通信协议文档
- `docs/development.md` - 开发规范文档

## 配置文件

- `config/settings.yaml` - 全局设置
- `config/security.yaml` - 安全配置
- `config/messages.yaml` - 消息协议定义

## 技术栈

- **核心引擎**: Rust, C++
- **监控层**: Go, Python
- **安全组件**: C, Assembly
- **用户界面**: Go, C++
- **AI分析**: Python, Java

## 构建要求

- Rust/Cargo
- Go/Golang
- C++ Compiler (g++)
- Python 3.8+

## 开发状态

当前项目处于 **开发框架搭建阶段**，已完成：
- 项目文档初始化
- 核心通信协议定义
- 基础模块框架代码
- 配置文件结构
- 构建脚本

## 下一步计划

1. 完善通信池功能实现
2. 实现完整的文件扫描引擎
3. 添加系统监控模块
4. 实现沙箱分析环境
5. 开发看门狗保护机制
6. 添加用户界面
7. 集成 AI 分析模块

## 许可证

Copyright © 2026 OmniGuard Project. All rights reserved.
