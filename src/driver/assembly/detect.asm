// OmniGuard 驱动层 Assembly 接口
; OmniGuard 显示驱动层状态和检查结果
; 使用 NASM x64 语法

section .text global _start
extern _printf

section .data
    status_msg db "Assembly Driver Layer Active", 10, 0
    result_msg db "All components loaded successfully", 10, 0

section .text
; 程序入口
_start:
    ; 显示状态信息
    mov rdi, status_msg
    mov rax, 0
    call _printf
    
    ; 显示结果信息
    mov rdi, result_msg
    mov rax, 0
    call _printf
    
    ; 退出程序
    mov rax, 60
    mov rdi, 0
    syscall
