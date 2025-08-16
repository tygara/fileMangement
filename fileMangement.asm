section .data
  fname db "quotes.txt", 0

  q1    db "To be, or not to be, that is the question.", 10
  q1_len equ $-q1

  q2    db "A fool thinks himself to be wise, but a wise man knows himself to be a fool.", 10
  q2_len equ $-q2

  q3    db "Better three hours too soon than a minute too late.", 10
  q3_len equ $-q3

  q4    db "No legacy is so rich as honesty.", 10
  q4_len equ $-q4

section .text
  global _start

_start:
  mov eax, 5        ; sysopen
  mov ebx, fname    ; const pathname
  mov ecx, 577      ; open for write | create if missing | Truncate if present
  mov edx, 0644o    ; if created set these permissions
  int 0x80
  mov ebx, eax      ; hold file descriptor in ebx


; write q1, q2
  mov eax, 4          ; syswrite
; ebx still hold fd from earlier
  mov ecx, q1         ; address to start write
  mov edx, q1_len     ; number of bytes to write
  int 0x80
  mov eax, 4
  mov ecx, q2
  mov edx, q2_len
  int 0x80

; lseek(fd, 0, SEEK_END=2)
  mov eax, 19         ; sys_lseek
; ebx still = fd from open
  xor ecx, ecx        ; offset = 0
  mov edx, 2          ; 
  int 0x80

; append q3, q4
  mov eax, 4
  mov ecx, q3
  mov edx, q3_len
  int 0x80
  mov eax, 4
  mov ecx, q4
  mov edx, q4_len
  int 0x80

; close & exit
  mov eax, 6
  int 0x80
  mov eax, 1
  xor ebx, ebx
  int 0x80
