global main
extern clock_gettime
extern printf

section .text
main:
    ; Reserve two timespecs and both accumulators, with the stack aligned for calls.
    sub rsp, 56
    mov edi, 1                      ; CLOCK_MONOTONIC
    mov rsi, rsp
    call clock_gettime wrt ..plt
    test eax, eax
    jnz .clock_failed

    mov ecx, 100000000
    mov r9, 1000000000000
    xor eax, eax
    xor edx, edx
    xor r8d, r8d
.sum:
    inc rax
    add rdx, rax
    cmp rdx, r9
    jb .next
    sub rdx, r9
    add r8, r9
.next:
    dec ecx
    jnz .sum
    mov [rsp + 32], rdx
    mov [rsp + 40], r8

    mov edi, 1
    lea rsi, [rsp + 16]
    call clock_gettime wrt ..plt
    test eax, eax
    jnz .clock_failed

    mov rax, [rsp + 16]
    sub rax, [rsp]
    cvtsi2sd xmm0, rax
    mov rax, [rsp + 24]
    sub rax, [rsp + 8]
    cvtsi2sd xmm1, rax
    divsd xmm1, [rel nanoseconds_per_second]
    addsd xmm0, xmm1

    lea rdi, [rel format]
    mov rsi, [rsp + 32]
    add rsi, [rsp + 40]
    mov eax, 1                      ; One vector argument for printf.
    call printf wrt ..plt
    xor eax, eax
    add rsp, 56
    ret

.clock_failed:
    mov eax, 1
    add rsp, 56
    ret

section .rodata
    format db "==========================", 10, "assembly", 10, "%ld", 10, "%.9f", 10, 0
    nanoseconds_per_second dq 1000000000.0

section .note.GNU-stack noalloc noexec nowrite progbits
