# OmniGuard 构建脚本

```powershell
# OmniGuard 构建脚本

Write-Host "开始构建 OmniGuard ..."

# 创建目录结构
Write-Host "创建目录结构..."
New-Item -ItemType Directory -Path "src/communication" -Force
New-Item -ItemType Directory -Path "src/scanner" -Force
New-Item -ItemType Directory -Path "src/monitor" -Force
New-Item -ItemType Directory -Path "src/sandbox" -Force
New-Item -ItemType Directory -Path "src/watchdog" -Force
New-Item -ItemType Directory -Path "src/ui" -Force
New-Item -ItemType Directory -Path "src/ai" -Force
New-Item -ItemType Directory -Path "src/driver" -Force
New-Item -ItemType Directory -Path "docs" -Force
New-Item -ItemType Directory -Path "build" -Force
New-Item -ItemType Directory -Path "tests/unit" -Force
New-Item -ItemType Directory -Path "tests/integration" -Force
New-Item -ItemType Directory -Path "tests/performance" -Force
New-Item -ItemType Directory -Path "config" -Force
New-Item -ItemType Directory -Path "install" -Force
New-Item -ItemType Directory -Path "logs" -Force

# 检查依赖
Write-Host "检查依赖..."
if (!(Get-Command cargo -ErrorAction SilentlyContinue)) {
    Write-Error "需要 Rust/Cargo"
    exit 1
}
if (!(Get-Command go -ErrorAction SilentlyContinue)) {
    Write-Error "需要 Go"
    exit 1
}
if (!(Get-Command g++ -ErrorAction SilentlyContinue)) {
    Write-Error "需要 g++"
    exit 1
}
if (!(Get-Command python3 -ErrorAction SilentlyContinue)) {
    Write-Error "需要 Python3"
    exit 1
}

# 编译 Rust 模块
Write-Host "编译 Rust 模块..."
cargo build 2>&1

# 编译 Go 模块
Write-Host "编译 Go 模块..."
go build ./... 2>&1

Write-Host "构建完成！"
```
