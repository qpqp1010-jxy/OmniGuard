# OmniGuard 重型安全防御引擎 - 项目文档

## 版本信息
- 项目名称：OmniGuard
- 文档版本：V1.0
- 创建日期：2026-12-13
- 目标平台：Windows 10/11 x64

---

## 项目结构

```
OmniGuard/
├── docs/                    # 项目文档
│   ├── architecture.md      # 架构设计文档
│   ├── api.md               # API 文档
│   └── development.md       # 开发规范文档
├── src/                     # 源代码
│   ├── communication/       # 通信池模块 (Rust + Go)
│   │   ├── rust/            # Rust 核心通信实现
│   │   └── go/              # Go 日志和配置管理
│   ├── scanner/             # 扫描引擎 (Rust + C++)
│   │   ├── rust/            # Rust 扫描核心
│   │   └── cpp/             # C++ 文件分析
│   ├── monitor/             # 监控Agent (Go + Python)
│   │   ├── go/              # Go 系统监控
│   │   └── python/          # Python 行为分析
│   ├── sandbox/             # 沙箱分析器 (Go + Python + Rust)
│   │   ├── go/              # Go 隔离环境
│   │   ├── python/          # Python 行为记录
│   │   └── rust/            # Rust 环境探测
│   ├── watchdog/            # 看门狗模块 (C + Rust)
│   │   ├── c/               # C 核心监控
│   │   └── rust/            # Rust 心跳检测
│   ├── ui/                  # UI界面 (Go + JavaScript + C++)
│   │   ├── go/              # Go 界面逻辑
│   │   ├── javascript/      # JS 可视化
│   │   └── cpp/             # C++ 界面组件
│   ├── ai/                  # AI分析 (Python + Java + Go)
│   │   ├── python/          # Python AI分析
│   │   ├── java/            # Java 企业服务
│   │   └── go/              # Go 协议适配
│   └── driver/              # 驱动层 (C + Assembly + Rust)
│       ├── c/               # C 内核驱动
│       ├── assembly/        # Assembly Hook
│       └── rust/            # Rust 内存保护
├── build/                   # 构建脚本
│   ├── build.sh             # Linux/macOS 构建
│   ├── build.ps1            # Windows 构建
│   └── docker/              # Docker 配置
├── tests/                   # 测试代码
│   ├── unit/                # 单元测试
│   ├── integration/         # 集成测试
│   └── performance/         # 性能测试
├── config/                  # 配置文件
│   ├── settings.yaml        # 全局设置
│   ├── security.yaml        # 安全配置
│   └── messages.yaml        # 消息协议定义
└── install/                 # 安装脚本
    ├── setup.cabal          # 安装配置
    └── uninstall.cabal      # 卸载配置
```

---

## 核心模块说明

### 1. 通信池模块 (Rust + Go)
- 作为所有组件通信的唯一枢纽
- 实现进程间管道通信
- 提供消息路由功能

### 2. 扫描引擎模块 (Rust + C++)
- 执行病毒特征码扫描
- 进行启发式分析
- 实时监控文件系统

### 3. 监控Agent模块 (Go + Python)
- 监控系统行为
- 记录事件日志
- 上报威胁信息

### 4. 沙箱分析器模块 (Go + Python + Rust)
- 独立分析工具
- 模拟系统环境
- 记录真实行为

### 5. 看门狗模块 (C + Rust)
- 监控通信池状态
- 确保系统可靠性
- 提供故障恢复

### 6. UI界面模块 (Go + JavaScript + C++)
- 提供用户交互界面
- 展示系统状态
- 接收用户指令

### 7. AI智能分析模块 (Python + Java + Go)
- 接入外部AI API进行威胁分析
- 支持图片/文本多种分析模式
- 自动协议适配（HTTP/HTTPS）

---

## 通信协议

### 消息格式
```json
{
  "type": "message",
  "id": "uuid",
  "timestamp": 1234567890,
  "source": "component_name",
  "target": "component_name",
  "data": {...},
  "checksum": "hash_value"
}
```

### 管道命名
```
\\.\pipe\OmniGuard\Communication
\\.\pipe\OmniGuard\Scanning
\\.\pipe\OmniGuard\Monitoring
\\.\pipe\OmniGuard\Watchdog
```

---

## 安装配置

### 注册表自启动
```
HKLM\Software\Microsoft\Windows\CurrentVersion\Run
键值：OmniGuardWatchdog
值：C:\Program Files\OmniGuard\watchdog.exe -auto
```

### 服务安装
```
服务名称：OmniGuardService
显示名称：OmniGuard Security Service
描述：企业级安全防御引擎核心服务
```

---

## 开发规范

### 代码规范
- 遵循Microsoft C++规范
- 遵循Go语言规范
- 遵循Rust语言规范
- 使用统一命名规则

### 测试规范
- 单元测试覆盖率≥80%
- 集成测试全覆盖
- 性能测试基准化
- 安全测试常态化

---

**文档结束**
