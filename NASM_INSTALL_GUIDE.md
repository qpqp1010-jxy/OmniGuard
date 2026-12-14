# OmniGuard NASM 安装配置指南

## 当前状态检查

⚠️ **NASM 尚未安装到标准目录**

## 安装步骤

### 1. 选择安装类型（您的截图显示）
- **推荐**: "Install for anyone using this computer"
- 然后点击 "Next >" 继续

### 2. 选择开始菜单文件夹
- 您可以：
  - 使用默认选项 "Netwide Assembler 3.02"
  - 或者勾选 "Do not create shortcuts"（如果您不需要快捷方式）
- 点击 "Install" 开始安装

### 3. 验证安装路径
安装完成后，检查以下目录：
- 32位系统: `C:\Program Files\NASM\`
- 64位系统: `C:\Program Files (x86)\NASM\` 或 `C:\Program Files\NASM\`

### 4. 手动添加环境变量（如果未自动添加）

#### Windows 10/11 设置步骤：
1. 右键"此电脑" → "属性" → "高级系统设置"
2. 点击"环境变量"
3. 在"系统变量"中找到 `Path`，点击"编辑"
4. 添加NASM安装目录，例如：`C:\Program Files\NASM`
5. 点击"确定"保存

#### 快速添加（PowerShell）：
```powershell
# 添加NASM到系统PATH
$nasm_dir = "C:\Program Files\NASM"
$env_path = [System.Environment]::GetEnvironmentVariable("Path", "Machine")
if ($env_path -notcontains $nasm_dir) {
    [System.Environment]::SetEnvironmentVariable("Path", $env_path + ";" + $nasm_dir, "Machine")
    Write-Host "NASM路径已添加到系统PATH" -ForegroundColor Green
} else {
    Write-Host "NASM路径已在PATH中" -ForegroundColor Yellow
}
```

### 5. 验证安装

安装完成后，在PowerShell中运行：
```powershell
nasm -v
```

应该显示类似：
```
NASM version 3.02
```

## 常见问题

### 问题1：安装后找不到NASM
**解决方案**：
- 检查是否勾选了"添加到PATH"选项
- 手动添加环境变量
- 重启终端或重新打开PowerShell

### 问题2：nasm命令不存在
**解决方案**：
- 确认安装成功
- 检查环境变量配置
- 重启计算机或重新登录

### 问题3：权限问题
**解决方案**：
- 右键PowerShell，选择"以管理员身份运行"
- 确保安装时有管理员权限

## 下一步操作

1. **完成NASM安装**（根据您的截图继续安装）
2. **添加环境变量**（如果需要）
3. **验证安装**（运行 `nasm -v`）
4. **测试项目代码**（编译汇编文件）

## 安装检查表

- [ ] 选择 "Install for anyone using this computer"
- [ ] 点击 "Next >" 继续
- [ ] 完成安装向导
- [ ] 添加环境变量（如果需要）
- [ ] 验证 `nasm -v` 工作正常

---
**文档结束**
