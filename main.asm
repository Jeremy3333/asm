section .text
   global _start

_start:

   mov rax, filepath
   call open_file

   mov [opened_file], rax

   mov rax, 0                 ; syscall read
   mov rdi, [opened_file]
   mov rsi, buffer
   mov rdx, 14
   syscall

   mov rax, 1                 ; syscall zrite
   mov rdi, 1
   mov rsi, buffer
   mov rdx, 14
   syscall

   mov rax, [opened_file]        ; syscall close
   call close_file

   mov rax, 60       ; syscall exit
   mov rdi, 0        ; exit code succes
   syscall

section .data

filepath db './test', 0

section .bss

opened_file resd 1
buffer resb 14 ;define a buffer of 14 bytes

%include "src/file_manag.asm"