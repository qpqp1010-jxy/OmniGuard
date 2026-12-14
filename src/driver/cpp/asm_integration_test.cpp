// OmniGuard 汇编层功能集成与测试

#include <stdio.h>
#include <stdlib.h>
#include "asm_optimization.h"

// 测试快速内存扫描
void test_fast_scan() {
    printf("=== 测试快速内存扫描 ===\n");
    
    uint32_t data[8] = {0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08};
    size_t length = 32;  // 无符号整型
    
    uint32_t pattern = 0x04;
    
    if (fast_memory_scan(data, length, pattern) == 0) {
        printf("内存扫描完成\n");
    } else {
        printf("内存扫描失败\n");
    }
}

// 测试系统调用拦截
void test_syscall_intercept() {
    printf("\n=== 测试系统调用拦截 ===\n");
    
    // 测试系统调用编号 3 (open)
    void (*handler)(void) = 0;
    if (intercept_syscall(3, handler) == 0) {
        printf("系统调用拦截成功\n");
    } else {
        printf("系统调用拦截失败\n");
    }
}

// 测试内存对齐检查
void test_memory_alignment() {
    printf("\n=== 测试内存对齐检查 ===\n");
    
    uint32_t value = 10;
    uint8_t* ptr = (uint8_t*)&value;
    
    if (check_memory_alignment(ptr) == 1) {
        printf("地址对齐\n");
    } else {
        printf("地址未对齐\n");
    }
    
    // 检查对齐的内存
    uint32_t aligned_value = 20;
    if (check_memory_alignment(&aligned_value) == 1) {
        printf("对齐内存检查通过\n");
    }
}

// 测试高速调用
void test_fast_call() {
    printf("\n=== 测试高速系统调用 ===\n");
    
    // 调用系统调用 60 (exit) 
    int64_t result = fast_sys_call(60, 0, 0, 0);
    printf("系统调用结果: %ld\n", result);
}

// 测试 TLS
void test_thread_local() {
    printf("\n=== 测试线程局部存储 ===\n");
    
    uint32_t key = 1;
    uint32_t value = 12345;
    
    if (set_tls_value(key, value, 0) == 0) {
        printf("TLS设置成功\n");
    } else {
        printf("TLS设置失败\n");
    }
}

// 测试中断保护
void test_critical_protection() {
    printf("\n=== 测试中断保护 ===\n");
    
    CRITICAL_START();
    printf("进入临界区\n");
    // 这里执行关键操作
    CRITICAL_END();
    printf("退出临界区\n");
}

// 测试性能
void benchmark_protection() {
    printf("\n=== 性能测试 ===\n");
    
    // 快速系统调用次数
    for (int i = 0; i < 10; i++) {
        fast_sys_call(0, 0, 0, 0);
    }
    
    printf("测试完成\n");
}

int main() {
    printf("=== OmniGuard 汇编层功能测试 ===\n");
    printf("目标平台: Windows 10/11 x64\n");
    
    // 执行所有测试
    test_fast_scan();
    test_syscall_intercept();
    test_memory_alignment();
    test_fast_call();
    test_thread_local();
    test_critical_protection();
    benchmark_protection();
    
    printf("\n=== 所有测试完成 ===\n");
    
    return 0;
}
