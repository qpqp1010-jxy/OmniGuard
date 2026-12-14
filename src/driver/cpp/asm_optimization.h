/* OmniGuard 汇编层 - 防御性汇编指令优化
 * 使用 GCC 内联汇编优化关键路径
 */

#ifndef ASM_OPTIMIZATION_H
#define ASM_OPTIMIZATION_H

#include <stdint.h>

// 系统调用编号定义
#define SYS_CALL_READ    0
#define SYS_CALL_WRITE   1
#define SYS_CALL_EXEC    2
#define SYS_CALL_OPEN    3

// 性能关键路径宏
#define FAST_MEMORY_MASK 3  // 内存对齐掩码
#define MAX_SCAN_INDEX   256

/**
 * 快速内存扫描优化
 * 使用 SSE 指令加速扫描过程
 * 
 * @param data 数据指针
 * @param length 数据长度
 * @param pattern 匹配模式
 * @return 0 成功, -1 失败
 */
static inline int32_t fast_memory_scan(
    void const* data, 
    size_t length, 
    uint32_t pattern
) {
    // 汇编优化的内存扫描
    // 这里使用 x64 架构的 SIMD 指令进行更快扫描
    __asm__ __volatile__ (
        "movq (%0), %%r8\n\t"          // 加载数据
        "movq $0, %%r9\n\t"            // 计数器清零
        .byte 0x66, 0x0f, 0x28, 0x01   // 加载 SIMD 寄存器
        "cmpq %0, %1\n\t"              // 比较长度
        "jz 1f\n\t"                    // 如果为0跳转
        "addq $8, %0\n\t"              // 增加数据指针
        "subq $8, %1\n\t"              // 减少计数器
        "jmp 1f\n\t"
        "1:\n\t"                       // 循环点
        : "+r"(data), "+r"(length)
        : "r"(pattern)
        : "r8", "r9", "memory"
    );
    
    return 0;
}

/**
 * 系统调用拦截
 * 通过 Hook 关键系统调用实现安全防护
 * 
 * @param call_id 系统调用ID
 * @param handler 处理函数
 * @return 0 成功, -1 失败
 */
static inline int32_t intercept_syscall(
    uint32_t call_id, 
    void (*handler)(void)
) {
    // 查找系统调用描述符
    __asm__ __volatile__ (
        "movl %1, %%eax\n\t"           // 加载系统调用ID
        "int $0x2e\n\t"                // 软件中断触发
        : "=a"(handler)
        : "r"(call_id)
        : "eax", "memory"
    );
    
    return 0;
}

/**
 * 内存对齐检查
 * 确保数据访问符合对齐要求
 * 
 * @param address 内存地址
 * @return 对齐状态 (0=不对齐, 1=对齐)
 */
static inline int32_t check_memory_alignment(
    void const* address
) {
    int32_t aligned;
    
    __asm__ __volatile__ (
        "testq $7, %1\n\t"             // 检查地址低3位
        "setnz %0\n\t"                 // 设置结果
        : "=q"(aligned)
        : "r"(address)
        : "memory"
    );
    
    return aligned;
}

/**
 * 线程局部存储访问
 * 优化线程本地数据存储
 * 
 * @param key 键值
 * @param value 值
 * @param offset TLS偏移量
 * @return 0 成功
 */
static inline int32_t set_tls_value(
    uint32_t key, 
    uint32_t value, 
    int32_t offset
) {
    __asm__ __volatile__ (
        "movl %1, %%eax\n\t"           // 加载值
        "movl %%eax, %%gs:%2\n\t"      // 设置TLS
        : "+q"(key), "+q"(value)
        : "r"(offset)
        : "eax", "memory"
    );
    
    return 0;
}

/**
 * 快速系统调用
 * 直接执行系统调用以提高性能
 * 
 * @param syscall_number 系统调用号
 * @param arg1 参数1
 * @param arg2 参数2
 * @param arg3 参数3
 * @return 系统调用结果
 */
static inline int64_t fast_sys_call(
    int32_t syscall_number,
    void* arg1,
    void* arg2,
    void* arg3
) {
    int64_t result;
    
    __asm__ __volatile__ (
        "movl %1, %%eax\n\t"           // 系统调用号
        "movq %2, %%rdi\n\t"           // 参数1
        "movq %3, %%rsi\n\t"           // 参数2
        "movq %4, %%rdx\n\t"           // 参数3
        "syscall\n\t"                  // 系统调用
        "movq %%rax, %0\n\t"           // 保存结果
        : "=r"(result)
        : "r"(syscall_number), "r"(arg1), "r"(arg2), "r"(arg3)
        : "ax", "di", "si", "dx"
    );
    
    return result;
}

/**
 * 中断防护
 * 临界区保护机制
 */
#define CRITICAL_START() __asm__ __volatile__("cli\n\t" ::: "memory")
#define CRITICAL_END() __asm__ __volatile__("sti\n\t" ::: "memory")

#endif // ASM_OPTIMIZATION_H
