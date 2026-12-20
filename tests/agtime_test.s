# local time: agtime_days (the usage's "Resets ..." and the day labels) takes the same zone as
# agtime_offset, on every platform: in winter and in summer
.include "rhun.inc"

.text
FN main
    PROLOGUE
    lea r12, [rip + times]
1:  mov rbx, [r12]
    test rbx, rbx
    jz 3f
    mov rdi, rbx
    call agtime_offset
    add rax, rbx
    xor edx, edx
    mov ecx, 86400
    div rcx
    mov r13, rax                # the day
    mov r14, rdx                # its second
    mov rdi, rbx
    call agtime_days
    cmp rax, r13
    jne 8f
    cmp rdx, r14
    jne 8f
    add r12, 8
    jmp 1b
3:  lea rdi, [rip + .Lok]
    mov esi, 3
    call log_write
    xor eax, eax
    EPILOGUE
8:  lea rdi, [rip + .Lfail]
    mov esi, 5
    call log_write
    mov eax, 1
    EPILOGUE

.section .rodata
.p2align 3
times: .quad 1768478400, 1784116800, 1798000000, 0
.Lok: .ascii "ok\n"
.Lfail: .ascii "FAIL\n"
