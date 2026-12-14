# OmniGuard 汇编环境验证脚本

## 环境检查清单

### 1. NASM 编译器
```powershell
nasm -v
```

### 2. GCC/MinGW 编译器
```powershell
g++ --version
```

### 3. 项目文件完整性

| 文件 | 用途 | 状态 |
|------|------|------|
| src/driver/assembly/hook.asm | NASM汇编代码 | ✅ 已创建 |
| src/driver/cpp/asm_optimization.h | 内联汇编头文件 | ✅ 已创建 |
| src/driver/cpp/asm_integration_test.cpp | 集成测试 | ✅ 已创建 |

## 编译测试

### 1. 编译NASM汇编文件
```powershell
cd src/driver/assembly
nasm -f win64 hook.asm -o hook.obj
```

### 2. 编译C++测试文件
```powershell
cd src/driver/cpp
g++ -c asm_integration_test.cpp -o test.o
g++ test.o -o test.exe
```

### 3. 运行测试
```powershell
.\test.exe
```

## 验证步骤

1. 检查NASM是否安装：`nasm -v`
2. 检查GCC是否安装：`g++ --version`
3. 编译并运行测试代码
4. 验证内联汇编功能是否正常

## 预期结果

- 如果NASM未安装，请下载安装
- 如果GCC未安装，请安装MinGW-w64
- 编译应该生成可执行文件
- 测试应该输出验证信息

## 常见问题

1. **NASM未找到**: 添加到系统环境变量PATH
2. **g++未找到**: 安装MinGW-w64并添加到PATH
3. **权限问题**: 使用管理员权限运行

---
**文档结束**
