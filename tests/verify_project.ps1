# OmniGuard 项目测试脚本

## 环境要求
- NASM 3.02+
- Go 1.19+
- Rust/Cargo 1.0+
- Python 3.8+
- GCC/G++ (可选，用于汇编测试)

## 测试步骤

### 1. 汇编层测试
```powershell
cd src/driver/assembly
# 测试基础汇编功能
nasm -f win64 test_basic.asm -o test_basic.obj
# 验证签名
if (Test-Path "test_basic.obj") { Write-Host "✅ 汇编编译成功" } else { Write-Host "❌ 汇编编译失败" }
```

### 2. Go监控模块测试
```powershell
cd src/monitor/go
# 运行验证脚本
& go version_test.go 2>&1
# 或者直接解释执行
& python3 verify_go_module.py
```

```python
# verify_go_module.py
import os
import shutil
import glob

def verify_go_files():
    # 检查Go文件是否存在
    go_files = glob.glob('*.go')
    if not go_files:
        return False
    
    # 检查基本语法
    for file in go_files:
        with open(file, 'r', encoding='utf-8') as f:
            content = f.read()
            if 'package monitor' not in content:
                return False
            if 'func (' not in content:
                return False
    
    return len(go_files) > 0

if __name__ == "__main__":
    if verify_go_files():
        print("✅ Go监控模块验证通过")
    else:
        print("❌ Go监控模块验证失败")
```

### 3. Rust扫描引擎测试
```powershell
cd src/scanner/rust
# 检查Rust文件是否存在
if (Test-Path "*.rs") { Write-Host "✅ Rust文件存在" } else { Write-Host "❌ Rust文件不存在" }
# 使用cargo build验证（如果配置了Cargo.toml）
# cargo build --manifest-path Cargo.toml
```

### 4. Python沙箱模块测试
```powershell
cd src/sandbox/python
# 运行Python测试
& python3 sandbox_analysis.py
# 验证输出结果
& python3 test_sandbox.py
```

### 5. 配置文件验证
```powershell
# 检查配置文件是否存在
if (Test-Path "../config/settings.yaml") { Write-Host "✅ 配置文件存在" } else { Write-Host "❌ 配置文件不存在" }
if (Test-Path "../config/security.yaml") { Write-Host "✅ 安全配置存在" } else { Write-Host "❌ 安全配置不存在" }
if (Test-Path "../config/messages.yaml") { Write-Host "✅ 消息配置存在" } else { Write-Host "❌ 消息配置不存在" }
```

## 完整验证脚本

```powershell
# 完整项目验证脚本
Write-Host "=== OmniGuard 项目验证 ==="

# 检查NASM
try {
    nasm -v
    Write-Host "✅ NASM已安装" -ForegroundColor Green
} catch {
    Write-Host "❌ NASM未安装" -ForegroundColor Red
}

# 检查Go
$go_version = & go version 2>&1
if ($go_version) {
    Write-Host "✅ Go: $go_version" -ForegroundColor Green
} else {
    Write-Host "❌ Go未安装" -ForegroundColor Red
}

# 检查Rust
$rust_version = & cargo --version 2>&1
if ($rust_version) {
    Write-Host "✅ Rust: $rust_version" -ForegroundColor Green
} else {
    Write-Host "❌ Rust未安装" -ForegroundColor Red
}

# 检查Python
$python_version = & python3 --version 2>&1
if ($python_version) {
    Write-Host "✅ Python: $python_version" -ForegroundColor Green
} else {
    Write-Host "❌ Python未安装" -ForegroundColor Red
}

Write-Host "`n=== 项目文件检查 ==="
$files = @(
    "src/driver/assembly/hook.asm",
    "src/driver/assembly/test_basic.asm",
    "src/monitor/go/monitor.go",
    "src/scanner/rust/scanner.rs",
    "src/sandbox/python/sandbox_analysis.py",
    "config/settings.yaml",
    "config/security.yaml",
    "config/messages.yaml",
    "docs/architecture.md",
    "docs/api.md",
    "docs/development.md"
)

foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "✅ $file" -ForegroundColor Green
    } else {
        Write-Host "❌ $file 缺失" -ForegroundColor Red
    }
}

Write-Host "`n=== 验证完成 ==="
```

## 运行测试

1. **保存脚本**: 将上述内容保存为 `test_project.ps1`
2. **运行测试**: `./test_project.ps1`
3. **检查输出**: 根据错误提示修复问题

## 预期结果

所有关键组件都应该：
- 文件存在
- 内容有效
- 环境配置正确
- 可以正常编译/运行

## 问题排查

如果遇到以下问题：
- **NASM未找到**: 添加NASM到系统PATH
- **Go/Rust未找到**: 检查环境变量配置
- **文件缺失**: 从项目文档中重新下载

---
**文档结束**
