#!/bin/bash
# OmniGuard 构建脚本

echo "开始构建 OmniGuard ..."

# 创建目录结构
echo "创建目录结构..."
mkdir -p src/{communication,scanner,monitor,sandbox,watchdog,ui,ai,driver}
mkdir -p docs
mkdir -p build
mkdir -p tests/{unit,integration,performance}
mkdir -p config
mkdir -p install
mkdir -p logs

# 检查依赖
echo "检查依赖..."
command -v cargo >/dev/null 2>&1 || { echo "需要 Rust/Cargo" ; exit 1; }
command -v go >/dev/null 2>&1 || { echo "需要 Go" ; exit 1; }
command -v g++ >/dev/null 2>&1 || { echo "需要 g++" ; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "需要 Python3" ; exit 1; }

# 编译 Rust 模块
echo "编译 Rust 模块..."
cargo build 2>/dev/null || { echo "Rust 编译失败"; exit 1; }

# 编译 Go 模块
echo "编译 Go 模块..."
go build ./... 2>/dev/null || { echo "Go 编译失败"; exit 1; }

echo "构建完成！"
