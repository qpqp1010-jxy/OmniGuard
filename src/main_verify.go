// OmniGuard 完整项目逻辑测试
package main

import (
	"fmt"
	"os"
	"path/filepath"
	"strings"
)

// 项目验证
func verify_project() bool {
	fmt.Println("=== OmniGuard 项目验证 ===")
	
	// 检查关键文件
	files := []string{
		"src/driver/assembly/hook.asm",
		"src/monitor/go/monitor.go", 
		"src/scanner/rust/scanner.rs",
		"src/sandbox/python/sandbox_analysis.py",
		"src/driver/cpp/driver.cpp",
		"config/settings.yaml",
		"docs/architecture.md",
	}
	
	all_ok := true
	for _, file := range files {
		if _, err := os.Stat(file); err == nil {
			fmt.Printf("✅ %s\n", file)
		} else {
			fmt.Printf("❌ %s 缺失\n", file)
			all_ok = false
		}
	}
	
	return all_ok
}

// 环境检查
func check_environment() {
	fmt.Println("\n=== 开发环境检查 ===")
	
	// 检查工具
	tools := []string{"nasm", "python3", "go", "cargo"}
	for _, tool := range tools {
		if _, err := os.Stat(tool); err == nil {
			fmt.Printf("✅ %s 已安装\n", tool)
		} else {
			fmt.Printf("🔧 %s 未找到 (stdout: %v)\n", tool, err)
		}
	}
}

func main() {
	// 更改到项目根目录
	if err := os.Chdir("."); err != nil {
		fmt.Println("错误:", err)
		os.Exit(1)
	}
	
	if verify_project() {
		fmt.Println("\n✅ 项目文件完整")
	} else {
		fmt.Println("\n❌ 项目文件缺失")
		os.Exit(1)
	}
	
	check_environment()
	
	fmt.Println("\n=== 项目完成 ===")
}
