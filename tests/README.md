// OmniGuard 测试配置文件

## 测试结构
```
tests/
├── unit/            # 单元测试
│   ├── communication/
│   ├── scanner/
│   ├── monitor/
│   ├── sandbox/
│   ├── watchdog/
│   ├── ui/
│   ├── ai/
│   └── driver/
├── integration/     # 集成测试
│   └── system/
└── performance/     # 性能测试
    └── benchmark/
```

## 测试配置
```yaml
test_config:
  coverage_target: "80%"
  timeout: "30s"
  max_parallel: 4
  log_level: "info"
  
test_categories:
  unit:
    - "communication"
    - "scanner"
    - "monitor"
    - "sandbox"
    - "watchdog"
    - "ui"
    - "ai"
    - "driver"
  integration:
    - "system"
    - "security"
    - "performance"
```

## 运行方式
- 单元测试：运行所有模块的独立测试
- 集成测试：运行模块间的联动测试
- 性能测试：运行基准测试和压力测试
