section .text

open_file:
    push rbp
    mov rbp, rsp

    mov rdi, rax        ; open from filepath
    mov rax, 2          ; syscall open
    mov rsi, 0
    syscall

    cmp rax, 0
    jl open_error

    mov rsp, rbp
    pop rbp
    ret

close_file:
    push rbp
    mov rbp, rsp

    mov rdi, rax
    mov rax, 3        ; syscall close
    syscall

   cmp rax, 0        ; Check close return value
   jl close_error    ; Handle close error

    mov rsp, rbp
    pop rbp
    ret

open_error:
   ; Handle open error
   mov rsi, open_err_msg
   mov rdx, open_err_msg_len
   call print_error

   mov rax, 60
   mov rdi, 1          ; Exit code 1 for error
   syscall

close_error:
   ; Handle close error
   mov rsi, close_err_msg
   mov rdx, close_err_msg_len
   call print_error

   mov rax, 60
   mov rdi, 2          ; Exit code 2 for close error
   syscall

; Function to print error message to stderr
; Input: RSI = message pointer, RDX = message length
print_error:
    push rax
    push rdi
    push rsi
    push rdx

    mov rdi, 2          ; stderr file descriptor
    mov rax, 1          ; sys_write
    syscall

    pop rdx
    pop rsi
    pop rdi
    pop rax
    ret

section .data

open_err_msg: db "Error: Failed to open file", 10
open_err_msg_len equ $ - open_err_msg

close_err_msg: db "Error: Failed to close file", 10
close_err_msg_len equ $ - close_err_msg