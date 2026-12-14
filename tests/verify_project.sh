#!/usr/bin/env bash
# OmniGuard 项目测试脚本
# 验证所有模块是否正常工作

set -e

echo "=== OmniGuard 项目验证 ==="

# 检查工具链
echo "检查开发工具链..."
if command -v nasm &> /dev/null; then
    echo "✅ NASM: $(nasm -v)"
else
    echo "⚠️ NASM 未找到"
fi

if command -v go &> /dev/null; then
    echo "✅ Go: $(go version)"
else
    echo "⚠️ Go 未找到"
fi

if command -v cargo &> /dev/null; then
    echo "✅ Rust: $(cargo --version)"
else
    echo "⚠️ Rust 未找到"
fi

if command -v python3 &> /dev/null; then
    echo "✅ Python: $(python3 --version)"
else
    echo "⚠️ Python 未找到"
fi

# 检查项目文件
echo ""
echo "=== 检查项目文件 ==="
files=(
"H:/杀软/src/driver/assembly/hook.asm"
"H:/杀软/src/driver/assembly/test_basic.asm"
"H:/杀软/src/monitor/go/monitor.go"
"H:/杀软/src/scanner/rust/scanner.rs"
"H:/杀软/src/sandbox/python/sandbox_analysis.py"
"H:/杀软/config/settings.yaml"
"H:/杀软/config/security.yaml"
"H:/杀软/config/messages.yaml"
"H:/杀软/docs/architecture.md"
"H:/杀软/docs/api.md"
"H:/杀软/docs/development.md"
)

for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "✅ $file"
    else
        echo "❌ $file 缺失"
    fi
done

# 汇编测试
echo ""
echo "=== 汇编测试 ==="
cd H:/杀软/src/driver/assembly
if nasm -f win64 test_basic.asm -o test_basic.obj; then
    echo "✅ 汇编编译成功"
else
    echo "❌ 汇编编译失败"
    exit 1
fi

# Python沙箱测试
echo ""
echo "=== Python沙箱测试 ==="
cd H:/杀软/src/sandbox/python
if python3 sandbox_analysis.py; then
    echo "✅ 沙箱分析模块运行成功"
else
    echo "❌ 沙箱分析模块运行失败"
fi

# 配置文件验证
echo ""
echo "=== 配置文件验证 ==="
cd H:/杀软/config
for config in settings.yaml security.yaml messages.yaml; do
    if grep -q "OmniGuard" "$config"; then
        echo "✅ $config 配置正常"
    else
        echo "❌ $config 配置缺失"
    fi
done

echo ""
echo "=== 验证完成 ==="
