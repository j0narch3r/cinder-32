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
f_draw_cell:
    PUSH fp
    MOV fp, sp
    SUB sp, 20
    LDW r0, [fp+8]
    MUL r0, 14
    LDW r1, [fp+12]
    ADD r0, r1
    STW r0, [fp-4]
    MOV r0, 8
    PUSH r0
    LDW r0, [fp+12]
    MUL r0, 16
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-8]
    LDW r0, [fp+8]
    MUL r0, 16
    STW r0, [fp-12]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_lit]
    STW r0, [fp-16]
    MOV r0, 1
    STW r0, [fp-20]
    LDW r0, [g_state]
    CMP r0, 2
    JNE L36
    LDW r0, [g_flare_steps]
    CMP r0, 0
    JLE L37
    MOV r0, 1
    STW r0, [fp-16]
L37:
    MOV r0, z
    STW r0, [fp-20]
    LDW r0, [fp-16]
    CMP r0, 0
    JEQ L38
    MOV r0, 1
    STW r0, [fp-20]
L38:
    JMP L39
L36:
    LDW r0, [fp-16]
    CMP r0, 0
    JEQ L40
    MOV r0, 11
    STW r0, [fp-20]
L40:
    MOV r0, 1
    STW r0, [fp-16]
L39:
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    PUSH 15
    PUSH 15
    LDW r0, [fp-20]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_rock]
    CMP r0, 0
    JEQ L41
    LDW r0, [fp-16]
    CMP r0, 0
    JEQ L41
    LDW r0, [fp-8]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 5
    PUSH r0
    PUSH 11
    PUSH 8
    PUSH 5
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-8]
    ADD r0, 4
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 3
    PUSH r0
    PUSH 7
    PUSH 4
    PUSH 5
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-8]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 5
    PUSH r0
    PUSH 4
    PUSH 3
    PUSH 6
    CALL f_rect
    ADD sp, 20
L41:
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_beacon]
    CMP r0, 0
    JEQ L42
    LDW r0, [fp-8]
    ADD r0, 6
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 5
    PUSH r0
    PUSH 3
    PUSH 8
    PUSH 15
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-8]
    ADD r0, 6
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 8
    PUSH r0
    PUSH 3
    PUSH 2
    PUSH 7
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-8]
    ADD r0, 4
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 13
    PUSH r0
    PUSH 7
    PUSH 1
    PUSH 6
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-8]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 2
    PUSH r0
    PUSH 5
    PUSH 3
    PUSH 9
    CALL f_rect
    ADD sp, 20
L42:
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_wreck_at]
    CMP r0, 0
    JEQ L43
    LDW r0, [fp-8]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 7
    PUSH r0
    PUSH 9
    PUSH 2
    PUSH 7
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-8]
    ADD r0, 7
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 3
    PUSH r0
    PUSH 2
    PUSH 9
    PUSH 7
    CALL f_rect
    ADD sp, 20
L43:
    MOV r0, z
L35:
    MOV sp, fp
    POP fp
    RET
f_draw_map:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, z
    STW r0, [fp-8]
L45:
    LDW r0, [fp-8]
    CMP r0, 8
    JGE L47
    MOV r0, z
    STW r0, [fp-4]
L48:
    LDW r0, [fp-4]
    CMP r0, 14
    JGE L50
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
L49:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L48
L50:
L46:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L45
L47:
    MOV r0, z
L44:
    MOV sp, fp
    POP fp
    RET
f_draw_cursor:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    MOV r0, 8
    PUSH r0
    LDW r0, [g_cur_col]
    MUL r0, 16
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
    LDW r0, [g_cur_row]
    MUL r0, 16
    STW r0, [fp-8]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 15
    PUSH 1
    PUSH 9
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 14
    PUSH r0
    PUSH 15
    PUSH 1
    PUSH 9
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 1
    PUSH 15
    PUSH 9
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 14
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 1
    PUSH 15
    PUSH 9
    CALL f_rect
    ADD sp, 20
    MOV r0, z
L51:
    MOV sp, fp
    POP fp
    RET
f_draw_boat:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    MOV r0, 8
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_boat_col]
    MUL r0, 16
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_boat_row]
    MUL r0, 16
    STW r0, [fp-8]
    LDW r0, [fp-4]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 10
    PUSH r0
    PUSH 11
    PUSH 3
    PUSH 4
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 13
    PUSH r0
    PUSH 9
    PUSH 1
    PUSH 4
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 6
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 2
    PUSH r0
    PUSH 1
    PUSH 8
    PUSH 15
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 7
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 3
    PUSH r0
    PUSH 5
    PUSH 5
    PUSH 14
    CALL f_rect
    ADD sp, 20
    MOV r0, z
L52:
    MOV sp, fp
    POP fp
    RET
f_put_val:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    LDW r0, [fp+20]
    PUSH r0
    LDW r0, [fp+16]
    PUSH r0
    LDW r0, [fp+12]
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    ADD r0, 6
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp+16]
    PUSH r0
    PUSH 30
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp+16]
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    MOV r0, z
L53:
    MOV sp, fp
    POP fp
    RET
f_draw_status:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 0
    PUSH 128
    PUSH 240
    PUSH 32
    PUSH 0
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_state]
    CMP r0, 4
    JNE L55
    PUSH 8
    PUSH 131
    MOV r0, S0
    PUSH r0
    LDW r0, [g_score]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 98
    PUSH 131
    MOV r0, S1
    PUSH r0
    LDW r0, [g_best]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    JMP L56
L55:
    PUSH 8
    PUSH 131
    MOV r0, S2
    PUSH r0
    LDW r0, [g_round_no]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 74
    PUSH 131
    MOV r0, S3
    PUSH r0
    LDW r0, [g_score]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
L56:
    LDW r0, [g_state]
    CMP r0, 1
    JNE L57
    PUSH 152
    PUSH 131
    MOV r0, S4
    PUSH r0
    LDW r0, [g_beacons_left]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 8
    PUSH 141
    MOV r0, S5
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
    PUSH 8
    PUSH 151
    MOV r0, S6
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
L57:
    LDW r0, [g_state]
    CMP r0, 2
    JNE L58
    PUSH 152
    PUSH 131
    MOV r0, S7
    PUSH r0
    LDW r0, [g_flares_left]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 8
    PUSH 141
    MOV r0, S8
    PUSH r0
    LDW r0, [g_arrived]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 74
    PUSH 141
    MOV r0, S9
    PUSH r0
    LDW r0, [g_wrecked]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 8
    PUSH 151
    MOV r0, S10
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
L58:
    LDW r0, [g_state]
    CMP r0, 3
    JLT L59
    LDW r0, [g_state]
    CMP r0, 3
    JNE L60
    PUSH 8
    PUSH 141
    MOV r0, S11
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    JMP L61
L60:
    PUSH 8
    PUSH 141
    MOV r0, S12
    PUSH r0
    PUSH 7
    CALL f_text
    ADD sp, 16
L61:
    PUSH 74
    PUSH 141
    LDW r0, [g_arrived]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    ADD r0, 6
    PUSH r0
    PUSH 141
    MOV r0, S13
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    LDW r0, [g_state]
    CMP r0, 3
    JNE L62
    PUSH 8
    PUSH 151
    MOV r0, S14
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
    JMP L63
L62:
    PUSH 8
    PUSH 151
    MOV r0, S15
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
L63:
L59:
    MOV r0, z
L54:
    MOV sp, fp
    POP fp
    RET
f_column_ok:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, z
    STW r0, [fp-4]
L65:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L67
    LDW r0, [fp-4]
    MUL r0, 14
    LDW r1, [fp+8]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_rock]
    CMP r0, 0
    JEQ L68
    MOV r0, z
    STW r0, [fp-8]
    LDW r0, [fp-4]
    CMP r0, 0
    JLE L69
    LDW r0, [fp-4]
    SUB r0, 1
    MUL r0, 14
    LDW r1, [fp+8]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_rock]
    CMP r0, 0
    JNE L69
    MOV r0, 1
    STW r0, [fp-8]
L69:
    LDW r0, [fp-4]
    CMP r0, 7
    JGE L70
    LDW r0, [fp-4]
    ADD r0, 1
    MUL r0, 14
    LDW r1, [fp+8]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_rock]
    CMP r0, 0
    JNE L70
    MOV r0, 1
    STW r0, [fp-8]
L70:
    LDW r0, [fp-8]
    CMP r0, 0
    JNE L71
    MOV r0, z
    JMP L64
L71:
L68:
L66:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L65
L67:
    MOV r0, 1
    JMP L64
    MOV r0, z
L64:
    MOV sp, fp
    POP fp
    RET
f_make_rocks:
    PUSH fp
    MOV fp, sp
    SUB sp, 16
    MOV r0, z
    STW r0, [fp-4]
    MOV r0, z
    STW r0, [fp-8]
    STW z, [fp-12]
    STW z, [fp-16]
    MOV r0, g_rock
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 448
    POP r2
    POP r1
    FILL r1, r2
L73:
    LDW r0, [fp-4]
    LDW r1, [fp+8]
    CMP r0, r1
    JGE L74
    LDW r0, [fp-8]
    CMP r0, 4000
    JGE L74
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    MOV r0, 1
    PUSH r0
    PUSH 12
    CALL f_rand
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-12]
    PUSH 8
    CALL f_rand
    ADD sp, 4
    MUL r0, 14
    LDW r1, [fp-12]
    ADD r0, r1
    STW r0, [fp-16]
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_rock]
    CMP r0, 0
    JEQ L75
    JMP L73
L75:
    LDW r0, [fp-16]
    SHL r0, 2
    MOV r2, 1
    STW r2, [r0+g_rock]
    LDW r0, [fp-12]
    PUSH r0
    CALL f_column_ok
    ADD sp, 4
    CMP r0, 0
    JEQ L76
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L77
L76:
    LDW r0, [fp-16]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_rock]
L77:
    JMP L73
L74:
    MOV r0, z
L72:
    MOV sp, fp
    POP fp
    RET
f_relight:
    PUSH fp
    MOV fp, sp
    SUB sp, 20
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    STW z, [fp-16]
    STW z, [fp-20]
    MOV r0, g_lit
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 448
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, z
    STW r0, [fp-4]
L79:
    LDW r0, [fp-4]
    CMP r0, 112
    JGE L81
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_beacon]
    CMP r0, 0
    JEQ L82
    LDW r0, [fp-4]
    MOD r0, 14
    STW r0, [fp-16]
    LDW r0, [fp-4]
    DIV r0, 14
    STW r0, [fp-20]
    MOV r0, -2
    STW r0, [fp-12]
L83:
    LDW r0, [fp-12]
    CMP r0, 2
    JGT L85
    MOV r0, -2
    STW r0, [fp-8]
L86:
    LDW r0, [fp-8]
    CMP r0, 2
    JGT L88
    LDW r0, [fp-12]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    CMP r0, 2
    JGT L89
    LDW r0, [fp-20]
    LDW r1, [fp-12]
    ADD r0, r1
    CMP r0, 0
    JLT L89
    LDW r0, [fp-20]
    LDW r1, [fp-12]
    ADD r0, r1
    CMP r0, 8
    JGE L89
    LDW r0, [fp-16]
    LDW r1, [fp-8]
    ADD r0, r1
    CMP r0, 0
    JLT L89
    LDW r0, [fp-16]
    LDW r1, [fp-8]
    ADD r0, r1
    CMP r0, 14
    JGE L89
    LDW r0, [fp-20]
    LDW r1, [fp-12]
    ADD r0, r1
    MUL r0, 14
    LDW r1, [fp-16]
    ADD r0, r1
    LDW r1, [fp-8]
    ADD r0, r1
    SHL r0, 2
    MOV r2, 1
    STW r2, [r0+g_lit]
L89:
L87:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L86
L88:
L84:
    LDW r0, [fp-12]
    ADD r0, 1
    STW r0, [fp-12]
    JMP L83
L85:
L82:
L80:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L79
L81:
    MOV r0, -2
    STW r0, [fp-12]
L90:
    LDW r0, [fp-12]
    CMP r0, 2
    JGT L92
    MOV r0, -2
    STW r0, [fp-8]
L93:
    LDW r0, [fp-8]
    CMP r0, 2
    JGT L95
    LDW r0, [fp-12]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_abs
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    CMP r0, 2
    JGT L96
    LDW r0, [fp+8]
    LDW r1, [fp-12]
    ADD r0, r1
    CMP r0, 0
    JLT L96
    LDW r0, [fp+8]
    LDW r1, [fp-12]
    ADD r0, r1
    CMP r0, 8
    JGE L96
    LDW r0, [fp+12]
    LDW r1, [fp-8]
    ADD r0, r1
    CMP r0, 0
    JLT L96
    LDW r0, [fp+12]
    LDW r1, [fp-8]
    ADD r0, r1
    CMP r0, 14
    JGE L96
    LDW r0, [fp+12]
    LDW r1, [fp-8]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp+8]
    LDW r1, [fp-12]
    ADD r0, r1
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
L96:
L94:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L93
L95:
L91:
    LDW r0, [fp-12]
    ADD r0, 1
    STW r0, [fp-12]
    JMP L90
L92:
    CALL f_draw_cursor
    MOV r0, z
L78:
    MOV sp, fp
    POP fp
    RET
f_start_day:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    MOV r0, 14
    PUSH r0
    MOV r0, 2
    PUSH r0
    LDW r0, [g_round_no]
    SUB r0, 1
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, 34
    JLE L98
    MOV r0, 34
    STW r0, [fp-4]
L98:
    LDW r0, [fp-4]
    PUSH r0
    CALL f_make_rocks
    ADD sp, 4
    MOV r0, g_beacon
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 448
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, g_lit
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 448
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, g_wreck_at
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 448
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, 5
    STW r0, [g_beacons_left]
    MOV r0, 2
    STW r0, [g_flares_left]
    MOV r0, z
    STW r0, [g_flare_steps]
    MOV r0, z
    STW r0, [g_arrived]
    MOV r0, z
    STW r0, [g_wrecked]
    MOV r0, 6
    STW r0, [g_cur_col]
    MOV r0, 4
    STW r0, [g_cur_row]
    MOV r0, 1
    STW r0, [g_state]
    PUSH 0
    CALL f_cls
    ADD sp, 4
    CALL f_draw_map
    CALL f_draw_cursor
    CALL f_draw_status
    MOV r0, z
L97:
    MOV sp, fp
    POP fp
    RET
f_new_game:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, z
    STW r0, [g_score]
    MOV r0, 1
    STW r0, [g_round_no]
    CALL f_start_day
    MOV r0, z
L99:
    MOV sp, fp
    POP fp
    RET
f_start_night:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-4]
L101:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L103
    LDW r0, [fp-4]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_boat_on]
    LDW r0, [fp-4]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_boat_wait]
L102:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L101
L103:
    MOV r0, z
    STW r0, [g_spawned]
    MOV r0, z
    STW r0, [g_step_no]
    MOV r0, z
    STW r0, [g_step_timer]
    MOV r0, 2
    STW r0, [g_state]
    CALL f_draw_map
    CALL f_draw_status
    PUSH 330
    PUSH 150
    CALL f_tone
    ADD sp, 8
    MOV r0, z
L100:
    MOV sp, fp
    POP fp
    RET
f_day_input:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    LDW r0, [g_cur_col]
    STW r0, [fp-4]
    LDW r0, [g_cur_row]
    STW r0, [fp-8]
    STW z, [fp-12]
    LDW r0, [fp+8]
    AND r0, 1
    CMP r0, 0
    JEQ L105
    LDW r0, [g_cur_row]
    CMP r0, 0
    JLE L106
    LDW r0, [g_cur_row]
    SUB r0, 1
    STW r0, [g_cur_row]
L106:
L105:
    LDW r0, [fp+8]
    AND r0, 2
    CMP r0, 0
    JEQ L107
    LDW r0, [g_cur_row]
    CMP r0, 7
    JGE L108
    LDW r0, [g_cur_row]
    ADD r0, 1
    STW r0, [g_cur_row]
L108:
L107:
    LDW r0, [fp+8]
    AND r0, 4
    CMP r0, 0
    JEQ L109
    LDW r0, [g_cur_col]
    CMP r0, 0
    JLE L110
    LDW r0, [g_cur_col]
    SUB r0, 1
    STW r0, [g_cur_col]
L110:
L109:
    LDW r0, [fp+8]
    AND r0, 8
    CMP r0, 0
    JEQ L111
    LDW r0, [g_cur_col]
    CMP r0, 13
    JGE L112
    LDW r0, [g_cur_col]
    ADD r0, 1
    STW r0, [g_cur_col]
L112:
L111:
    LDW r0, [fp-4]
    LDW r1, [g_cur_col]
    CMP r0, r1
    JNE L114
    LDW r0, [fp-8]
    LDW r1, [g_cur_row]
    CMP r0, r1
    JEQ L113
L114:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
    CALL f_draw_cursor
L113:
    LDW r0, [g_cur_row]
    MUL r0, 14
    LDW r1, [g_cur_col]
    ADD r0, r1
    STW r0, [fp-12]
    LDW r0, [fp+8]
    AND r0, 16
    CMP r0, 0
    JEQ L115
    LDW r0, [g_beacons_left]
    CMP r0, 0
    JLE L116
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_rock]
    CMP r0, 0
    JNE L116
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_beacon]
    CMP r0, 0
    JNE L116
    LDW r0, [fp-12]
    SHL r0, 2
    MOV r2, 1
    STW r2, [r0+g_beacon]
    LDW r0, [g_beacons_left]
    SUB r0, 1
    STW r0, [g_beacons_left]
    LDW r0, [g_cur_col]
    PUSH r0
    LDW r0, [g_cur_row]
    PUSH r0
    CALL f_relight
    ADD sp, 8
    PUSH 152
    PUSH 131
    MOV r0, S16
    PUSH r0
    LDW r0, [g_beacons_left]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 880
    PUSH 60
    CALL f_tone
    ADD sp, 8
    JMP L117
L116:
    PUSH 200
    PUSH 40
    CALL f_tone
    ADD sp, 8
L117:
L115:
    LDW r0, [fp+8]
    AND r0, 32
    CMP r0, 0
    JEQ L118
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_beacon]
    CMP r0, 0
    JEQ L119
    LDW r0, [fp-12]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_beacon]
    LDW r0, [g_beacons_left]
    ADD r0, 1
    STW r0, [g_beacons_left]
    LDW r0, [g_cur_col]
    PUSH r0
    LDW r0, [g_cur_row]
    PUSH r0
    CALL f_relight
    ADD sp, 8
    PUSH 152
    PUSH 131
    MOV r0, S17
    PUSH r0
    LDW r0, [g_beacons_left]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 440
    PUSH 60
    CALL f_tone
    ADD sp, 8
L119:
L118:
    LDW r0, [fp+8]
    AND r0, 64
    CMP r0, 0
    JEQ L120
    LDW r0, [g_beacons_left]
    CMP r0, 5
    JGE L121
    CALL f_start_night
    JMP L122
L121:
    PUSH 200
    PUSH 40
    CALL f_tone
    ADD sp, 8
L122:
L120:
    MOV r0, z
L104:
    MOV sp, fp
    POP fp
    RET
f_lose_boat:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+16]
    SHL r0, 2
    MOV r2, 2
    STW r2, [r0+g_boat_on]
    LDW r0, [g_wrecked]
    ADD r0, 1
    STW r0, [g_wrecked]
    LDW r0, [fp+8]
    MUL r0, 14
    LDW r1, [fp+12]
    ADD r0, r1
    SHL r0, 2
    MOV r2, 1
    STW r2, [r0+g_wreck_at]
    LDW r0, [fp+12]
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
    PUSH 74
    PUSH 141
    MOV r0, S18
    PUSH r0
    LDW r0, [g_wrecked]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 110
    PUSH 300
    CALL f_tone
    ADD sp, 8
    MOV r0, z
L123:
    MOV sp, fp
    POP fp
    RET
f_move_boat:
    PUSH fp
    MOV fp, sp
    SUB sp, 24
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_boat_col]
    STW r0, [fp-4]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_boat_row]
    STW r0, [fp-8]
    LDW r0, [fp-8]
    STW r0, [fp-12]
    LDW r0, [fp-8]
    MUL r0, 14
    LDW r1, [fp-4]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_lit]
    STW r0, [fp-16]
    MOV r0, z
    STW r0, [fp-20]
    MOV r0, z
    STW r0, [fp-24]
    LDW r0, [fp-4]
    CMP r0, 13
    JNE L125
    LDW r0, [fp+8]
    SHL r0, 2
    MOV r2, 2
    STW r2, [r0+g_boat_on]
    LDW r0, [g_arrived]
    ADD r0, 1
    STW r0, [g_arrived]
    LDW r0, [g_score]
    ADD r0, 10
    STW r0, [g_score]
    PUSH 8
    PUSH 141
    MOV r0, S19
    PUSH r0
    LDW r0, [g_arrived]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 74
    PUSH 131
    MOV r0, S20
    PUSH r0
    LDW r0, [g_score]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 990
    PUSH 120
    CALL f_tone
    ADD sp, 8
    MOV r0, z
    JMP L124
L125:
    LDW r0, [g_flare_steps]
    CMP r0, 0
    JLE L126
    MOV r0, 1
    STW r0, [fp-16]
L126:
    LDW r0, [fp-8]
    MUL r0, 14
    LDW r1, [fp-4]
    ADD r0, r1
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_rock]
    CMP r0, 0
    JEQ L127
    LDW r0, [fp-16]
    CMP r0, 0
    JNE L128
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_lose_boat
    ADD sp, 12
    MOV r0, z
    JMP L124
L128:
    LDW r0, [fp-8]
    CMP r0, 0
    JLE L129
    LDW r0, [fp-8]
    SUB r0, 1
    MUL r0, 14
    LDW r1, [fp-4]
    ADD r0, r1
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_rock]
    CMP r0, 0
    JNE L129
    MOV r0, 1
    STW r0, [fp-20]
L129:
    LDW r0, [fp-8]
    CMP r0, 7
    JGE L130
    LDW r0, [fp-8]
    ADD r0, 1
    MUL r0, 14
    LDW r1, [fp-4]
    ADD r0, r1
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_rock]
    CMP r0, 0
    JNE L130
    MOV r0, 1
    STW r0, [fp-24]
L130:
    LDW r0, [fp-20]
    CMP r0, 0
    JNE L131
    LDW r0, [fp-24]
    CMP r0, 0
    JNE L131
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_boat_wait]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_boat_wait]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_boat_wait]
    CMP r0, 3
    JLT L132
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_lose_boat
    ADD sp, 12
L132:
    MOV r0, z
    JMP L124
L131:
    LDW r0, [fp-8]
    SUB r0, 1
    STW r0, [fp-12]
    LDW r0, [fp-20]
    CMP r0, 0
    JNE L133
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-12]
L133:
    LDW r0, [fp-20]
    CMP r0, 0
    JEQ L134
    LDW r0, [fp-24]
    CMP r0, 0
    JEQ L134
    LDW r0, [fp-8]
    ADD r0, 1
    MUL r0, 14
    LDW r1, [fp-4]
    ADD r0, r1
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lit]
    CMP r0, 0
    JEQ L134
    LDW r0, [fp-8]
    SUB r0, 1
    MUL r0, 14
    LDW r1, [fp-4]
    ADD r0, r1
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lit]
    CMP r0, 0
    JNE L134
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-12]
L134:
L127:
    LDW r0, [fp+8]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_boat_wait]
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_boat_col]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r2, [fp-12]
    STW r2, [r0+g_boat_row]
    MOV r0, z
L124:
    MOV sp, fp
    POP fp
    RET
f_draw_boats:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-4]
L136:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L138
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_boat_on]
    CMP r0, 1
    JNE L139
    LDW r0, [fp-4]
    PUSH r0
    CALL f_draw_boat
    ADD sp, 4
L139:
L137:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L136
L138:
    MOV r0, z
L135:
    MOV sp, fp
    POP fp
    RET
f_end_night:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_score]
    LDW r1, [g_best]
    CMP r0, r1
    JLE L141
    LDW r0, [g_score]
    STW r0, [g_best]
L141:
    MOV r0, z
    STW r0, [g_flare_steps]
    LDW r0, [g_arrived]
    CMP r0, 5
    JLT L142
    MOV r0, 3
    STW r0, [g_state]
    PUSH 784
    PUSH 400
    CALL f_tone
    ADD sp, 8
    JMP L143
L142:
    MOV r0, 4
    STW r0, [g_state]
    PUSH 165
    PUSH 600
    CALL f_tone
    ADD sp, 8
L143:
    CALL f_draw_map
    CALL f_draw_status
    MOV r0, z
L140:
    MOV sp, fp
    POP fp
    RET
f_night_step:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-4]
L145:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L147
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_boat_on]
    CMP r0, 1
    JNE L148
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_boat_col]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_boat_row]
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
L148:
L146:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L145
L147:
    MOV r0, z
    STW r0, [fp-4]
L149:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L151
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_boat_on]
    CMP r0, 1
    JNE L152
    LDW r0, [fp-4]
    PUSH r0
    CALL f_move_boat
    ADD sp, 4
L152:
L150:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L149
L151:
    LDW r0, [g_spawned]
    CMP r0, 8
    JGE L153
    LDW r0, [g_step_no]
    MOD r0, 3
    CMP r0, 0
    JNE L153
    LDW r0, [g_spawned]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_boat_col]
    PUSH 8
    CALL f_rand
    ADD sp, 4
    PUSH r0
    LDW r0, [g_spawned]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_boat_row]
    LDW r0, [g_spawned]
    SHL r0, 2
    MOV r2, 1
    STW r2, [r0+g_boat_on]
    LDW r0, [g_spawned]
    ADD r0, 1
    STW r0, [g_spawned]
L153:
    LDW r0, [g_step_no]
    ADD r0, 1
    STW r0, [g_step_no]
    LDW r0, [g_flare_steps]
    CMP r0, 0
    JLE L154
    LDW r0, [g_flare_steps]
    SUB r0, 1
    STW r0, [g_flare_steps]
    LDW r0, [g_flare_steps]
    CMP r0, 0
    JNE L155
    CALL f_draw_map
L155:
L154:
    LDW r0, [g_arrived]
    LDW r1, [g_wrecked]
    ADD r0, r1
    CMP r0, 8
    JLT L156
    CALL f_end_night
    MOV r0, z
    JMP L144
L156:
    CALL f_draw_boats
    MOV r0, z
L144:
    MOV sp, fp
    POP fp
    RET
f_night_tick:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    AND r0, 16
    CMP r0, 0
    JEQ L158
    LDW r0, [g_flares_left]
    CMP r0, 0
    JLE L159
    LDW r0, [g_flare_steps]
    CMP r0, 0
    JNE L159
    LDW r0, [g_flares_left]
    SUB r0, 1
    STW r0, [g_flares_left]
    MOV r0, 3
    STW r0, [g_flare_steps]
    CALL f_draw_map
    CALL f_draw_boats
    PUSH 152
    PUSH 131
    MOV r0, S21
    PUSH r0
    LDW r0, [g_flares_left]
    PUSH r0
    CALL f_put_val
    ADD sp, 16
    PUSH 1320
    PUSH 200
    CALL f_tone
    ADD sp, 8
L159:
L158:
    LDW r0, [g_step_timer]
    ADD r0, 1
    STW r0, [g_step_timer]
    LDW r0, [g_step_timer]
    CMP r0, 20
    JLT L160
    MOV r0, z
    STW r0, [g_step_timer]
    CALL f_night_step
L160:
    MOV r0, z
L157:
    MOV sp, fp
    POP fp
    RET
f_show_title:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, z
    STW r0, [g_state]
    PUSH 0
    CALL f_cls
    ADD sp, 4
    PUSH 0
    PUSH 0
    PUSH 240
    PUSH 34
    PUSH 1
    CALL f_rect
    ADD sp, 20
    PUSH 113
    PUSH 9
    PUSH 3
    PUSH 10
    PUSH 15
    CALL f_rect
    ADD sp, 20
    PUSH 113
    PUSH 12
    PUSH 3
    PUSH 3
    PUSH 7
    CALL f_rect
    ADD sp, 20
    PUSH 111
    PUSH 4
    PUSH 7
    PUSH 5
    PUSH 9
    CALL f_rect
    ADD sp, 20
    PUSH 20
    PUSH 7
    PUSH 80
    PUSH 1
    PUSH 9
    CALL f_rect
    ADD sp, 20
    PUSH 129
    PUSH 7
    PUSH 80
    PUSH 1
    PUSH 9
    CALL f_rect
    ADD sp, 20
    PUSH 84
    PUSH 23
    MOV r0, S22
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 44
    MOV r0, S23
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 56
    MOV r0, S24
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 68
    MOV r0, S25
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 80
    MOV r0, S26
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 92
    MOV r0, S27
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 104
    MOV r0, S28
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 128
    MOV r0, S29
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 146
    MOV r0, S30
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
L161:
    MOV sp, fp
    POP fp
    RET
f_main:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, z
    STW r0, [g_best]
    MOV r0, z
    STW r0, [g_hold]
    CALL f_keys
    STW r0, [g_prev_keys]
    CALL f_show_title
L163:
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
    AND r0, 15
    CMP r0, 0
    JEQ L165
    LDW r0, [fp-4]
    AND r0, 15
    PUSH r0
    LDW r0, [g_prev_keys]
    AND r0, 15
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L165
    LDW r0, [g_hold]
    ADD r0, 1
    STW r0, [g_hold]
    LDW r0, [g_hold]
    CMP r0, 16
    JLT L166
    LDW r0, [g_hold]
    AND r0, 3
    CMP r0, 0
    JNE L166
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp-4]
    AND r0, 15
    MOV r1, r0
    POP r0
    OR r0, r1
    STW r0, [fp-8]
L166:
    JMP L167
L165:
    MOV r0, z
    STW r0, [g_hold]
L167:
    LDW r0, [fp-4]
    STW r0, [g_prev_keys]
    LDW r0, [g_state]
    CMP r0, 0
    JNE L168
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L169
    CALL f_new_game
    JMP L170
L169:
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L171
    MOV r0, z
    JMP L162
L171:
L170:
    JMP L172
L168:
    LDW r0, [g_state]
    CMP r0, 1
    JNE L173
    LDW r0, [fp-8]
    PUSH r0
    CALL f_day_input
    ADD sp, 4
    JMP L174
L173:
    LDW r0, [g_state]
    CMP r0, 2
    JNE L175
    LDW r0, [fp-8]
    PUSH r0
    CALL f_night_tick
    ADD sp, 4
    JMP L176
L175:
    LDW r0, [g_state]
    CMP r0, 3
    JNE L177
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L178
    LDW r0, [g_round_no]
    ADD r0, 1
    STW r0, [g_round_no]
    CALL f_start_day
L178:
    JMP L179
L177:
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L180
    CALL f_new_game
    JMP L181
L180:
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L182
    MOV r0, z
    JMP L162
L182:
L181:
L179:
L176:
L174:
L172:
    CALL f_frame
    JMP L163
L164:
    MOV r0, z
    JMP L162
    MOV r0, z
L162:
    MOV sp, fp
    POP fp
    RET
.align 4
g_score:
    .zero 4
g_state:
    .zero 4
g_round_no:
    .zero 4
g_arrived:
    .zero 4
g_wrecked:
    .zero 4
g_beacons_left:
    .zero 4
g_flares_left:
    .zero 4
g_cur_col:
    .zero 4
g_cur_row:
    .zero 4
g_rock:
    .zero 448
g_lit:
    .zero 448
g_beacon:
    .zero 448
g_best:
    .zero 4
g_flare_steps:
    .zero 4
g_wreck_at:
    .zero 448
g_boat_col:
    .zero 32
g_boat_row:
    .zero 32
g_boat_on:
    .zero 32
g_boat_wait:
    .zero 32
g_spawned:
    .zero 4
g_step_no:
    .zero 4
g_step_timer:
    .zero 4
g_prev_keys:
    .zero 4
g_hold:
    .zero 4
S0:
    .byte 83, 99, 111, 114, 101, 0
S1:
    .byte 66, 101, 115, 116, 0
S2:
    .byte 82, 111, 117, 110, 100, 0
S3:
    .byte 83, 99, 111, 114, 101, 0
S4:
    .byte 66, 101, 97, 99, 111, 110, 115, 0
S5:
    .byte 65, 114, 114, 111, 119, 115, 32, 109, 111, 118, 101, 46, 32, 90, 32, 112, 108, 97, 99, 101, 115, 46, 32, 88, 32, 114, 101, 109, 111, 118, 101, 115, 46, 0
S6:
    .byte 69, 110, 116, 101, 114, 32, 115, 116, 97, 114, 116, 115, 32, 116, 104, 101, 32, 110, 105, 103, 104, 116, 46, 0
S7:
    .byte 70, 108, 97, 114, 101, 115, 0
S8:
    .byte 72, 111, 109, 101, 0
S9:
    .byte 76, 111, 115, 116, 0
S10:
    .byte 90, 32, 102, 105, 114, 101, 115, 32, 97, 32, 102, 108, 97, 114, 101, 46, 32, 53, 32, 98, 111, 97, 116, 115, 32, 109, 117, 115, 116, 32, 97, 114, 114, 105, 118, 101, 46, 0
S11:
    .byte 82, 111, 117, 110, 100, 32, 119, 111, 110, 46, 0
S12:
    .byte 71, 97, 109, 101, 32, 111, 118, 101, 114, 46, 0
S13:
    .byte 111, 102, 32, 56, 32, 98, 111, 97, 116, 115, 32, 97, 114, 114, 105, 118, 101, 100, 46, 0
S14:
    .byte 80, 114, 101, 115, 115, 32, 90, 32, 102, 111, 114, 32, 116, 104, 101, 32, 110, 101, 120, 116, 32, 114, 111, 117, 110, 100, 46, 0
S15:
    .byte 90, 32, 112, 108, 97, 121, 115, 32, 97, 103, 97, 105, 110, 46, 32, 88, 32, 113, 117, 105, 116, 115, 46, 0
S16:
    .byte 66, 101, 97, 99, 111, 110, 115, 0
S17:
    .byte 66, 101, 97, 99, 111, 110, 115, 0
S18:
    .byte 76, 111, 115, 116, 0
S19:
    .byte 72, 111, 109, 101, 0
S20:
    .byte 83, 99, 111, 114, 101, 0
S21:
    .byte 70, 108, 97, 114, 101, 115, 0
S22:
    .byte 66, 69, 65, 67, 79, 78, 32, 78, 73, 71, 72, 84, 0
S23:
    .byte 68, 97, 121, 58, 32, 112, 108, 97, 99, 101, 32, 53, 32, 98, 101, 97, 99, 111, 110, 115, 32, 111, 110, 32, 116, 104, 101, 32, 115, 101, 97, 46, 0
S24:
    .byte 65, 32, 98, 101, 97, 99, 111, 110, 32, 108, 105, 103, 104, 116, 115, 32, 99, 101, 108, 108, 115, 32, 117, 112, 32, 116, 111, 32, 50, 32, 115, 116, 101, 112, 115, 46, 0
S25:
    .byte 78, 105, 103, 104, 116, 58, 32, 56, 32, 98, 111, 97, 116, 115, 32, 115, 97, 105, 108, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 108, 101, 102, 116, 46, 0
S26:
    .byte 65, 32, 98, 111, 97, 116, 32, 111, 110, 32, 97, 32, 108, 105, 116, 32, 99, 101, 108, 108, 32, 115, 116, 101, 101, 114, 115, 32, 112, 97, 115, 116, 32, 114, 111, 99, 107, 115, 46, 0
S27:
    .byte 73, 110, 32, 116, 104, 101, 32, 100, 97, 114, 107, 32, 105, 116, 32, 104, 105, 116, 115, 32, 116, 104, 101, 32, 114, 111, 99, 107, 32, 97, 104, 101, 97, 100, 46, 0
S28:
    .byte 90, 32, 102, 105, 114, 101, 115, 32, 97, 32, 102, 108, 97, 114, 101, 46, 32, 53, 32, 98, 111, 97, 116, 115, 32, 109, 117, 115, 116, 32, 97, 114, 114, 105, 118, 101, 46, 0
S29:
    .byte 65, 114, 114, 111, 119, 115, 32, 109, 111, 118, 101, 46, 32, 90, 32, 112, 108, 97, 99, 101, 115, 46, 32, 88, 32, 114, 101, 109, 111, 118, 101, 115, 46, 0
S30:
    .byte 80, 114, 101, 115, 115, 32, 90, 32, 116, 111, 32, 115, 116, 97, 114, 116, 46, 32, 80, 114, 101, 115, 115, 32, 88, 32, 116, 111, 32, 113, 117, 105, 116, 46, 0
