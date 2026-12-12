.org 262144
    JMP f_main
f_exit:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+8]
    SYS 0
    MOV r0, z
L0:
    MOV sp, fp
    POP fp
    RET
f_putc:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+8]
    SYS 1
    JMP L1
    MOV r0, z
L1:
    MOV sp, fp
    POP fp
    RET
f_puts:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+8]
    SYS 2
    JMP L2
    MOV r0, z
L2:
    MOV sp, fp
    POP fp
    RET
f_putn:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+8]
    SYS 3
    JMP L3
    MOV r0, z
L3:
    MOV sp, fp
    POP fp
    RET
f_getc:
    PUSH fp
    MOV fp, sp
; no locals
    SYS 4
    JMP L4
    MOV r0, z
L4:
    MOV sp, fp
    POP fp
    RET
f_keys:
    PUSH fp
    MOV fp, sp
; no locals
    SYS 5
    JMP L5
    MOV r0, z
L5:
    MOV sp, fp
    POP fp
    RET
f_frame:
    PUSH fp
    MOV fp, sp
; no locals
    SYS 6
    JMP L6
    MOV r0, z
L6:
    MOV sp, fp
    POP fp
    RET
f_ticks:
    PUSH fp
    MOV fp, sp
; no locals
    SYS 7
    JMP L7
    MOV r0, z
L7:
    MOV sp, fp
    POP fp
    RET
f_cls:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+8]
    SYS 8
    JMP L8
    MOV r0, z
L8:
    MOV sp, fp
    POP fp
    RET
f_pset:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+16]
    LDW r2, [fp+12]
    LDW r3, [fp+8]
    SYS 9
    JMP L9
    MOV r0, z
L9:
    MOV sp, fp
    POP fp
    RET
f_rect:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+24]
    LDW r2, [fp+20]
    LDW r3, [fp+16]
    LDW r4, [fp+12]
    LDW r5, [fp+8]
    SYS 10
    JMP L10
    MOV r0, z
L10:
    MOV sp, fp
    POP fp
    RET
f_text:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+20]
    LDW r2, [fp+16]
    LDW r3, [fp+12]
    LDW r4, [fp+8]
    SYS 11
    JMP L11
    MOV r0, z
L11:
    MOV sp, fp
    POP fp
    RET
f_num:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+20]
    LDW r2, [fp+16]
    LDW r3, [fp+12]
    LDW r4, [fp+8]
    SYS 12
    JMP L12
    MOV r0, z
L12:
    MOV sp, fp
    POP fp
    RET
f_tone:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+12]
    LDW r2, [fp+8]
    SYS 13
    JMP L13
    MOV r0, z
L13:
    MOV sp, fp
    POP fp
    RET
f_rand:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+8]
    SYS 14
    JMP L14
    MOV r0, z
L14:
    MOV sp, fp
    POP fp
    RET
f_srand:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+8]
    SYS 15
    JMP L15
    MOV r0, z
L15:
    MOV sp, fp
    POP fp
    RET
f_locate:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+12]
    LDW r2, [fp+8]
    SYS 16
    JMP L16
    MOV r0, z
L16:
    MOV sp, fp
    POP fp
    RET
f_color:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+12]
    LDW r2, [fp+8]
    SYS 17
    JMP L17
    MOV r0, z
L17:
    MOV sp, fp
    POP fp
    RET
f_pget:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+12]
    LDW r2, [fp+8]
    SYS 18
    JMP L18
    MOV r0, z
L18:
    MOV sp, fp
    POP fp
    RET
f_blit:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r1, [fp+24]
    LDW r2, [fp+20]
    LDW r3, [fp+16]
    LDW r4, [fp+12]
    LDW r5, [fp+8]
    SYS 19
    JMP L19
    MOV r0, z
L19:
    MOV sp, fp
    POP fp
    RET
f_abs:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    CMP r0, 0
    JGE L21
    LDW r0, [fp+8]
    NEG r0, r0
    JMP L20
L21:
    LDW r0, [fp+8]
    JMP L20
    MOV r0, z
L20:
    MOV sp, fp
    POP fp
    RET
f_min:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+12]
    LDW r1, [fp+8]
    CMP r0, r1
    JGE L23
    LDW r0, [fp+12]
    JMP L22
L23:
    LDW r0, [fp+8]
    JMP L22
    MOV r0, z
L22:
    MOV sp, fp
    POP fp
    RET
f_max:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+12]
    LDW r1, [fp+8]
    CMP r0, r1
    JLE L25
    LDW r0, [fp+12]
    JMP L24
L25:
    LDW r0, [fp+8]
    JMP L24
    MOV r0, z
L24:
    MOV sp, fp
    POP fp
    RET
f_strlen:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    MOV r0, z
    STW r0, [fp-4]
L27:
    LDW r0, [fp+8]
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JEQ L28
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L27
L28:
    LDW r0, [fp-4]
    JMP L26
    MOV r0, z
L26:
    MOV sp, fp
    POP fp
    RET
f_strcmp:
    PUSH fp
    MOV fp, sp
; no locals
L30:
    LDW r0, [fp+12]
    LDB r0, [r0]
    CMP r0, 0
    JEQ L31
    LDW r0, [fp+12]
    LDB r0, [r0]
    PUSH r0
    LDW r0, [fp+8]
    LDB r0, [r0]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L31
    LDW r0, [fp+12]
    ADD r0, 1
    STW r0, [fp+12]
    LDW r0, [fp+8]
    ADD r0, 1
    STW r0, [fp+8]
    JMP L30
L31:
    LDW r0, [fp+12]
    LDB r0, [r0]
    PUSH r0
    LDW r0, [fp+8]
    LDB r0, [r0]
    MOV r1, r0
    POP r0
    SUB r0, r1
    JMP L29
    MOV r0, z
L29:
    MOV sp, fp
    POP fp
    RET
f_pause:
    PUSH fp
    MOV fp, sp
; no locals
L33:
    LDW r0, [fp+8]
    CMP r0, 0
    JLE L34
    CALL f_frame
    LDW r0, [fp+8]
    SUB r0, 1
    STW r0, [fp+8]
    JMP L33
L34:
    MOV r0, z
L32:
    MOV sp, fp
    POP fp
    RET
f_slot_dist:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_slot_dx]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    JMP L35
    MOV r0, z
L35:
    MOV sp, fp
    POP fp
    RET
f_weigh:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    MOV r0, z
    STW r0, [g_left_total]
    MOV r0, z
    STW r0, [g_right_total]
    MOV r0, z
    STW r0, [fp-4]
L37:
    LDW r0, [fp-4]
    CMP r0, 4
    JGE L39
    LDW r0, [g_left_total]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_slot_w]
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    CALL f_slot_dist
    ADD sp, 4
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_left_total]
L38:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L37
L39:
    MOV r0, 4
    STW r0, [fp-4]
L40:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L42
    LDW r0, [g_right_total]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_slot_w]
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    CALL f_slot_dist
    ADD sp, 4
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_right_total]
L41:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L40
L42:
    LDW r0, [g_right_total]
    LDW r1, [g_left_total]
    SUB r0, r1
    STW r0, [fp-8]
    MOV r0, z
    STW r0, [g_tilt]
    LDW r0, [fp-8]
    CMP r0, 0
    JLE L43
    MOV r0, 1
    STW r0, [g_tilt]
L43:
    LDW r0, [fp-8]
    CMP r0, 6
    JLE L44
    MOV r0, 2
    STW r0, [g_tilt]
L44:
    LDW r0, [fp-8]
    CMP r0, 0
    JGE L45
    MOV r0, -1
    STW r0, [g_tilt]
L45:
    LDW r0, [fp-8]
    CMP r0, -6
    JGE L46
    MOV r0, -2
    STW r0, [g_tilt]
L46:
    MOV r0, z
L36:
    MOV sp, fp
    POP fp
    RET
f_make_level:
    PUSH fp
    MOV fp, sp
    SUB sp, 60
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    MOV r0, 2
    LDW r1, [g_level]
    ADD r0, r1
    PUSH r0
    PUSH 6
    CALL f_min
    ADD sp, 8
    STW r0, [g_ncrates]
    MOV r0, 1
    STW r0, [fp-48]
    LDW r0, [g_level]
    CMP r0, 6
    JLE L48
    PUSH 5
    MOV r0, 1
    PUSH r0
    LDW r0, [g_level]
    SUB r0, 6
    DIV r0, 2
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    CALL f_min
    ADD sp, 8
    STW r0, [fp-48]
L48:
    PUSH 9
    MOV r0, 4
    PUSH r0
    LDW r0, [g_level]
    DIV r0, 2
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    CALL f_min
    ADD sp, 8
    STW r0, [fp-52]
L49:
    MOV r0, z
    STW r0, [fp-4]
L51:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L53
    LDW r0, [fp-4]
    SHL r0, 2
    ADD r0, fp
    LDW r2, [fp-4]
    STW r2, [r0-44]
L52:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L51
L53:
    MOV r0, 7
    STW r0, [fp-4]
L54:
    LDW r0, [fp-4]
    CMP r0, 0
    JLE L56
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    CALL f_rand
    ADD sp, 4
    STW r0, [fp-8]
    LDW r0, [fp-4]
    SHL r0, 2
    ADD r0, fp
    LDW r0, [r0-44]
    STW r0, [fp-12]
    LDW r0, [fp-8]
    SHL r0, 2
    ADD r0, fp
    LDW r0, [r0-44]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    ADD r0, fp
    POP r2
    STW r2, [r0-44]
    LDW r0, [fp-8]
    SHL r0, 2
    ADD r0, fp
    LDW r2, [fp-12]
    STW r2, [r0-44]
L55:
    LDW r0, [fp-4]
    SUB r0, 1
    STW r0, [fp-4]
    JMP L54
L56:
    MOV r0, z
    STW r0, [fp-56]
    MOV r0, z
    STW r0, [fp-60]
    MOV r0, z
    STW r0, [fp-4]
L57:
    LDW r0, [fp-4]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JGE L59
    LDW r0, [fp-48]
    PUSH r0
    LDW r0, [fp-52]
    LDW r1, [fp-48]
    SUB r0, r1
    ADD r0, 1
    PUSH r0
    CALL f_rand
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_crate_w]
    LDW r0, [fp-4]
    SHL r0, 2
    ADD r0, fp
    LDW r0, [r0-44]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_sol_slot]
    LDW r0, [fp-4]
    SHL r0, 2
    ADD r0, fp
    LDW r0, [r0-44]
    CMP r0, 4
    JGE L60
    LDW r0, [fp-56]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_crate_w]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    ADD r0, fp
    LDW r0, [r0-44]
    PUSH r0
    CALL f_slot_dist
    ADD sp, 4
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-56]
    JMP L61
L60:
    LDW r0, [fp-60]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_crate_w]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    ADD r0, fp
    LDW r0, [r0-44]
    PUSH r0
    CALL f_slot_dist
    ADD sp, 4
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-60]
L61:
L58:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L57
L59:
    LDW r0, [fp-56]
    LDW r1, [fp-60]
    CMP r0, r1
    JNE L62
    JMP L50
L62:
    JMP L49
L50:
    MOV r0, z
L47:
    MOV sp, fp
    POP fp
    RET
f_clear_beam:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-4]
L64:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L66
    LDW r0, [fp-4]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_slot_w]
L65:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L64
L66:
    MOV r0, z
    STW r0, [g_placed]
    CALL f_weigh
    MOV r0, z
L63:
    MOV sp, fp
    POP fp
    RET
f_beam_y:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 96
    PUSH r0
    LDW r0, [g_tilt]
    PUSH r0
    LDW r0, [fp+8]
    SUB r0, 120
    MOV r1, r0
    POP r0
    MUL r0, r1
    DIV r0, 16
    MOV r1, r0
    POP r0
    ADD r0, r1
    JMP L67
    MOV r0, z
L67:
    MOV sp, fp
    POP fp
    RET
f_slot_x:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 120
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_slot_dx]
    MUL r0, 24
    MOV r1, r0
    POP r0
    ADD r0, r1
    JMP L68
    MOV r0, z
L68:
    MOV sp, fp
    POP fp
    RET
f_draw_crate:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+32]
    PUSH r0
    LDW r0, [fp+28]
    PUSH r0
    LDW r0, [fp+24]
    PUSH r0
    LDW r0, [fp+24]
    PUSH r0
    LDW r0, [fp+12]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+32]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+28]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+24]
    SUB r0, 2
    PUSH r0
    LDW r0, [fp+24]
    SUB r0, 2
    PUSH r0
    LDW r0, [fp+16]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+32]
    PUSH r0
    LDW r0, [fp+24]
    DIV r0, 2
    MOV r1, r0
    POP r0
    ADD r0, r1
    SUB r0, 2
    PUSH r0
    LDW r0, [fp+28]
    PUSH r0
    LDW r0, [fp+24]
    DIV r0, 2
    MOV r1, r0
    POP r0
    ADD r0, r1
    SUB r0, 3
    PUSH r0
    LDW r0, [fp+20]
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    CALL f_num
    ADD sp, 16
    MOV r0, z
L69:
    MOV sp, fp
    POP fp
    RET
f_draw_cursor:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    LDW r0, [g_cursor]
    PUSH r0
    CALL f_slot_x
    ADD sp, 4
    STW r0, [fp-8]
    MOV r0, 9
    STW r0, [fp-12]
    PUSH 0
    PUSH 32
    PUSH 240
    PUSH 18
    PUSH 1
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_state]
    CMP r0, 1
    JEQ L71
    MOV r0, z
    JMP L70
L71:
    LDW r0, [g_cursor]
    SHL r0, 2
    LDW r0, [r0+g_slot_w]
    CMP r0, 0
    JEQ L72
    MOV r0, 6
    STW r0, [fp-12]
L72:
    LDW r0, [g_placed]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JGE L73
    LDW r0, [fp-8]
    SUB r0, 2
    PUSH r0
    PUSH 32
    LDW r0, [g_placed]
    SHL r0, 2
    LDW r0, [r0+g_crate_w]
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    CALL f_num
    ADD sp, 16
L73:
    MOV r0, z
    STW r0, [fp-4]
L74:
    LDW r0, [fp-4]
    CMP r0, 5
    JGE L76
    LDW r0, [fp-8]
    SUB r0, 4
    LDW r1, [fp-4]
    ADD r0, r1
    PUSH r0
    MOV r0, 43
    LDW r1, [fp-4]
    ADD r0, r1
    PUSH r0
    MOV r0, 9
    PUSH r0
    MOV r0, 2
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    SUB r0, r1
    PUSH r0
    PUSH 1
    LDW r0, [fp-12]
    PUSH r0
    CALL f_rect
    ADD sp, 20
L75:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L74
L76:
    MOV r0, z
L70:
    MOV sp, fp
    POP fp
    RET
f_draw_queue:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 8
    PUSH 15
    MOV r0, S0
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    MOV r0, z
    STW r0, [fp-4]
L78:
    LDW r0, [fp-4]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JGE L80
    LDW r0, [fp-4]
    LDW r1, [g_placed]
    CMP r0, r1
    JGE L81
    MOV r0, 48
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 18
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 12
    PUSH 14
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_crate_w]
    PUSH r0
    PUSH 5
    PUSH 5
    PUSH 6
    CALL f_draw_crate
    ADD sp, 28
    JMP L82
L81:
    LDW r0, [fp-4]
    LDW r1, [g_placed]
    CMP r0, r1
    JNE L83
    MOV r0, 48
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 18
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 12
    PUSH 14
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_crate_w]
    PUSH r0
    PUSH 8
    PUSH 9
    PUSH 0
    CALL f_draw_crate
    ADD sp, 28
    JMP L84
L83:
    MOV r0, 48
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 18
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 12
    PUSH 14
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_crate_w]
    PUSH r0
    PUSH 8
    PUSH 4
    PUSH 0
    CALL f_draw_crate
    ADD sp, 28
L84:
L82:
L79:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L78
L80:
    MOV r0, z
L77:
    MOV sp, fp
    POP fp
    RET
f_draw_beam:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, 12
    STW r0, [fp-4]
L86:
    LDW r0, [fp-4]
    CMP r0, 228
    JGE L88
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-4]
    ADD r0, 2
    PUSH r0
    CALL f_beam_y
    ADD sp, 4
    PUSH r0
    PUSH 4
    PUSH 4
    PUSH 14
    CALL f_rect
    ADD sp, 20
L87:
    LDW r0, [fp-4]
    ADD r0, 4
    STW r0, [fp-4]
    JMP L86
L88:
    MOV r0, z
    STW r0, [fp-8]
L89:
    LDW r0, [fp-8]
    CMP r0, 16
    JGE L91
    MOV r0, 120
    PUSH r0
    LDW r0, [fp-8]
    DIV r0, 2
    MOV r1, r0
    POP r0
    SUB r0, r1
    SUB r0, 1
    PUSH r0
    MOV r0, 100
    LDW r1, [fp-8]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 2
    PUSH r0
    PUSH 1
    PUSH 6
    CALL f_rect
    ADD sp, 20
L90:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L89
L91:
    PUSH 0
    PUSH 116
    PUSH 240
    PUSH 2
    PUSH 3
    CALL f_rect
    ADD sp, 20
    MOV r0, z
    STW r0, [fp-8]
L92:
    LDW r0, [fp-8]
    CMP r0, 8
    JGE L94
    LDW r0, [fp-8]
    PUSH r0
    CALL f_slot_x
    ADD sp, 4
    STW r0, [fp-4]
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_slot_w]
    CMP r0, 0
    JEQ L95
    LDW r0, [fp-4]
    SUB r0, 9
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    CALL f_beam_y
    ADD sp, 4
    SUB r0, 18
    PUSH r0
    PUSH 18
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_slot_w]
    PUSH r0
    PUSH 8
    PUSH 4
    PUSH 0
    CALL f_draw_crate
    ADD sp, 28
    JMP L96
L95:
    LDW r0, [fp-4]
    SUB r0, 1
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    CALL f_beam_y
    ADD sp, 4
    SUB r0, 2
    PUSH r0
    PUSH 2
    PUSH 2
    PUSH 6
    CALL f_rect
    ADD sp, 20
L96:
    LDW r0, [fp-4]
    SUB r0, 2
    PUSH r0
    PUSH 120
    LDW r0, [fp-8]
    PUSH r0
    CALL f_slot_dist
    ADD sp, 4
    PUSH r0
    PUSH 12
    CALL f_num
    ADD sp, 16
L93:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L92
L94:
    MOV r0, z
L85:
    MOV sp, fp
    POP fp
    RET
f_draw_all:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 1
    CALL f_cls
    ADD sp, 4
    PUSH 8
    PUSH 2
    MOV r0, S1
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 2
    LDW r0, [g_level]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    PUSH 84
    PUSH 2
    MOV r0, S2
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 2
    LDW r0, [g_score]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    PUSH 174
    PUSH 2
    MOV r0, S3
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 2
    LDW r0, [g_undos]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    CALL f_draw_queue
    CALL f_draw_cursor
    CALL f_draw_beam
    PUSH 8
    PUSH 130
    MOV r0, S4
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 130
    LDW r0, [g_left_total]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    PUSH 180
    PUSH 130
    MOV r0, S5
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 130
    LDW r0, [g_right_total]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    LDW r0, [g_left_total]
    LDW r1, [g_right_total]
    CMP r0, r1
    JLE L98
    PUSH 117
    PUSH 130
    MOV r0, S6
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    JMP L99
L98:
    LDW r0, [g_left_total]
    LDW r1, [g_right_total]
    CMP r0, r1
    JGE L100
    PUSH 117
    PUSH 130
    MOV r0, S7
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    JMP L101
L100:
    PUSH 117
    PUSH 130
    MOV r0, S8
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
L101:
L99:
    LDW r0, [g_state]
    CMP r0, 2
    JNE L102
    PUSH 8
    PUSH 141
    MOV r0, S9
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 141
    LDW r0, [g_gained]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 141
    MOV r0, S10
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    PUSH 8
    PUSH 151
    MOV r0, S11
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    JMP L103
L102:
    LDW r0, [g_placed]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JNE L104
    PUSH 8
    PUSH 141
    MOV r0, S12
    PUSH r0
    PUSH 13
    CALL f_text
    ADD sp, 16
    PUSH 8
    PUSH 151
    MOV r0, S13
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    JMP L105
L104:
    PUSH 8
    PUSH 141
    MOV r0, S14
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 8
    PUSH 151
    MOV r0, S15
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
L105:
L103:
    MOV r0, z
L97:
    MOV sp, fp
    POP fp
    RET
f_draw_title:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 1
    CALL f_cls
    ADD sp, 4
    PUSH 87
    PUSH 10
    MOV r0, S16
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 60
    PUSH 30
    PUSH 120
    PUSH 3
    PUSH 14
    CALL f_rect
    ADD sp, 20
    MOV r0, z
    STW r0, [fp-4]
L107:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L109
    MOV r0, 120
    PUSH r0
    LDW r0, [fp-4]
    DIV r0, 2
    MOV r1, r0
    POP r0
    SUB r0, r1
    SUB r0, 1
    PUSH r0
    MOV r0, 33
    LDW r1, [fp-4]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-4]
    ADD r0, 2
    PUSH r0
    PUSH 1
    PUSH 6
    CALL f_rect
    ADD sp, 20
L108:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L107
L109:
    PUSH 66
    PUSH 18
    PUSH 12
    PUSH 2
    PUSH 8
    PUSH 4
    PUSH 0
    CALL f_draw_crate
    ADD sp, 28
    PUSH 138
    PUSH 18
    PUSH 12
    PUSH 6
    PUSH 8
    PUSH 4
    PUSH 0
    CALL f_draw_crate
    ADD sp, 28
    PUSH 6
    PUSH 50
    MOV r0, S17
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 61
    MOV r0, S18
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 72
    MOV r0, S19
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 83
    MOV r0, S20
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 94
    MOV r0, S21
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 105
    MOV r0, S22
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 130
    MOV r0, S23
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 141
    MOV r0, S24
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
L106:
    MOV sp, fp
    POP fp
    RET
f_start_level:
    PUSH fp
    MOV fp, sp
; no locals
    CALL f_make_level
    MOV r0, z
    STW r0, [g_undos]
    MOV r0, 3
    STW r0, [g_cursor]
    CALL f_clear_beam
    MOV r0, 1
    STW r0, [g_state]
    CALL f_draw_all
    MOV r0, z
L110:
    MOV sp, fp
    POP fp
    RET
f_place_crate:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_placed]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JLT L112
    MOV r0, z
    JMP L111
L112:
    LDW r0, [g_cursor]
    SHL r0, 2
    LDW r0, [r0+g_slot_w]
    CMP r0, 0
    JEQ L113
    PUSH 180
    PUSH 60
    CALL f_tone
    ADD sp, 8
    MOV r0, z
    JMP L111
L113:
    LDW r0, [g_placed]
    SHL r0, 2
    LDW r0, [r0+g_crate_w]
    PUSH r0
    LDW r0, [g_cursor]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_slot_w]
    LDW r0, [g_placed]
    SHL r0, 2
    LDW r2, [g_cursor]
    STW r2, [r0+g_put_slot]
    LDW r0, [g_placed]
    ADD r0, 1
    STW r0, [g_placed]
    CALL f_weigh
    LDW r0, [g_placed]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JNE L114
    LDW r0, [g_left_total]
    LDW r1, [g_right_total]
    CMP r0, r1
    JNE L115
    PUSH 1
    MOV r0, 10
    LDW r1, [g_level]
    MUL r0, r1
    LDW r1, [g_undos]
    SUB r0, r1
    PUSH r0
    CALL f_max
    ADD sp, 8
    STW r0, [g_gained]
    LDW r0, [g_score]
    LDW r1, [g_gained]
    ADD r0, r1
    STW r0, [g_score]
    LDW r0, [g_solved]
    ADD r0, 1
    STW r0, [g_solved]
    MOV r0, 2
    STW r0, [g_state]
    MOV r0, z
    STW r0, [g_tune_at]
    MOV r0, z
    STW r0, [g_tune_wait]
    JMP L116
L115:
    PUSH 110
    PUSH 400
    CALL f_tone
    ADD sp, 8
L116:
    JMP L117
L114:
    PUSH 440
    PUSH 30
    CALL f_tone
    ADD sp, 8
L117:
    CALL f_draw_all
    MOV r0, z
L111:
    MOV sp, fp
    POP fp
    RET
f_take_back:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_placed]
    CMP r0, 0
    JNE L119
    MOV r0, z
    JMP L118
L119:
    LDW r0, [g_placed]
    SUB r0, 1
    STW r0, [g_placed]
    LDW r0, [g_placed]
    SHL r0, 2
    LDW r0, [r0+g_put_slot]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_slot_w]
    LDW r0, [g_undos]
    ADD r0, 1
    STW r0, [g_undos]
    CALL f_weigh
    PUSH 330
    PUSH 30
    CALL f_tone
    ADD sp, 8
    CALL f_draw_all
    MOV r0, z
L118:
    MOV sp, fp
    POP fp
    RET
f_play_tune:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_tune_at]
    CMP r0, 0
    JGE L121
    MOV r0, z
    JMP L120
L121:
    LDW r0, [g_tune_wait]
    CMP r0, 0
    JLE L122
    LDW r0, [g_tune_wait]
    SUB r0, 1
    STW r0, [g_tune_wait]
    MOV r0, z
    JMP L120
L122:
    LDW r0, [g_tune_at]
    SHL r0, 2
    LDW r0, [r0+g_tune]
    PUSH r0
    PUSH 110
    CALL f_tone
    ADD sp, 8
    LDW r0, [g_tune_at]
    ADD r0, 1
    STW r0, [g_tune_at]
    MOV r0, 7
    STW r0, [g_tune_wait]
    LDW r0, [g_tune_at]
    CMP r0, 4
    JLT L123
    MOV r0, -1
    STW r0, [g_tune_at]
L123:
    MOV r0, z
L120:
    MOV sp, fp
    POP fp
    RET
f_main:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    MOV r0, -1
    STW r0, [g_tune_at]
    CALL f_draw_title
    CALL f_keys
    STW r0, [g_prev_keys]
L125:
    CALL f_frame
L127:
    CALL f_getc
    CMP r0, 0
    JEQ L128
    JMP L127
L128:
    CALL f_keys
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [g_prev_keys]
    NOT r0, r0
    MOV r1, r0
    POP r0
    AND r0, r1
    STW r0, [fp-8]
    LDW r0, [fp-4]
    STW r0, [g_prev_keys]
    CALL f_play_tune
    LDW r0, [g_state]
    CMP r0, 0
    JNE L129
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L130
    MOV r0, z
    JMP L124
L130:
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L131
    PUSH 32768
    CALL f_rand
    ADD sp, 4
    MUL r0, 32768
    PUSH r0
    CALL f_ticks
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    CALL f_srand
    ADD sp, 4
    MOV r0, 1
    STW r0, [g_level]
    MOV r0, z
    STW r0, [g_score]
    MOV r0, z
    STW r0, [g_solved]
    CALL f_start_level
L131:
    JMP L132
L129:
    LDW r0, [g_state]
    CMP r0, 1
    JNE L133
    LDW r0, [fp-8]
    AND r0, 4
    CMP r0, 0
    JEQ L134
    LDW r0, [g_cursor]
    ADD r0, 7
    MOD r0, 8
    STW r0, [g_cursor]
    CALL f_draw_cursor
L134:
    LDW r0, [fp-8]
    AND r0, 8
    CMP r0, 0
    JEQ L135
    LDW r0, [g_cursor]
    ADD r0, 1
    MOD r0, 8
    STW r0, [g_cursor]
    CALL f_draw_cursor
L135:
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L136
    CALL f_place_crate
    JMP L137
L136:
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L138
    CALL f_take_back
    JMP L139
L138:
    LDW r0, [fp-8]
    AND r0, 64
    CMP r0, 0
    JEQ L140
    LDW r0, [g_placed]
    CMP r0, 0
    JLE L141
    LDW r0, [g_undos]
    LDW r1, [g_placed]
    ADD r0, r1
    STW r0, [g_undos]
    CALL f_clear_beam
    CALL f_draw_all
L141:
L140:
L139:
L137:
    JMP L142
L133:
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L143
    MOV r0, z
    JMP L124
L143:
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L144
    LDW r0, [g_level]
    ADD r0, 1
    STW r0, [g_level]
    CALL f_start_level
L144:
L142:
L132:
    JMP L125
L126:
    MOV r0, z
L124:
    MOV sp, fp
    POP fp
    RET
.align 4
g_score:
    .zero 4
g_level:
    .word 1
g_state:
    .zero 4
g_solved:
    .zero 4
g_placed:
    .zero 4
g_ncrates:
    .zero 4
g_cursor:
    .zero 4
g_crate_w:
    .zero 24
g_slot_w:
    .zero 32
g_sol_slot:
    .zero 24
g_undos:
    .zero 4
g_left_total:
    .zero 4
g_right_total:
    .zero 4
g_put_slot:
    .zero 24
g_slot_dx:
    .word -4, -3, -2, -1, 1, 2, 3, 4
g_tilt:
    .zero 4
g_gained:
    .zero 4
g_prev_keys:
    .zero 4
g_tune_at:
    .zero 4
g_tune_wait:
    .zero 4
g_tune:
    .word 523, 659, 784, 1047
S0:
    .byte 81, 85, 69, 85, 69, 0
S1:
    .byte 76, 69, 86, 69, 76, 32, 0
S2:
    .byte 83, 67, 79, 82, 69, 32, 0
S3:
    .byte 85, 78, 68, 79, 32, 0
S4:
    .byte 76, 69, 70, 84, 32, 0
S5:
    .byte 82, 73, 71, 72, 84, 32, 0
S6:
    .byte 62, 0
S7:
    .byte 60, 0
S8:
    .byte 61, 0
S9:
    .byte 84, 104, 101, 32, 98, 101, 97, 109, 32, 98, 97, 108, 97, 110, 99, 101, 115, 46, 32, 89, 111, 117, 32, 103, 101, 116, 32, 0
S10:
    .byte 32, 112, 111, 105, 110, 116, 115, 46, 0
S11:
    .byte 90, 32, 110, 101, 120, 116, 32, 108, 101, 118, 101, 108, 32, 32, 32, 88, 32, 113, 117, 105, 116, 0
S12:
    .byte 84, 104, 101, 32, 98, 101, 97, 109, 32, 100, 111, 101, 115, 32, 110, 111, 116, 32, 98, 97, 108, 97, 110, 99, 101, 46, 0
S13:
    .byte 88, 32, 116, 97, 107, 101, 115, 32, 97, 32, 99, 114, 97, 116, 101, 32, 98, 97, 99, 107, 46, 0
S14:
    .byte 87, 101, 105, 103, 104, 116, 32, 120, 32, 100, 105, 115, 116, 97, 110, 99, 101, 32, 109, 117, 115, 116, 32, 109, 97, 116, 99, 104, 46, 0
S15:
    .byte 90, 32, 112, 108, 97, 99, 101, 32, 32, 88, 32, 116, 97, 107, 101, 32, 98, 97, 99, 107, 32, 32, 69, 110, 116, 101, 114, 32, 114, 101, 115, 116, 97, 114, 116, 0
S16:
    .byte 87, 69, 73, 71, 72, 66, 82, 73, 68, 71, 69, 0
S17:
    .byte 80, 117, 116, 32, 101, 97, 99, 104, 32, 99, 114, 97, 116, 101, 32, 111, 110, 32, 97, 32, 102, 114, 101, 101, 32, 115, 108, 111, 116, 46, 0
S18:
    .byte 67, 114, 97, 116, 101, 115, 32, 99, 111, 109, 101, 32, 105, 110, 32, 116, 104, 101, 32, 113, 117, 101, 117, 101, 32, 111, 114, 100, 101, 114, 46, 0
S19:
    .byte 70, 111, 114, 99, 101, 32, 105, 115, 32, 119, 101, 105, 103, 104, 116, 32, 116, 105, 109, 101, 115, 32, 100, 105, 115, 116, 97, 110, 99, 101, 46, 0
S20:
    .byte 77, 97, 107, 101, 32, 116, 104, 101, 32, 108, 101, 102, 116, 32, 97, 110, 100, 32, 114, 105, 103, 104, 116, 32, 116, 111, 116, 97, 108, 115, 32, 101, 113, 117, 97, 108, 46, 0
S21:
    .byte 65, 114, 114, 111, 119, 115, 32, 109, 111, 118, 101, 46, 32, 90, 32, 112, 108, 97, 99, 101, 115, 46, 32, 88, 32, 116, 97, 107, 101, 115, 32, 98, 97, 99, 107, 46, 0
S22:
    .byte 69, 110, 116, 101, 114, 32, 114, 101, 115, 116, 97, 114, 116, 115, 32, 116, 104, 101, 32, 108, 101, 118, 101, 108, 46, 0
S23:
    .byte 80, 114, 101, 115, 115, 32, 90, 32, 111, 114, 32, 83, 112, 97, 99, 101, 32, 116, 111, 32, 115, 116, 97, 114, 116, 46, 0
S24:
    .byte 80, 114, 101, 115, 115, 32, 88, 32, 116, 111, 32, 113, 117, 105, 116, 46, 0
