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
f_pad_color:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    CMP r0, 1
    JNE L36
    MOV r0, 8
    JMP L35
L36:
    LDW r0, [fp+8]
    CMP r0, 2
    JNE L37
    MOV r0, 10
    JMP L35
L37:
    MOV r0, 6
    JMP L35
    MOV r0, z
L35:
    MOV sp, fp
    POP fp
    RET
f_draw_pad:
    PUSH fp
    MOV fp, sp
    SUB sp, 16
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_pad_c]
    MUL r0, 8
    STW r0, [fp-4]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_pad_n]
    MUL r0, 8
    STW r0, [fp-8]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_pad_c]
    SHL r0, 2
    LDW r0, [r0+g_ter]
    STW r0, [fp-12]
    STW z, [fp-16]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 2
    LDW r0, [fp+8]
    PUSH r0
    CALL f_pad_color
    ADD sp, 4
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 8
    PUSH 2
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+8]
    CMP r0, 1
    JNE L39
    MOV r0, z
    STW r0, [fp-16]
L40:
    LDW r0, [fp-16]
    LDW r1, [g_waiting]
    CMP r0, r1
    JGE L42
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    MOV r0, 8
    LDW r1, [fp-16]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 3
    PUSH r0
    PUSH 6
    PUSH 6
    PUSH 8
    CALL f_rect
    ADD sp, 20
L41:
    LDW r0, [fp-16]
    ADD r0, 1
    STW r0, [fp-16]
    JMP L40
L42:
L39:
    LDW r0, [fp+8]
    CMP r0, 2
    JNE L43
    MOV r0, z
    STW r0, [fp-16]
L44:
    LDW r0, [fp-16]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JGE L46
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    MOV r0, 8
    LDW r1, [fp-16]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 3
    PUSH r0
    PUSH 6
    PUSH 6
    PUSH 10
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-16]
    LDW r1, [g_delivered]
    CMP r0, r1
    JGE L47
    LDW r0, [fp-4]
    ADD r0, 2
    PUSH r0
    MOV r0, 8
    LDW r1, [fp-16]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 4
    PUSH r0
    PUSH 4
    PUSH 4
    PUSH 8
    CALL f_rect
    ADD sp, 20
    JMP L48
L47:
    LDW r0, [fp-4]
    ADD r0, 2
    PUSH r0
    MOV r0, 8
    LDW r1, [fp-16]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 4
    PUSH r0
    PUSH 4
    PUSH 4
    PUSH 2
    CALL f_rect
    ADD sp, 20
L48:
L45:
    LDW r0, [fp-16]
    ADD r0, 1
    STW r0, [fp-16]
    JMP L44
L46:
L43:
    MOV r0, z
L38:
    MOV sp, fp
    POP fp
    RET
f_draw_craft:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    LDW r0, [g_px]
    SAR r0, 8
    STW r0, [fp-4]
    LDW r0, [g_py]
    SAR r0, 8
    STW r0, [fp-8]
    LDW r0, [fp-4]
    ADD r0, 3
    LDW r1, [g_tilt]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 3
    PUSH 2
    PUSH 11
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 2
    PUSH r0
    LDW r0, [g_tilt]
    MUL r0, 2
    DIV r0, 3
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 2
    PUSH r0
    PUSH 5
    PUSH 2
    PUSH 15
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 4
    PUSH r0
    PUSH 7
    PUSH 2
    PUSH 6
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_carrying]
    CMP r0, 0
    JEQ L50
    LDW r0, [fp-4]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 3
    PUSH r0
    PUSH 3
    PUSH 3
    PUSH 8
    CALL f_rect
    ADD sp, 20
L50:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 6
    PUSH r0
    PUSH 1
    PUSH 3
    PUSH 6
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 8
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 6
    PUSH r0
    PUSH 1
    PUSH 3
    PUSH 6
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 8
    PUSH r0
    PUSH 2
    PUSH 1
    PUSH 15
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 7
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 8
    PUSH r0
    PUSH 2
    PUSH 1
    PUSH 15
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_burning]
    CMP r0, 0
    JEQ L51
    LDW r0, [fp-4]
    ADD r0, 3
    STW r0, [fp-12]
    LDW r0, [g_tilt]
    CMP r0, 0
    JLE L52
    LDW r0, [fp-12]
    SUB r0, 1
    STW r0, [fp-12]
L52:
    LDW r0, [g_tilt]
    CMP r0, 0
    JGE L53
    LDW r0, [fp-12]
    ADD r0, 1
    STW r0, [fp-12]
L53:
    LDW r0, [fp-12]
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 6
    PUSH r0
    PUSH 3
    MOV r0, 2
    PUSH r0
    LDW r0, [g_ltime]
    AND r0, 1
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 9
    CALL f_rect
    ADD sp, 20
L51:
    MOV r0, z
L49:
    MOV sp, fp
    POP fp
    RET
f_ob_step:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_x]
    STW r0, [fp-8]
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_y]
    STW r0, [fp-12]
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_w]
    CMP r0, 0
    JNE L55
    MOV r0, z
    JMP L54
L55:
    LDW r0, [g_ltime]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_div]
    MOV r1, r0
    POP r0
    DIV r0, r1
    PUSH r0
    MOV r0, 2
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_rng]
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    MOD r0, r1
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_rng]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L56
    MOV r0, 2
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_rng]
    MOV r1, r0
    POP r0
    MUL r0, r1
    LDW r1, [fp-4]
    SUB r0, r1
    STW r0, [fp-4]
L56:
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_x0]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_x]
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_y0]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_y]
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_axis]
    CMP r0, 0
    JEQ L57
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_y]
    LDW r1, [fp-4]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_y]
    JMP L58
L57:
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_x]
    LDW r1, [fp-4]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_x]
L58:
    LDW r0, [fp+8]
    CMP r0, 0
    JNE L59
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_x]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L60
    LDW r0, [fp-12]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_y]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L60
    MOV r0, z
    JMP L54
L60:
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_w]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_h]
    PUSH r0
    PUSH 0
    CALL f_rect
    ADD sp, 20
L59:
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_x]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_y]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_w]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_h]
    PUSH r0
    PUSH 7
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_x]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_y]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_w]
    SUB r0, 4
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_ob_h]
    SUB r0, 4
    PUSH r0
    PUSH 9
    CALL f_rect
    ADD sp, 20
    MOV r0, z
    JMP L54
    MOV r0, z
L54:
    MOV sp, fp
    POP fp
    RET
f_hud_score:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 90
    PUSH 1
    PUSH 36
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 90
    PUSH 1
    LDW r0, [g_score]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    MOV r0, z
L61:
    MOV sp, fp
    POP fp
    RET
f_hud_lives:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 168
    PUSH 1
    PUSH 6
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 168
    PUSH 1
    LDW r0, [g_lives]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    MOV r0, z
L62:
    MOV sp, fp
    POP fp
    RET
f_hud_wind:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 216
    PUSH 1
    PUSH 24
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_wind]
    CMP r0, 0
    JNE L64
    PUSH 216
    PUSH 1
    PUSH 0
    PUSH 6
    CALL f_num
    ADD sp, 16
L64:
    LDW r0, [g_wind]
    CMP r0, 0
    JGE L65
    PUSH 216
    PUSH 1
    MOV r0, S9
    PUSH r0
    PUSH 11
    CALL f_text
    ADD sp, 16
    PUSH 222
    PUSH 1
    LDW r0, [g_wind]
    NEG r0, r0
    PUSH r0
    PUSH 11
    CALL f_num
    ADD sp, 16
L65:
    LDW r0, [g_wind]
    CMP r0, 0
    JLE L66
    PUSH 216
    PUSH 1
    LDW r0, [g_wind]
    PUSH r0
    PUSH 11
    CALL f_num
    ADD sp, 16
    PUSH 222
    PUSH 1
    MOV r0, S10
    PUSH r0
    PUSH 11
    CALL f_text
    ADD sp, 16
L66:
    MOV r0, z
L63:
    MOV sp, fp
    POP fp
    RET
f_hud_gauges:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    LDW r0, [fp+8]
    CMP r0, 0
    JNE L69
    LDW r0, [g_fuel]
    LDW r1, [g_shown_fuel]
    CMP r0, r1
    JEQ L68
L69:
    LDW r0, [g_fuel]
    STW r0, [g_shown_fuel]
    MOV r0, 15
    STW r0, [fp-8]
    LDW r0, [g_fuel]
    CMP r0, 100
    JGE L70
    MOV r0, 7
    STW r0, [fp-8]
L70:
    PUSH 30
    PUSH 10
    PUSH 24
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 30
    PUSH 10
    LDW r0, [g_fuel]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_num
    ADD sp, 16
L68:
    LDW r0, [g_vy]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    ADD r0, 16
    SUB r0, 1
    DIV r0, 16
    STW r0, [fp-4]
    LDW r0, [g_vy]
    CMP r0, 0
    JGE L71
    LDW r0, [fp-4]
    NEG r0, r0
    STW r0, [fp-4]
L71:
    LDW r0, [fp+8]
    CMP r0, 0
    JNE L73
    LDW r0, [fp-4]
    LDW r1, [g_shown_fall]
    CMP r0, r1
    JEQ L72
L73:
    LDW r0, [fp-4]
    STW r0, [g_shown_fall]
    MOV r0, 10
    STW r0, [fp-8]
    LDW r0, [fp-4]
    CMP r0, 0
    JGE L74
    MOV r0, 6
    STW r0, [fp-8]
L74:
    LDW r0, [fp-4]
    CMP r0, 10
    JLE L75
    MOV r0, 7
    STW r0, [fp-8]
L75:
    PUSH 96
    PUSH 10
    PUSH 24
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 96
    PUSH 10
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_num
    ADD sp, 16
L72:
    LDW r0, [g_vx]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    ADD r0, 16
    SUB r0, 1
    DIV r0, 16
    STW r0, [fp-4]
    LDW r0, [g_vx]
    CMP r0, 0
    JGE L76
    LDW r0, [fp-4]
    NEG r0, r0
    STW r0, [fp-4]
L76:
    LDW r0, [fp+8]
    CMP r0, 0
    JNE L78
    LDW r0, [fp-4]
    LDW r1, [g_shown_side]
    CMP r0, r1
    JEQ L77
L78:
    LDW r0, [fp-4]
    STW r0, [g_shown_side]
    MOV r0, 10
    STW r0, [fp-8]
    LDW r0, [fp-4]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    CMP r0, 6
    JLE L79
    MOV r0, 7
    STW r0, [fp-8]
L79:
    PUSH 156
    PUSH 10
    PUSH 24
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    CMP r0, 0
    JGE L80
    PUSH 156
    PUSH 10
    MOV r0, S11
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_text
    ADD sp, 16
L80:
    LDW r0, [fp-4]
    CMP r0, 0
    JLE L81
    PUSH 156
    PUSH 10
    MOV r0, S12
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_text
    ADD sp, 16
L81:
    PUSH 162
    PUSH 10
    LDW r0, [fp-4]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_num
    ADD sp, 16
L77:
    LDW r0, [fp+8]
    CMP r0, 0
    JNE L83
    LDW r0, [g_tilt]
    LDW r1, [g_shown_tilt]
    CMP r0, r1
    JEQ L82
L83:
    LDW r0, [g_tilt]
    STW r0, [g_shown_tilt]
    PUSH 216
    PUSH 10
    PUSH 18
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_tilt]
    CMP r0, 0
    JNE L84
    PUSH 216
    PUSH 10
    PUSH 0
    PUSH 10
    CALL f_num
    ADD sp, 16
L84:
    LDW r0, [g_tilt]
    CMP r0, 0
    JGE L85
    PUSH 216
    PUSH 10
    MOV r0, S13
    PUSH r0
    PUSH 7
    CALL f_text
    ADD sp, 16
L85:
    LDW r0, [g_tilt]
    CMP r0, 0
    JLE L86
    PUSH 216
    PUSH 10
    MOV r0, S14
    PUSH r0
    PUSH 7
    CALL f_text
    ADD sp, 16
L86:
    LDW r0, [g_tilt]
    CMP r0, 0
    JEQ L87
    PUSH 222
    PUSH 10
    LDW r0, [g_tilt]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    PUSH r0
    PUSH 7
    CALL f_num
    ADD sp, 16
L87:
L82:
    MOV r0, z
L67:
    MOV sp, fp
    POP fp
    RET
f_draw_level:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 0
    CALL f_cls
    ADD sp, 4
    PUSH 0
    PUSH 19
    PUSH 240
    PUSH 1
    PUSH 5
    CALL f_rect
    ADD sp, 20
    MOV r0, z
    STW r0, [fp-4]
L89:
    LDW r0, [fp-4]
    CMP r0, 30
    JGE L91
    LDW r0, [fp-4]
    MUL r0, 8
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_ter]
    PUSH r0
    PUSH 8
    MOV r0, 160
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_ter]
    MOV r1, r0
    POP r0
    SUB r0, r1
    PUSH r0
    PUSH 2
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    MUL r0, 8
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_ter]
    PUSH r0
    PUSH 8
    PUSH 1
    PUSH 12
    CALL f_rect
    ADD sp, 20
L90:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L89
L91:
    MOV r0, z
    STW r0, [fp-4]
L92:
    LDW r0, [fp-4]
    CMP r0, 3
    JGE L94
    LDW r0, [fp-4]
    PUSH r0
    CALL f_draw_pad
    ADD sp, 4
L93:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L92
L94:
    PUSH 0
    PUSH 1
    MOV r0, S15
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 36
    PUSH 1
    LDW r0, [g_level]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 54
    PUSH 1
    MOV r0, S16
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 132
    PUSH 1
    MOV r0, S17
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 186
    PUSH 1
    MOV r0, S18
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 0
    PUSH 10
    MOV r0, S19
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 66
    PUSH 10
    MOV r0, S20
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 126
    PUSH 10
    MOV r0, S21
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 186
    PUSH 10
    MOV r0, S22
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    CALL f_hud_score
    CALL f_hud_lives
    CALL f_hud_wind
    PUSH 1
    CALL f_hud_gauges
    ADD sp, 4
    PUSH 0
    PUSH 1
    CALL f_ob_step
    ADD sp, 8
    PUSH 1
    PUSH 1
    CALL f_ob_step
    ADD sp, 8
    CALL f_draw_craft
    MOV r0, z
L88:
    MOV sp, fp
    POP fp
    RET
f_box:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 28
    PUSH 40
    PUSH 184
    LDW r0, [fp+8]
    ADD r0, 4
    PUSH r0
    PUSH 15
    CALL f_rect
    ADD sp, 20
    PUSH 30
    PUSH 42
    PUSH 180
    LDW r0, [fp+8]
    PUSH r0
    PUSH 0
    CALL f_rect
    ADD sp, 20
    MOV r0, z
L95:
    MOV sp, fp
    POP fp
    RET
f_title:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, z
    STW r0, [g_state]
    PUSH 0
    CALL f_cls
    ADD sp, 4
    PUSH 81
    PUSH 6
    MOV r0, S23
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 81
    PUSH 16
    PUSH 78
    PUSH 1
    PUSH 8
    CALL f_rect
    ADD sp, 20
    PUSH 6
    PUSH 26
    MOV r0, S24
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 36
    MOV r0, S25
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 46
    MOV r0, S26
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 60
    MOV r0, S27
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 70
    MOV r0, S28
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 84
    MOV r0, S29
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 94
    MOV r0, S30
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 104
    MOV r0, S31
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 114
    MOV r0, S32
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 134
    MOV r0, S33
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 146
    MOV r0, S34
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
L96:
    MOV sp, fp
    POP fp
    RET
f_load_level:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    STW z, [fp-8]
    LDW r0, [g_level]
    SUB r0, 1
    MUL r0, 30
    STW r0, [fp-12]
    MOV r0, z
    STW r0, [fp-4]
L98:
    LDW r0, [fp-4]
    CMP r0, 30
    JGE L100
    LDW r0, [fp-12]
    LDW r1, [fp-4]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_lvl_ter]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ter]
    LDW r0, [fp-4]
    SHL r0, 2
    MOV r2, -1
    STW r2, [r0+g_col_pad]
L99:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L98
L100:
    LDW r0, [g_level]
    SUB r0, 1
    MUL r0, 6
    STW r0, [fp-12]
    MOV r0, z
    STW r0, [fp-4]
L101:
    LDW r0, [fp-4]
    CMP r0, 3
    JGE L103
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, 2
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_lvl_pad]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_pad_c]
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, 2
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lvl_pad]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_pad_n]
    MOV r0, z
    STW r0, [fp-8]
L104:
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_pad_n]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGE L106
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_pad_c]
    LDW r1, [fp-8]
    ADD r0, r1
    SHL r0, 2
    LDW r2, [fp-4]
    STW r2, [r0+g_col_pad]
L105:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L104
L106:
L102:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L101
L103:
    LDW r0, [g_level]
    SUB r0, 1
    MUL r0, 4
    STW r0, [fp-12]
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_lvl_set]
    STW r0, [g_ncrates]
    LDW r0, [fp-12]
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lvl_set]
    STW r0, [g_fuel_max]
    LDW r0, [fp-12]
    ADD r0, 2
    SHL r0, 2
    LDW r0, [r0+g_lvl_set]
    STW r0, [g_wind_base]
    LDW r0, [fp-12]
    ADD r0, 3
    SHL r0, 2
    LDW r0, [r0+g_lvl_set]
    STW r0, [g_wind_flip]
    LDW r0, [g_level]
    SUB r0, 1
    MUL r0, 14
    STW r0, [fp-12]
    MOV r0, z
    STW r0, [fp-4]
L107:
    LDW r0, [fp-4]
    CMP r0, 2
    JGE L109
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, 7
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_lvl_ob]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_w]
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, 7
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lvl_ob]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_h]
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, 7
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    ADD r0, 2
    SHL r0, 2
    LDW r0, [r0+g_lvl_ob]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_x0]
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, 7
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    ADD r0, 3
    SHL r0, 2
    LDW r0, [r0+g_lvl_ob]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_y0]
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, 7
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    ADD r0, 4
    SHL r0, 2
    LDW r0, [r0+g_lvl_ob]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_axis]
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, 7
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    ADD r0, 5
    SHL r0, 2
    LDW r0, [r0+g_lvl_ob]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_rng]
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, 7
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    ADD r0, 6
    SHL r0, 2
    LDW r0, [r0+g_lvl_ob]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_ob_div]
L108:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L107
L109:
    MOV r0, z
L97:
    MOV sp, fp
    POP fp
    RET
f_respawn:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_carrying]
    CMP r0, 0
    JEQ L111
    MOV r0, z
    STW r0, [g_carrying]
    LDW r0, [g_waiting]
    ADD r0, 1
    STW r0, [g_waiting]
L111:
    LDW r0, [g_fuel_max]
    STW r0, [g_fuel]
    LDW r0, [g_pad_c]
    MUL r0, 8
    PUSH r0
    LDW r0, [g_pad_n]
    MUL r0, 8
    SUB r0, 9
    DIV r0, 2
    MOV r1, r0
    POP r0
    ADD r0, r1
    MUL r0, 256
    STW r0, [g_px]
    LDW r0, [g_pad_c]
    SHL r0, 2
    LDW r0, [r0+g_ter]
    SUB r0, 9
    MUL r0, 256
    STW r0, [g_py]
    MOV r0, z
    STW r0, [g_vx]
    MOV r0, z
    STW r0, [g_vy]
    MOV r0, z
    STW r0, [g_tilt]
    MOV r0, z
    STW r0, [g_ltime]
    MOV r0, z
    STW r0, [g_burning]
    MOV r0, z
    STW r0, [g_armed]
    LDW r0, [g_wind_base]
    STW r0, [g_wind]
    MOV r0, 2
    STW r0, [g_state]
    CALL f_draw_level
    MOV r0, z
L110:
    MOV sp, fp
    POP fp
    RET
f_start_level:
    PUSH fp
    MOV fp, sp
; no locals
    CALL f_load_level
    MOV r0, z
    STW r0, [g_carrying]
    MOV r0, z
    STW r0, [g_delivered]
    LDW r0, [g_ncrates]
    STW r0, [g_waiting]
    CALL f_respawn
    MOV r0, z
L112:
    MOV sp, fp
    POP fp
    RET
f_new_game:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 1
    STW r0, [g_level]
    MOV r0, z
    STW r0, [g_score]
    MOV r0, 3
    STW r0, [g_lives]
    MOV r0, z
    STW r0, [g_landings]
    MOV r0, z
    STW r0, [g_crashes]
    MOV r0, z
    STW r0, [g_crash_why]
    CALL f_start_level
    MOV r0, z
L113:
    MOV sp, fp
    POP fp
    RET
f_level_clear:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    LDW r0, [g_fuel]
    DIV r0, 4
    STW r0, [g_bonus]
    LDW r0, [g_score]
    LDW r1, [g_bonus]
    ADD r0, r1
    STW r0, [g_score]
    LDW r0, [g_level]
    CMP r0, 6
    JNE L115
    LDW r0, [g_score]
    PUSH r0
    LDW r0, [g_lives]
    MUL r0, 250
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_score]
L115:
    CALL f_hud_score
    LDW r0, [g_level]
    CMP r0, 6
    JNE L116
    MOV r0, 6
    STW r0, [g_state]
    PUSH 70
    CALL f_box
    ADD sp, 4
    PUSH 45
    PUSH 48
    MOV r0, S35
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 36
    PUSH 62
    MOV r0, S36
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 150
    PUSH 62
    LDW r0, [g_bonus]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 36
    PUSH 72
    MOV r0, S37
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 150
    PUSH 72
    LDW r0, [g_lives]
    MUL r0, 250
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 36
    PUSH 82
    MOV r0, S38
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 150
    PUSH 82
    LDW r0, [g_score]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 36
    PUSH 98
    MOV r0, S39
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
    JMP L114
L116:
    MOV r0, 4
    STW r0, [g_state]
    PUSH 70
    CALL f_box
    ADD sp, 4
    PUSH 36
    PUSH 48
    MOV r0, S40
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 48
    LDW r0, [g_level]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 48
    MOV r0, S41
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 36
    PUSH 62
    MOV r0, S42
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 150
    PUSH 62
    LDW r0, [g_ncrates]
    MUL r0, 100
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 36
    PUSH 72
    MOV r0, S43
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 150
    PUSH 72
    LDW r0, [g_bonus]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 36
    PUSH 82
    MOV r0, S44
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 150
    PUSH 82
    LDW r0, [g_score]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 36
    PUSH 98
    MOV r0, S45
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
    JMP L114
    MOV r0, z
L114:
    MOV sp, fp
    POP fp
    RET
f_game_over:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 5
    STW r0, [g_state]
    PUSH 70
    CALL f_box
    ADD sp, 4
    PUSH 36
    PUSH 48
    MOV r0, S46
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 36
    PUSH 64
    MOV r0, S47
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 150
    PUSH 64
    LDW r0, [g_score]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 36
    PUSH 76
    MOV r0, S48
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 150
    PUSH 76
    LDW r0, [g_level]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 36
    PUSH 98
    MOV r0, S49
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
L117:
    MOV sp, fp
    POP fp
    RET
f_crash:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    LDW r0, [g_px]
    SAR r0, 8
    STW r0, [fp-4]
    LDW r0, [g_py]
    SAR r0, 8
    STW r0, [fp-8]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_why_text]
    STW r0, [fp-12]
    LDW r0, [g_crashes]
    ADD r0, 1
    STW r0, [g_crashes]
    LDW r0, [fp+8]
    STW r0, [g_crash_why]
    LDW r0, [g_lives]
    SUB r0, 1
    STW r0, [g_lives]
    MOV r0, 3
    STW r0, [g_state]
    MOV r0, 80
    STW r0, [g_timer]
    MOV r0, -1
    STW r0, [g_tune_at]
    MOV r0, z
    STW r0, [g_burning]
    LDW r0, [fp-8]
    CMP r0, 21
    JGE L119
    MOV r0, 21
    STW r0, [fp-8]
L119:
    LDW r0, [fp+8]
    CMP r0, 8
    JEQ L120
    LDW r0, [fp-4]
    SUB r0, 2
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 2
    PUSH r0
    PUSH 13
    PUSH 5
    PUSH 7
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-8]
    SUB r0, 1
    PUSH r0
    PUSH 7
    PUSH 11
    PUSH 8
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 3
    PUSH r0
    PUSH 3
    PUSH 3
    PUSH 9
    CALL f_rect
    ADD sp, 20
L120:
    CALL f_hud_lives
    PUSH 0
    PUSH 24
    PUSH 240
    PUSH 12
    PUSH 0
    CALL f_rect
    ADD sp, 20
    MOV r0, 120
    PUSH r0
    MOV r0, 3
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    CALL f_strlen
    ADD sp, 4
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    SUB r0, r1
    PUSH r0
    PUSH 26
    LDW r0, [fp-12]
    PUSH r0
    PUSH 13
    CALL f_text
    ADD sp, 16
    MOV r0, z
L118:
    MOV sp, fp
    POP fp
    RET
f_crash_frame:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_timer]
    SUB r0, 1
    STW r0, [g_timer]
    LDW r0, [g_timer]
    CMP r0, 44
    JLE L122
    LDW r0, [g_timer]
    MOD r0, 3
    CMP r0, 0
    JNE L122
    LDW r0, [g_timer]
    DIV r0, 3
    AND r0, 7
    SHL r0, 2
    LDW r0, [r0+g_rumble]
    PUSH r0
    PUSH 60
    CALL f_tone
    ADD sp, 8
L122:
    LDW r0, [g_timer]
    CMP r0, 0
    JLE L123
    MOV r0, z
    JMP L121
L123:
    LDW r0, [g_lives]
    CMP r0, 0
    JLE L124
    CALL f_respawn
    JMP L125
L124:
    CALL f_game_over
L125:
    MOV r0, z
    JMP L121
    MOV r0, z
L121:
    MOV sp, fp
    POP fp
    RET
f_land:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_pad_c]
    SHL r0, 2
    LDW r0, [r0+g_ter]
    SUB r0, 9
    MUL r0, 256
    STW r0, [g_py]
    MOV r0, z
    STW r0, [g_vx]
    MOV r0, z
    STW r0, [g_vy]
    MOV r0, 2
    STW r0, [g_state]
    MOV r0, z
    STW r0, [g_armed]
    LDW r0, [g_landings]
    ADD r0, 1
    STW r0, [g_landings]
    MOV r0, z
    STW r0, [g_tune_at]
    MOV r0, z
    STW r0, [g_tune_wait]
    MOV r0, 3
    STW r0, [g_tune_end]
    LDW r0, [fp+8]
    CMP r0, 1
    JNE L127
    LDW r0, [g_carrying]
    CMP r0, 0
    JNE L127
    LDW r0, [g_waiting]
    CMP r0, 0
    JLE L127
    MOV r0, 1
    STW r0, [g_carrying]
    LDW r0, [g_waiting]
    SUB r0, 1
    STW r0, [g_waiting]
    MOV r0, 4
    STW r0, [g_tune_end]
    PUSH 1
    CALL f_draw_pad
    ADD sp, 4
    PUSH 2
    CALL f_draw_pad
    ADD sp, 4
    JMP L128
L127:
    LDW r0, [fp+8]
    CMP r0, 2
    JNE L129
    LDW r0, [g_carrying]
    CMP r0, 0
    JEQ L129
    MOV r0, z
    STW r0, [g_carrying]
    LDW r0, [g_delivered]
    ADD r0, 1
    STW r0, [g_delivered]
    LDW r0, [g_score]
    ADD r0, 100
    STW r0, [g_score]
    MOV r0, 5
    STW r0, [g_tune_end]
    CALL f_hud_score
    PUSH 1
    CALL f_draw_pad
    ADD sp, 4
    PUSH 2
    CALL f_draw_pad
    ADD sp, 4
    LDW r0, [g_delivered]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JNE L130
    MOV r0, 50
    STW r0, [g_timer]
L130:
L129:
L128:
    MOV r0, z
L126:
    MOV sp, fp
    POP fp
    RET
f_touch:
    PUSH fp
    MOV fp, sp
    SUB sp, 20
    LDW r0, [g_px]
    SAR r0, 8
    STW r0, [fp-4]
    LDW r0, [g_py]
    SAR r0, 8
    STW r0, [fp-8]
    STW z, [fp-12]
    MOV r0, z
    STW r0, [fp-16]
    MOV r0, z
    STW r0, [fp-20]
    MOV r0, -1
    STW r0, [g_touch_pad]
    LDW r0, [g_px]
    CMP r0, 0
    JLT L133
    LDW r0, [fp-4]
    ADD r0, 9
    CMP r0, 240
    JGT L133
    LDW r0, [fp-8]
    CMP r0, 20
    JGE L132
L133:
    MOV r0, 2
    JMP L131
L132:
    MOV r0, z
    STW r0, [fp-12]
L134:
    LDW r0, [fp-12]
    CMP r0, 2
    JGE L136
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_ob_w]
    CMP r0, 0
    JEQ L137
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_ob_x]
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_ob_w]
    MOV r1, r0
    POP r0
    ADD r0, r1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGE L137
    LDW r0, [fp-4]
    ADD r0, 9
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_ob_x]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L137
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_ob_y]
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_ob_h]
    MOV r1, r0
    POP r0
    ADD r0, r1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGE L137
    LDW r0, [fp-8]
    ADD r0, 9
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_ob_y]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L137
    MOV r0, 3
    JMP L131
L137:
L135:
    LDW r0, [fp-12]
    ADD r0, 1
    STW r0, [fp-12]
    JMP L134
L136:
    LDW r0, [fp-4]
    SAR r0, 3
    STW r0, [fp-12]
L138:
    LDW r0, [fp-12]
    PUSH r0
    LDW r0, [fp-4]
    ADD r0, 9
    SUB r0, 1
    SAR r0, 3
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGT L140
    LDW r0, [fp-8]
    ADD r0, 9
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_ter]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L141
    MOV r0, 1
    STW r0, [fp-16]
L141:
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_col_pad]
    CMP r0, 0
    JGE L142
    MOV r0, 1
    STW r0, [fp-20]
    JMP L143
L142:
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_col_pad]
    STW r0, [g_touch_pad]
L143:
L139:
    LDW r0, [fp-12]
    ADD r0, 1
    STW r0, [fp-12]
    JMP L138
L140:
    LDW r0, [fp-16]
    CMP r0, 0
    JNE L144
    MOV r0, z
    JMP L131
L144:
    LDW r0, [g_touch_pad]
    CMP r0, 0
    JGE L145
    MOV r0, 1
    JMP L131
L145:
    LDW r0, [fp-20]
    CMP r0, 0
    JEQ L146
    MOV r0, 7
    JMP L131
L146:
    LDW r0, [g_tilt]
    CMP r0, 0
    JEQ L147
    MOV r0, 6
    JMP L131
L147:
    LDW r0, [g_vy]
    CMP r0, 160
    JLE L148
    MOV r0, 4
    JMP L131
L148:
    LDW r0, [g_vx]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    CMP r0, 96
    JLE L149
    MOV r0, 5
    JMP L131
L149:
    MOV r0, -1
    JMP L131
    MOV r0, z
L131:
    MOV sp, fp
    POP fp
    RET
f_turn:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    MOV r0, z
    STW r0, [fp-4]
    LDW r0, [fp+12]
    AND r0, 4
    CMP r0, 0
    JEQ L151
    MOV r0, -1
    STW r0, [fp-4]
L151:
    LDW r0, [fp+12]
    AND r0, 8
    CMP r0, 0
    JEQ L152
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
L152:
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L153
    MOV r0, z
    JMP L150
L153:
    LDW r0, [fp+8]
    AND r0, 12
    CMP r0, 0
    JEQ L154
    MOV r0, 12
    STW r0, [g_turn_wait]
    JMP L155
L154:
    LDW r0, [g_turn_wait]
    SUB r0, 1
    STW r0, [g_turn_wait]
    LDW r0, [g_turn_wait]
    CMP r0, 0
    JLE L156
    MOV r0, z
    JMP L150
L156:
    MOV r0, 6
    STW r0, [g_turn_wait]
L155:
    LDW r0, [g_tilt]
    LDW r1, [fp-4]
    ADD r0, r1
    STW r0, [g_tilt]
    LDW r0, [g_tilt]
    CMP r0, 3
    JLE L157
    MOV r0, 3
    STW r0, [g_tilt]
L157:
    LDW r0, [g_tilt]
    CMP r0, -3
    JGE L158
    MOV r0, -3
    STW r0, [g_tilt]
L158:
    MOV r0, z
    JMP L150
    MOV r0, z
L150:
    MOV sp, fp
    POP fp
    RET
f_play_frame:
    PUSH fp
    MOV fp, sp
    SUB sp, 24
    LDW r0, [g_px]
    SAR r0, 8
    STW r0, [fp-4]
    LDW r0, [g_py]
    SAR r0, 8
    STW r0, [fp-8]
    MOV r0, 12
    STW r0, [fp-12]
    MOV r0, 1
    STW r0, [fp-16]
    LDW r0, [fp+12]
    AND r0, 17
    STW r0, [fp-20]
    STW z, [fp-24]
    LDW r0, [g_ltime]
    ADD r0, 1
    STW r0, [g_ltime]
    LDW r0, [fp+12]
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    CALL f_turn
    ADD sp, 8
    MOV r0, z
    STW r0, [g_burning]
    LDW r0, [fp-20]
    CMP r0, 0
    JNE L160
    MOV r0, 1
    STW r0, [g_armed]
L160:
    LDW r0, [fp-20]
    CMP r0, 0
    JEQ L161
    LDW r0, [g_armed]
    CMP r0, 0
    JEQ L161
    LDW r0, [g_fuel]
    CMP r0, 0
    JLE L161
    LDW r0, [g_delivered]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JGE L161
    MOV r0, 1
    STW r0, [g_burning]
    LDW r0, [g_fuel]
    SUB r0, 1
    STW r0, [g_fuel]
    LDW r0, [g_carrying]
    CMP r0, 0
    JEQ L162
    MOV r0, 9
    STW r0, [fp-12]
L162:
    LDW r0, [g_vx]
    PUSH r0
    LDW r0, [g_tilt]
    ADD r0, 3
    SHL r0, 2
    LDW r0, [r0+g_tilt_x]
    LDW r1, [fp-12]
    MUL r0, r1
    DIV r0, 16
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_vx]
    LDW r0, [g_vy]
    PUSH r0
    LDW r0, [g_tilt]
    ADD r0, 3
    SHL r0, 2
    LDW r0, [r0+g_tilt_y]
    LDW r1, [fp-12]
    MUL r0, r1
    DIV r0, 16
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_vy]
    MOV r0, 1
    STW r0, [g_state]
    MOV r0, -1
    STW r0, [g_tune_at]
    LDW r0, [g_engine_wait]
    CMP r0, 0
    JGT L163
    PUSH 72
    PUSH 100
    CALL f_tone
    ADD sp, 8
    MOV r0, 5
    STW r0, [g_engine_wait]
L163:
L161:
    LDW r0, [g_engine_wait]
    CMP r0, 0
    JLE L164
    LDW r0, [g_engine_wait]
    SUB r0, 1
    STW r0, [g_engine_wait]
L164:
    LDW r0, [g_wind_base]
    STW r0, [fp-24]
    LDW r0, [g_wind_flip]
    CMP r0, 0
    JLE L165
    LDW r0, [g_ltime]
    LDW r1, [g_wind_flip]
    DIV r0, r1
    AND r0, 1
    CMP r0, 0
    JEQ L165
    LDW r0, [fp-24]
    NEG r0, r0
    STW r0, [fp-24]
L165:
    LDW r0, [fp-24]
    LDW r1, [g_wind]
    CMP r0, r1
    JEQ L166
    LDW r0, [fp-24]
    STW r0, [g_wind]
    CALL f_hud_wind
L166:
    LDW r0, [g_state]
    CMP r0, 1
    JNE L167
    LDW r0, [g_vy]
    ADD r0, 4
    STW r0, [g_vy]
    LDW r0, [g_ltime]
    AND r0, 1
    CMP r0, 0
    JEQ L168
    LDW r0, [g_vx]
    LDW r1, [g_wind]
    ADD r0, r1
    STW r0, [g_vx]
L168:
    LDW r0, [g_px]
    LDW r1, [g_vx]
    ADD r0, r1
    STW r0, [g_px]
    LDW r0, [g_py]
    LDW r1, [g_vy]
    ADD r0, r1
    STW r0, [g_py]
    LDW r0, [g_fuel]
    CMP r0, 100
    JGE L169
    LDW r0, [g_fuel]
    CMP r0, 0
    JLE L169
    LDW r0, [g_ltime]
    AND r0, 31
    CMP r0, 0
    JNE L169
    PUSH 988
    PUSH 40
    CALL f_tone
    ADD sp, 8
L169:
L167:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 9
    PUSH 9
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 0
    PUSH 0
    CALL f_ob_step
    ADD sp, 8
    PUSH 1
    PUSH 0
    CALL f_ob_step
    ADD sp, 8
    LDW r0, [g_carrying]
    CMP r0, 0
    JEQ L170
    MOV r0, 2
    STW r0, [fp-16]
L170:
    LDW r0, [g_ltime]
    AND r0, 15
    CMP r0, 0
    JNE L171
    LDW r0, [g_delivered]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JGE L171
    LDW r0, [fp-16]
    PUSH r0
    CALL f_pad_color
    ADD sp, 4
    STW r0, [fp-24]
    LDW r0, [g_ltime]
    AND r0, 16
    CMP r0, 0
    JEQ L172
    MOV r0, 15
    STW r0, [fp-24]
L172:
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_pad_c]
    MUL r0, 8
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_pad_c]
    SHL r0, 2
    LDW r0, [r0+g_ter]
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_pad_n]
    MUL r0, 8
    PUSH r0
    PUSH 2
    LDW r0, [fp-24]
    PUSH r0
    CALL f_rect
    ADD sp, 20
L171:
    CALL f_touch
    STW r0, [fp-24]
    LDW r0, [fp-24]
    CMP r0, 0
    JLE L173
    PUSH 0
    CALL f_hud_gauges
    ADD sp, 4
    LDW r0, [fp-24]
    PUSH r0
    CALL f_crash
    ADD sp, 4
    MOV r0, z
    JMP L159
L173:
    LDW r0, [fp-24]
    CMP r0, 0
    JGE L174
    LDW r0, [g_touch_pad]
    PUSH r0
    CALL f_land
    ADD sp, 4
L174:
    CALL f_draw_craft
    PUSH 0
    CALL f_hud_gauges
    ADD sp, 4
    LDW r0, [g_state]
    CMP r0, 2
    JNE L175
    LDW r0, [g_delivered]
    LDW r1, [g_ncrates]
    CMP r0, r1
    JNE L176
    LDW r0, [g_timer]
    SUB r0, 1
    STW r0, [g_timer]
    LDW r0, [g_timer]
    CMP r0, 0
    JGT L177
    CALL f_level_clear
L177:
    JMP L178
L176:
    LDW r0, [g_fuel]
    CMP r0, 0
    JNE L179
    PUSH 8
    CALL f_crash
    ADD sp, 4
L179:
L178:
L175:
    MOV r0, z
    JMP L159
    MOV r0, z
L159:
    MOV sp, fp
    POP fp
    RET
f_main:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, -1
    STW r0, [g_tune_at]
    CALL f_title
    CALL f_keys
    STW r0, [g_prev_keys]
L181:
    CALL f_frame
L183:
    CALL f_getc
    CMP r0, 0
    JEQ L184
    JMP L183
L184:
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
    LDW r0, [g_tune_at]
    CMP r0, 0
    JLT L185
    LDW r0, [g_tune_wait]
    CMP r0, 0
    JLE L186
    LDW r0, [g_tune_wait]
    SUB r0, 1
    STW r0, [g_tune_wait]
    JMP L187
L186:
    LDW r0, [g_tune_at]
    SHL r0, 2
    LDW r0, [r0+g_tune]
    PUSH r0
    PUSH 90
    CALL f_tone
    ADD sp, 8
    LDW r0, [g_tune_at]
    ADD r0, 1
    STW r0, [g_tune_at]
    MOV r0, 6
    STW r0, [g_tune_wait]
    LDW r0, [g_tune_at]
    LDW r1, [g_tune_end]
    CMP r0, r1
    JLT L188
    MOV r0, -1
    STW r0, [g_tune_at]
L188:
L187:
L185:
    LDW r0, [g_state]
    CMP r0, 0
    JNE L189
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L190
    MOV r0, z
    JMP L180
L190:
    LDW r0, [fp-8]
    AND r0, 80
    CMP r0, 0
    JEQ L191
    CALL f_new_game
L191:
    JMP L192
L189:
    LDW r0, [g_state]
    CMP r0, 1
    JEQ L194
    LDW r0, [g_state]
    CMP r0, 2
    JNE L193
L194:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_play_frame
    ADD sp, 8
    JMP L195
L193:
    LDW r0, [g_state]
    CMP r0, 3
    JNE L196
    CALL f_crash_frame
    JMP L197
L196:
    LDW r0, [g_state]
    CMP r0, 4
    JNE L198
    LDW r0, [fp-8]
    AND r0, 80
    CMP r0, 0
    JEQ L199
    LDW r0, [g_level]
    ADD r0, 1
    STW r0, [g_level]
    CALL f_start_level
L199:
    JMP L200
L198:
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L201
    MOV r0, z
    JMP L180
L201:
    LDW r0, [fp-8]
    AND r0, 80
    CMP r0, 0
    JEQ L202
    CALL f_title
L202:
L200:
L197:
L195:
L192:
    JMP L181
L182:
    MOV r0, z
    JMP L180
    MOV r0, z
L180:
    MOV sp, fp
    POP fp
    RET
.align 4
g_tilt_x:
    .word -11, -8, -4, 0, 4, 8, 11
g_tilt_y:
    .word -11, -14, -15, -16, -15, -14, -11
g_lvl_ter:
    .word 118, 124, 132, 132, 132, 132, 138, 142, 146, 146, 142, 140, 136, 136, 136, 136
    .word 140, 146, 150, 148, 142, 134, 126, 126, 126, 126, 122, 116, 110, 104, 100, 112
    .word 140, 140, 140, 140, 134, 120, 104, 92, 88, 96, 112, 130, 144, 144, 144, 144
    .word 136, 120, 104, 96, 90, 90, 90, 90, 96, 104, 110, 112, 96, 104, 116, 124
    .word 124, 124, 124, 132, 140, 146, 150, 150, 146, 138, 138, 138, 138, 132, 124, 112
    .word 104, 100, 104, 112, 120, 120, 120, 120, 112, 100, 130, 136, 136, 136, 136, 140
    .word 146, 150, 152, 152, 150, 144, 132, 118, 108, 106, 112, 124, 134, 134, 134, 134
    .word 128, 118, 106, 98, 98, 98, 98, 90, 110, 116, 122, 122, 122, 128, 138, 146
    .word 150, 148, 140, 128, 118, 112, 112, 112, 112, 118, 130, 142, 150, 152, 150, 144
    .word 136, 136, 136, 128, 116, 104, 140, 146, 146, 146, 140, 128, 116, 110, 114, 126
    .word 138, 146, 150, 142, 142, 142, 148, 152, 150, 140, 126, 112, 104, 100, 94, 94
    .word 94, 100, 108, 112
g_lvl_pad:
    .word 2, 4, 12, 4, 22, 4, 2, 4, 22, 4, 14, 4, 13, 4, 3, 4
    .word 24, 4, 1, 4, 25, 4, 18, 4, 13, 4, 24, 3, 2, 3, 13, 3
    .word 1, 3, 24, 3
g_lvl_set:
    .word 1, 600, 0, 0, 1, 700, 0, 0, 2, 1300, 1, 0, 2, 1100, 0, 0
    .word 2, 1600, -2, 0, 3, 2600, 2, 300
g_lvl_ob:
    .word 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0
    .word 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0
    .word 0, 1, 1, 0, 0, 0, 0, 0, 1, 1, 14, 8, 56, 68, 0, 70
    .word 2, 0, 0, 0, 0, 0, 1, 1, 12, 10, 160, 56, 1, 70, 2, 0
    .word 0, 0, 0, 0, 1, 1, 14, 8, 42, 62, 0, 44, 2, 10, 12, 158
    .word 60, 1, 40, 3
g_state:
    .zero 4
g_level:
    .zero 4
g_score:
    .zero 4
g_lives:
    .zero 4
g_fuel:
    .zero 4
g_px:
    .zero 4
g_py:
    .zero 4
g_vx:
    .zero 4
g_vy:
    .zero 4
g_tilt:
    .zero 4
g_carrying:
    .zero 4
g_waiting:
    .zero 4
g_delivered:
    .zero 4
g_ncrates:
    .zero 4
g_landings:
    .zero 4
g_crashes:
    .zero 4
g_crash_why:
    .zero 4
g_wind:
    .zero 4
g_ltime:
    .zero 4
g_burning:
    .zero 4
g_ter:
    .zero 120
g_pad_c:
    .zero 12
g_pad_n:
    .zero 12
g_ob_x:
    .zero 8
g_ob_y:
    .zero 8
g_ob_w:
    .zero 8
g_ob_h:
    .zero 8
g_ob_x0:
    .zero 8
g_ob_y0:
    .zero 8
g_ob_axis:
    .zero 8
g_ob_rng:
    .zero 8
g_ob_div:
    .zero 8
g_col_pad:
    .zero 120
g_fuel_max:
    .zero 4
g_wind_base:
    .zero 4
g_wind_flip:
    .zero 4
g_bonus:
    .zero 4
g_touch_pad:
    .zero 4
g_armed:
    .zero 4
g_turn_wait:
    .zero 4
g_engine_wait:
    .zero 4
g_timer:
    .zero 4
g_prev_keys:
    .zero 4
g_shown_fuel:
    .zero 4
g_shown_fall:
    .zero 4
g_shown_side:
    .zero 4
g_shown_tilt:
    .zero 4
g_tune_at:
    .zero 4
g_tune_end:
    .zero 4
g_tune_wait:
    .zero 4
g_tune:
    .word 330, 440, 554, 659, 880
g_rumble:
    .word 55, 91, 62, 110, 48, 83, 70, 97
g_why_text:
    .word S0, S1, S2, S3, S4, S5, S6, S7, S8
S0:
    .byte 0
S1:
    .byte 84, 104, 101, 32, 99, 114, 97, 102, 116, 32, 104, 105, 116, 32, 116, 104, 101, 32, 103, 114, 111, 117, 110, 100, 46, 0
S2:
    .byte 84, 104, 101, 32, 99, 114, 97, 102, 116, 32, 104, 105, 116, 32, 116, 104, 101, 32, 101, 100, 103, 101, 32, 111, 102, 32, 116, 104, 101, 32, 115, 99, 114, 101, 101, 110, 46, 0
S3:
    .byte 84, 104, 101, 32, 99, 114, 97, 102, 116, 32, 104, 105, 116, 32, 97, 32, 98, 108, 111, 99, 107, 46, 0
S4:
    .byte 84, 104, 101, 32, 99, 114, 97, 102, 116, 32, 102, 101, 108, 108, 32, 116, 111, 111, 32, 102, 97, 115, 116, 46, 0
S5:
    .byte 84, 104, 101, 32, 99, 114, 97, 102, 116, 32, 109, 111, 118, 101, 100, 32, 115, 105, 100, 101, 119, 97, 121, 115, 32, 116, 111, 111, 32, 102, 97, 115, 116, 46, 0
S6:
    .byte 84, 104, 101, 32, 99, 114, 97, 102, 116, 32, 119, 97, 115, 32, 110, 111, 116, 32, 117, 112, 114, 105, 103, 104, 116, 46, 0
S7:
    .byte 84, 104, 101, 32, 99, 114, 97, 102, 116, 32, 119, 97, 115, 32, 104, 97, 108, 102, 32, 111, 102, 102, 32, 116, 104, 101, 32, 112, 97, 100, 46, 0
S8:
    .byte 84, 104, 101, 32, 102, 117, 101, 108, 32, 114, 97, 110, 32, 111, 117, 116, 46, 0
S9:
    .byte 60, 0
S10:
    .byte 62, 0
S11:
    .byte 60, 0
S12:
    .byte 62, 0
S13:
    .byte 76, 0
S14:
    .byte 82, 0
S15:
    .byte 76, 69, 86, 69, 76, 0
S16:
    .byte 83, 67, 79, 82, 69, 0
S17:
    .byte 67, 82, 65, 70, 84, 0
S18:
    .byte 87, 73, 78, 68, 0
S19:
    .byte 70, 85, 69, 76, 0
S20:
    .byte 70, 65, 76, 76, 0
S21:
    .byte 83, 73, 68, 69, 0
S22:
    .byte 84, 73, 76, 84, 0
S23:
    .byte 67, 73, 78, 68, 69, 82, 32, 72, 65, 85, 76, 69, 82, 0
S24:
    .byte 67, 97, 114, 114, 121, 32, 101, 97, 99, 104, 32, 99, 114, 97, 116, 101, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 111, 114, 97, 110, 103, 101, 32, 112, 97, 100, 0
S25:
    .byte 116, 111, 32, 116, 104, 101, 32, 103, 114, 101, 101, 110, 32, 112, 97, 100, 46, 32, 65, 32, 108, 97, 110, 100, 105, 110, 103, 32, 111, 110, 32, 97, 32, 112, 97, 100, 0
S26:
    .byte 112, 105, 99, 107, 115, 32, 117, 112, 32, 111, 114, 32, 112, 117, 116, 115, 32, 100, 111, 119, 110, 32, 116, 104, 101, 32, 99, 114, 97, 116, 101, 46, 0
S27:
    .byte 76, 101, 102, 116, 44, 32, 82, 105, 103, 104, 116, 58, 32, 116, 105, 108, 116, 32, 116, 104, 101, 32, 99, 114, 97, 102, 116, 46, 0
S28:
    .byte 90, 44, 32, 83, 112, 97, 99, 101, 32, 111, 114, 32, 85, 112, 58, 32, 102, 105, 114, 101, 32, 116, 104, 101, 32, 101, 110, 103, 105, 110, 101, 46, 0
S29:
    .byte 76, 97, 110, 100, 32, 119, 104, 101, 110, 32, 70, 65, 76, 76, 44, 32, 83, 73, 68, 69, 32, 97, 110, 100, 32, 84, 73, 76, 84, 32, 97, 114, 101, 0
S30:
    .byte 103, 114, 101, 101, 110, 46, 32, 65, 110, 121, 32, 111, 116, 104, 101, 114, 32, 116, 111, 117, 99, 104, 32, 105, 115, 32, 97, 32, 99, 114, 97, 115, 104, 46, 0
S31:
    .byte 89, 111, 117, 32, 104, 97, 118, 101, 32, 51, 32, 99, 114, 97, 102, 116, 46, 32, 65, 32, 99, 114, 97, 116, 101, 32, 109, 97, 107, 101, 115, 32, 116, 104, 101, 0
S32:
    .byte 99, 114, 97, 102, 116, 32, 104, 101, 97, 118, 121, 46, 32, 70, 117, 101, 108, 32, 108, 101, 102, 116, 32, 103, 105, 118, 101, 115, 32, 112, 111, 105, 110, 116, 115, 46, 0
S33:
    .byte 90, 32, 111, 114, 32, 83, 112, 97, 99, 101, 58, 32, 115, 116, 97, 114, 116, 0
S34:
    .byte 88, 58, 32, 113, 117, 105, 116, 0
S35:
    .byte 65, 76, 76, 32, 67, 82, 65, 84, 69, 83, 32, 65, 82, 69, 32, 68, 69, 76, 73, 86, 69, 82, 69, 68, 46, 0
S36:
    .byte 70, 117, 101, 108, 32, 98, 111, 110, 117, 115, 0
S37:
    .byte 67, 114, 97, 102, 116, 32, 98, 111, 110, 117, 115, 0
S38:
    .byte 70, 105, 110, 97, 108, 32, 115, 99, 111, 114, 101, 0
S39:
    .byte 90, 32, 111, 114, 32, 83, 112, 97, 99, 101, 58, 32, 116, 105, 116, 108, 101, 32, 32, 32, 88, 58, 32, 113, 117, 105, 116, 0
S40:
    .byte 76, 69, 86, 69, 76, 32, 0
S41:
    .byte 32, 73, 83, 32, 67, 76, 69, 65, 82, 46, 0
S42:
    .byte 67, 114, 97, 116, 101, 32, 112, 111, 105, 110, 116, 115, 0
S43:
    .byte 70, 117, 101, 108, 32, 98, 111, 110, 117, 115, 0
S44:
    .byte 83, 99, 111, 114, 101, 0
S45:
    .byte 90, 32, 111, 114, 32, 83, 112, 97, 99, 101, 58, 32, 110, 101, 120, 116, 32, 108, 101, 118, 101, 108, 0
S46:
    .byte 78, 79, 32, 67, 82, 65, 70, 84, 32, 73, 83, 32, 76, 69, 70, 84, 46, 32, 71, 65, 77, 69, 32, 79, 86, 69, 82, 46, 0
S47:
    .byte 83, 99, 111, 114, 101, 0
S48:
    .byte 76, 101, 118, 101, 108, 0
S49:
    .byte 90, 32, 111, 114, 32, 83, 112, 97, 99, 101, 58, 32, 116, 105, 116, 108, 101, 32, 32, 32, 88, 58, 32, 113, 117, 105, 116, 0
