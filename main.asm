section .text
   global _start

_start:

   mov rax, filepath
   call open_file

   mov [opened_file], rax

   mov rax, 0                 ; syscall read
   mov rdi, [opened_file]
   mov rsi, buffer
   mov rdx, 8
   syscall

   mov rax, 1                 ; syscall read
   mov rdi, 1
   mov rsi, buffer
   mov rdx, 8
   syscall

   mov rax, 3        ; syscall close
   mov rdi, [opened_file]
   syscall

   cmp rax, 0        ; Check close return value
   jl close_error    ; Handle close error

   mov rax, 60       ; syscall exit
   mov rdi, 0        ; exit code succes
   syscall

section .data

filepath db './test', 0

section .bss

opened_file resd 1
buffer resb 8 ;define a buffer of 8 bytes

%include "src/file_manag.asm"