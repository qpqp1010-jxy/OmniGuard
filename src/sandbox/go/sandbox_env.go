// OmniGuard 沙箱系统 Go 实现
// 实现隔离环境

package sandbox

import (
	"fmt"
	"os"
	"path/filepath"
	"runtime"
	"strings"
	"time"
)

// 沙箱环境结构
type SandboxEnv struct {
	Root   string
	IsRunning bool
	Config map[string]interface{}
}

// 创建新的沙箱环境
func NewSandboxEnv(root string) *SandboxEnv {
	return &SandboxEnv{
		Root:      root,
		IsRunning: false,
		Config:    make(map[string]interface{}),
	}
}

// 初始化沙箱
func (s *SandboxEnv) Initialize() error {
	// 创建目录结构
	dirs := []string{
		"C",
		filepath.Join("C", "Windows"),
		filepath.Join("C", "Program Files"),
		filepath.Join("C", "ProgramData"),
		filepath.Join("C", "Users"),
		"Drive_Dump",
		"Logs",
	}
	
	for _, dir := range dirs {
		path := filepath.Join(s.Root, dir)
		if err := os.MkdirAll(path, 0755); err != nil {
			return err
		}
	}
	
	s.IsRunning = true
	return nil
}

// 启动沙箱
func (s *SandboxEnv) Start() error {
	if s.IsRunning {
		return fmt.Errorf("sandbox already running")
	}
	
	if err := s.Initialize(); err != nil {
		return err
	}
	
	return nil
}

// 停止沙箱
func (s *SandboxEnv) Stop() {
	s.IsRunning = false
}

// 获取沙箱信息
func (s *SandboxEnv) GetInfo() map[string]interface{} {
	info := map[string]interface{}{
		"root": s.Root,
		"running": s.IsRunning,
		"platform": runtime.GOOS,
		"time": time.Now().Format("2006-01-02 15:04:05"),
	}
	
	return info
}

// 检查路径
func (s *SandboxEnv) CheckPath(path string) bool {
	if !strings.HasPrefix(path, s.Root) {
		return false
	}
	return true
}

// 保存日志
func (s *SandboxEnv) SaveLog(content string) error {
	if !s.IsRunning {
		return fmt.Errorf("sandbox not running")
	}
	
	log_path := filepath.Join(s.Root, "Logs", "sandbox.log")
	if err := os.WriteFile(log_path, []byte(content), 0644); err != nil {
		return err
	}
	
	return nil
}
