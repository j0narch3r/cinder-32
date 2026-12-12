; Hearth boot code and low-level entry points for CINDER-32.
; The rest of the operating system is os/kernel.tl, written in Tally.
; build.js compiles kernel.tl and this file includes the result.

.equ NSYS, 20              ; number of system calls
.equ IO_KEYS, 0xF0000

.org 0
    .word k_reset          ; 0x00 reset vector
    .word k_fault          ; 0x04 fault vector
    .word k_irq            ; 0x08 timer interrupt vector
    .word k_sys            ; 0x0C system call vector

k_reset:
    MOV  sp, 0xE0000
    CALL f_kmain
    HALT

; Timer interrupt, 60 times per second.
; It counts ticks. It also stops the running program when Esc is held.
k_irq:
    PUSH r0
    LDW  r0, [g_ticks]
    ADD  r0, 1
    STW  r0, [g_ticks]
    LDW  r0, [g_running]
    CMP  r0, 0
    JEQ  k_irq_done
    LDW  r0, [IO_KEYS]
    AND  r0, 0x80
    JEQ  k_irq_done
    MOV  r0, -1            ; exit code -1 means "stopped with Esc"
    JMP  k_kill
k_irq_done:
    POP  r0
    IRET

; CPU fault. A fault in a program ends the program. A fault in the kernel halts.
k_fault:
    LDW  r0, [g_running]
    CMP  r0, 0
    JNE  k_fault_user
    HALT
k_fault_user:
    MOV  r0, -2            ; exit code -2 means "stopped by a fault"

; End the running program with the exit code in r0.
k_kill:
    LDW  sp, [g_saved_sp]
    IEN  1
    JMP  k_exec_ret

; System call entry. SYS n puts n in r0. Arguments are in r1 to r5.
; Every handler is a Tally function with five parameters. The result is in r0.
k_sys:
    CMP  r0, NSYS
    JHS  k_sys_bad
    PUSH r1
    PUSH r2
    PUSH r3
    PUSH r4
    PUSH r5
    SHL  r0, 2
    LDW  r0, [r0+k_systab]
    CALL r0
    ADD  sp, 20
    IRET
k_sys_bad:
    MOV  r0, -1
    IRET

k_systab:
    .word f_sys_exit,  f_sys_putc,   f_sys_puts,  f_sys_putn,  f_sys_getc
    .word f_sys_keys,  f_sys_frame,  f_sys_ticks, f_sys_cls,   f_sys_pset
    .word f_sys_rect,  f_sys_text,   f_sys_num,   f_sys_tone,  f_sys_rand
    .word f_sys_srand, f_sys_locate, f_sys_color, f_sys_pget,  f_sys_blit

; exec(addr): call a loaded program. Returns its exit code.
; The kernel stack pointer is saved so that k_kill can come back here.
f_exec:
    PUSH fp
    STW  sp, [g_saved_sp]
    MOV  r0, 1
    STW  r0, [g_running]
    LDW  r0, [sp+8]
    CALL r0
k_exec_ret:
    STW  z, [g_running]
    POP  fp
    RET

; kill(code): end the running program from inside a system call.
f_kill:
    LDW  r0, [sp+4]
    JMP  k_kill

.include "kernel.tl.asm"
