# OmniGuard 通信协议规范

## 概述
本文档定义了 OmniGuard 重型安全防御引擎组件间的通信协议规范。

## 管道通信
所有组件通过命名管道进行通信。

### 管道命名
```
\\.\pipe\OmniGuard\Communication  # 主通信管道
\\.\pipe\OmniGuard\Scan           # 扫描命令管道
\\.\pipe\OmniGuard\Monitor        # 监控数据管道
\\.\pipe\OmniGuard\Watchdog       # 看门狗管道
```

## 消息格式

### 基础结构
```json
{
  "version": "1.0",
  "type": "message",
  "id": "uuid",
  "timestamp": 1234567890,
  "source": "component_name",
  "target": "component_name",
  "priority": "normal",
  "data": {},
  "checksum": "hash_value",
  "encrypted": false
}
```

### 消息类型
- `command`: 控制命令
- `data`: 数据传输
- `status`: 状态报告
- `alert`: 安全警报
- `heartbeat`: 心跳检测
- `error`: 错误报告

### 优先级
- `critical`: 紧急
- `high`: 高
- `normal`: 正常
- `low`: 低

## 连接管理
1. 组件启动时建立管道连接
2. 定期发送心跳包
3. 连接断开时尝试重连（3次尝试）
4. 重连失败上报看门狗

## 数据压缩
- 使用 gzip 压缩大于 1KB 的消息
- 压缩标志位在消息头中指定

## 错误处理
- 数据传输错误时自动重传
- 重试次数：3次
- 最终失败上报 watcher

---
**文档结束**
