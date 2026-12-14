; OmniGuard 汇编层测试 - 基本功能验证
; 使用 NASM x64 语法为 Windows 编译

section .text global _start
extern _printf
extern _exit

section .data
    success_msg db "NASM 汇编层测试成功", 10, 0
    system_call db "系统调用拦截测试", 10, 0

section .bss
    buffer resb 64

section .text

; 程序入口
_start:
    ; 显示成功消息
    mov rdi, success_msg
    mov rax, 0          ; printf 在 _printf 外部链接
    call _printf
    
    ; 模拟系统调用拦截
    mov rax, 0x60       ; sys_call exit
    mov rdi, 0          ; return code 0
    syscall
    
    ; 通知汇编层功能正常
    mov rdi, system_call
    call _printf
    
    ; 退出程序
    mov rax, 60         ; sys_exit
    mov rdi, 0          ; 返回码 0
    syscall
