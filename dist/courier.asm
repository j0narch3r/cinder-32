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
f_load_level:
    PUSH fp
    MOV fp, sp
    SUB sp, 20
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    STW z, [fp-16]
    STW z, [fp-20]
    MOV r0, z
    STW r0, [g_parcels_left]
    MOV r0, z
    STW r0, [fp-8]
L36:
    LDW r0, [fp-8]
    CMP r0, 8
    JGE L38
    LDW r0, [g_level]
    SUB r0, 1
    MUL r0, 8
    LDW r1, [fp-8]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_maps]
    STW r0, [fp-20]
    MOV r0, z
    STW r0, [fp-4]
L39:
    LDW r0, [fp-4]
    CMP r0, 9
    JGE L41
    LDW r0, [fp-20]
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    STW r0, [fp-12]
    LDW r0, [fp-8]
    MUL r0, 9
    LDW r1, [fp-4]
    ADD r0, r1
    STW r0, [fp-16]
    LDW r0, [fp-16]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_grid]
    LDW r0, [fp-12]
    CMP r0, 35
    JNE L42
    LDW r0, [fp-16]
    SHL r0, 2
    MOV r2, 1
    STW r2, [r0+g_grid]
    JMP L43
L42:
    LDW r0, [fp-12]
    CMP r0, 70
    JNE L44
    LDW r0, [fp-16]
    SHL r0, 2
    MOV r2, 2
    STW r2, [r0+g_grid]
    JMP L45
L44:
    LDW r0, [fp-12]
    CMP r0, 112
    JNE L46
    LDW r0, [fp-16]
    SHL r0, 2
    MOV r2, 3
    STW r2, [r0+g_grid]
    LDW r0, [g_parcels_left]
    ADD r0, 1
    STW r0, [g_parcels_left]
    JMP L47
L46:
    LDW r0, [fp-12]
    CMP r0, 94
    JNE L48
    LDW r0, [fp-4]
    STW r0, [g_rx]
    LDW r0, [fp-8]
    STW r0, [g_ry]
    MOV r0, z
    STW r0, [g_rdir]
    JMP L49
L48:
    LDW r0, [fp-12]
    CMP r0, 62
    JNE L50
    LDW r0, [fp-4]
    STW r0, [g_rx]
    LDW r0, [fp-8]
    STW r0, [g_ry]
    MOV r0, 1
    STW r0, [g_rdir]
    JMP L51
L50:
    LDW r0, [fp-12]
    CMP r0, 118
    JNE L52
    LDW r0, [fp-4]
    STW r0, [g_rx]
    LDW r0, [fp-8]
    STW r0, [g_ry]
    MOV r0, 2
    STW r0, [g_rdir]
    JMP L53
L52:
    LDW r0, [fp-12]
    CMP r0, 60
    JNE L54
    LDW r0, [fp-4]
    STW r0, [g_rx]
    LDW r0, [fp-8]
    STW r0, [g_ry]
    MOV r0, 3
    STW r0, [g_rdir]
L54:
L53:
L51:
L49:
L47:
L45:
L43:
L40:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L39
L41:
L37:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L36
L38:
    LDW r0, [g_parcels_left]
    STW r0, [g_nparcels]
    MOV r0, z
L35:
    MOV sp, fp
    POP fp
    RET
f_wall_ahead:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    LDW r0, [g_rx]
    PUSH r0
    LDW r0, [g_rdir]
    SHL r0, 2
    LDW r0, [r0+g_dir_dx]
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
    LDW r0, [g_ry]
    PUSH r0
    LDW r0, [g_rdir]
    SHL r0, 2
    LDW r0, [r0+g_dir_dy]
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-8]
    LDW r0, [fp-4]
    CMP r0, 0
    JLT L57
    LDW r0, [fp-4]
    CMP r0, 9
    JGE L57
    LDW r0, [fp-8]
    CMP r0, 0
    JLT L57
    LDW r0, [fp-8]
    CMP r0, 8
    JLT L56
L57:
    MOV r0, 1
    JMP L55
L56:
    LDW r0, [fp-8]
    MUL r0, 9
    LDW r1, [fp-4]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_grid]
    CMP r0, 1
    SEQ r0
    JMP L55
    MOV r0, z
L55:
    MOV sp, fp
    POP fp
    RET
f_goal_met:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_nparcels]
    CMP r0, 0
    JLE L59
    LDW r0, [g_parcels_left]
    CMP r0, 0
    SEQ r0
    JMP L58
L59:
    LDW r0, [g_ry]
    MUL r0, 9
    LDW r1, [g_rx]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_grid]
    CMP r0, 2
    SEQ r0
    JMP L58
    MOV r0, z
L58:
    MOV sp, fp
    POP fp
    RET
f_check_blocks:
    PUSH fp
    MOV fp, sp
    SUB sp, 52
    MOV r0, z
    STW r0, [fp-44]
    STW z, [fp-48]
    STW z, [fp-52]
    MOV r0, z
    STW r0, [fp-48]
L61:
    LDW r0, [fp-48]
    LDW r1, [g_nprog]
    CMP r0, r1
    JGE L63
    LDW r0, [fp-48]
    SHL r0, 2
    MOV r2, -1
    STW r2, [r0+g_match]
    LDW r0, [fp-48]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    CMP r0, 3
    JLT L64
    LDW r0, [fp-48]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    CMP r0, 7
    JGT L64
    LDW r0, [fp-44]
    SHL r0, 2
    ADD r0, fp
    LDW r2, [fp-48]
    STW r2, [r0-40]
    LDW r0, [fp-44]
    ADD r0, 1
    STW r0, [fp-44]
    JMP L65
L64:
    LDW r0, [fp-48]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    CMP r0, 8
    JNE L66
    LDW r0, [fp-44]
    CMP r0, 0
    JNE L67
    MOV r0, z
    JMP L60
L67:
    LDW r0, [fp-44]
    SUB r0, 1
    STW r0, [fp-44]
    LDW r0, [fp-44]
    SHL r0, 2
    ADD r0, fp
    LDW r0, [r0-40]
    STW r0, [fp-52]
    LDW r0, [fp-52]
    SHL r0, 2
    LDW r2, [fp-48]
    STW r2, [r0+g_match]
    LDW r0, [fp-48]
    SHL r0, 2
    LDW r2, [fp-52]
    STW r2, [r0+g_match]
L66:
L65:
L62:
    LDW r0, [fp-48]
    ADD r0, 1
    STW r0, [fp-48]
    JMP L61
L63:
    LDW r0, [fp-44]
    CMP r0, 0
    SEQ r0
    JMP L60
    MOV r0, z
L60:
    MOV sp, fp
    POP fp
    RET
f_set_indent:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-8]
    MOV r0, z
    STW r0, [fp-4]
L69:
    LDW r0, [fp-4]
    LDW r1, [g_nprog]
    CMP r0, r1
    JGE L71
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    CMP r0, 8
    JNE L72
    LDW r0, [fp-8]
    CMP r0, 0
    JLE L72
    LDW r0, [fp-8]
    SUB r0, 1
    STW r0, [fp-8]
L72:
    LDW r0, [fp-8]
    PUSH r0
    PUSH 5
    CALL f_min
    ADD sp, 8
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_indent]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    CMP r0, 3
    JLT L73
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    CMP r0, 7
    JGT L73
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
L73:
L70:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L69
L71:
    MOV r0, z
L68:
    MOV sp, fp
    POP fp
    RET
f_draw_star:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+16]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp+12]
    PUSH r0
    PUSH 1
    PUSH 7
    LDW r0, [fp+8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 7
    PUSH 1
    LDW r0, [fp+8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 1
    PUSH r0
    PUSH 3
    PUSH 5
    LDW r0, [fp+8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 2
    PUSH r0
    PUSH 5
    PUSH 3
    LDW r0, [fp+8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    MOV r0, z
L74:
    MOV sp, fp
    POP fp
    RET
f_draw_stars:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-4]
L76:
    LDW r0, [fp-4]
    CMP r0, 3
    JGE L78
    LDW r0, [fp-4]
    LDW r1, [fp+8]
    CMP r0, r1
    JGE L79
    LDW r0, [fp+16]
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 9
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp+12]
    PUSH r0
    PUSH 9
    CALL f_draw_star
    ADD sp, 12
    JMP L80
L79:
    LDW r0, [fp+16]
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 9
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp+12]
    PUSH r0
    PUSH 5
    CALL f_draw_star
    ADD sp, 12
L80:
L77:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L76
L78:
    LDW r0, [fp+16]
    ADD r0, 27
    JMP L75
    MOV r0, z
L75:
    MOV sp, fp
    POP fp
    RET
f_draw_robot:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    MOV r0, 4
    PUSH r0
    LDW r0, [g_rx]
    MUL r0, 14
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
    MOV r0, 12
    PUSH r0
    LDW r0, [g_ry]
    MUL r0, 14
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-8]
    LDW r0, [fp-4]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 3
    PUSH r0
    PUSH 9
    PUSH 9
    PUSH 6
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 4
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 4
    PUSH r0
    PUSH 7
    PUSH 7
    PUSH 15
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 6
    PUSH r0
    PUSH 2
    PUSH 2
    PUSH 1
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 8
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 6
    PUSH r0
    PUSH 2
    PUSH 2
    PUSH 1
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_rdir]
    CMP r0, 0
    JNE L82
    LDW r0, [fp-4]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 1
    PUSH r0
    PUSH 5
    PUSH 2
    PUSH 9
    CALL f_rect
    ADD sp, 20
    JMP L83
L82:
    LDW r0, [g_rdir]
    CMP r0, 1
    JNE L84
    LDW r0, [fp-4]
    ADD r0, 12
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 5
    PUSH r0
    PUSH 2
    PUSH 5
    PUSH 9
    CALL f_rect
    ADD sp, 20
    JMP L85
L84:
    LDW r0, [g_rdir]
    CMP r0, 2
    JNE L86
    LDW r0, [fp-4]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 12
    PUSH r0
    PUSH 5
    PUSH 2
    PUSH 9
    CALL f_rect
    ADD sp, 20
    JMP L87
L86:
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 5
    PUSH r0
    PUSH 2
    PUSH 5
    PUSH 9
    CALL f_rect
    ADD sp, 20
L87:
L85:
L83:
    MOV r0, z
L81:
    MOV sp, fp
    POP fp
    RET
f_draw_cell:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    MOV r0, 4
    PUSH r0
    LDW r0, [fp+12]
    MUL r0, 14
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
    MOV r0, 12
    PUSH r0
    LDW r0, [fp+8]
    MUL r0, 14
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-8]
    LDW r0, [fp+8]
    MUL r0, 9
    LDW r1, [fp+12]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_grid]
    STW r0, [fp-12]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 14
    PUSH 14
    PUSH 0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-12]
    CMP r0, 1
    JNE L89
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 1
    PUSH r0
    PUSH 13
    PUSH 13
    PUSH 4
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 7
    PUSH r0
    PUSH 13
    PUSH 1
    PUSH 0
    CALL f_rect
    ADD sp, 20
    JMP L90
L89:
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 1
    PUSH r0
    PUSH 13
    PUSH 13
    PUSH 5
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-12]
    CMP r0, 2
    JNE L91
    LDW r0, [fp-4]
    ADD r0, 4
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 3
    PUSH r0
    PUSH 1
    PUSH 10
    PUSH 15
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 3
    PUSH r0
    PUSH 7
    PUSH 5
    PUSH 7
    CALL f_rect
    ADD sp, 20
    JMP L92
L91:
    LDW r0, [fp-12]
    CMP r0, 3
    JNE L93
    LDW r0, [fp-4]
    ADD r0, 4
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 5
    PUSH r0
    PUSH 7
    PUSH 7
    PUSH 8
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 7
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 5
    PUSH r0
    PUSH 1
    PUSH 7
    PUSH 14
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    ADD r0, 4
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 8
    PUSH r0
    PUSH 7
    PUSH 1
    PUSH 14
    CALL f_rect
    ADD sp, 20
L93:
L92:
L90:
    LDW r0, [fp+12]
    LDW r1, [g_rx]
    CMP r0, r1
    JNE L94
    LDW r0, [fp+8]
    LDW r1, [g_ry]
    CMP r0, r1
    JNE L94
    CALL f_draw_robot
L94:
    MOV r0, z
L88:
    MOV sp, fp
    POP fp
    RET
f_draw_grid:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, z
    STW r0, [fp-8]
L96:
    LDW r0, [fp-8]
    CMP r0, 8
    JGE L98
    MOV r0, z
    STW r0, [fp-4]
L99:
    LDW r0, [fp-4]
    CMP r0, 9
    JGE L101
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
L100:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L99
L101:
L97:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L96
L98:
    PUSH 4
    PUSH 124
    PUSH 127
    PUSH 1
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 130
    PUSH 12
    PUSH 1
    PUSH 113
    PUSH 0
    CALL f_rect
    ADD sp, 20
    MOV r0, z
L95:
    MOV sp, fp
    POP fp
    RET
f_draw_row:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    MOV r0, 22
    PUSH r0
    LDW r0, [fp+8]
    MUL r0, 9
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
    LDW r0, [fp+8]
    SUB r0, 1
    STW r0, [fp-8]
    MOV r0, 15
    STW r0, [fp-12]
    PUSH 138
    LDW r0, [fp-4]
    PUSH r0
    PUSH 100
    PUSH 9
    PUSH 1
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+8]
    CMP r0, 0
    JNE L103
    PUSH 146
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    MOV r0, S149
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
    JMP L104
L103:
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [g_nprog]
    ADD r0, 1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L105
    PUSH 146
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    MOV r0, S150
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
    JMP L106
L105:
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    CMP r0, 3
    JLT L107
    MOV r0, 14
    STW r0, [fp-12]
L107:
    LDW r0, [fp-8]
    LDW r1, [g_hl]
    CMP r0, r1
    JNE L108
    PUSH 144
    LDW r0, [fp-4]
    PUSH r0
    PUSH 94
    PUSH 9
    LDW r0, [g_hl_color]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    MOV r0, z
    STW r0, [fp-12]
L108:
    MOV r0, 146
    PUSH r0
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_indent]
    MUL r0, 6
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    SHL r0, 2
    LDW r0, [r0+g_kind_name]
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    CALL f_text
    ADD sp, 16
L106:
L104:
    LDW r0, [g_state]
    CMP r0, 1
    JNE L109
    LDW r0, [fp+8]
    LDW r1, [g_cursor]
    CMP r0, r1
    JNE L109
    PUSH 138
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    MOV r0, S151
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
L109:
    MOV r0, z
L102:
    MOV sp, fp
    POP fp
    RET
f_draw_list:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    CALL f_set_indent
    PUSH 138
    PUSH 12
    PUSH 100
    PUSH 118
    PUSH 1
    CALL f_rect
    ADD sp, 20
    PUSH 138
    PUSH 12
    MOV r0, S152
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    PUSH 12
    LDW r0, [g_nprog]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    PUSH 12
    MOV r0, S153
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    PUSH 12
    LDW r0, [g_level]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lv_limit]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    MOV r0, z
    STW r0, [fp-4]
L111:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [g_nprog]
    ADD r0, 1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGT L113
    LDW r0, [fp-4]
    PUSH r0
    CALL f_draw_row
    ADD sp, 4
L112:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L111
L113:
    MOV r0, z
L110:
    MOV sp, fp
    POP fp
    RET
f_draw_line_a:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 0
    PUSH 132
    PUSH 240
    PUSH 9
    PUSH 1
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_state]
    CMP r0, 1
    JNE L115
    LDW r0, [g_msg]
    CMP r0, 1
    JNE L116
    PUSH 4
    PUSH 133
    MOV r0, S154
    PUSH r0
    PUSH 13
    CALL f_text
    ADD sp, 16
    JMP L117
L116:
    LDW r0, [g_msg]
    CMP r0, 2
    JNE L118
    PUSH 4
    PUSH 133
    MOV r0, S155
    PUSH r0
    PUSH 13
    CALL f_text
    ADD sp, 16
    JMP L119
L118:
    LDW r0, [g_msg]
    CMP r0, 3
    JNE L120
    PUSH 4
    PUSH 133
    MOV r0, S156
    PUSH r0
    PUSH 13
    CALL f_text
    ADD sp, 16
    JMP L121
L120:
    PUSH 4
    PUSH 133
    LDW r0, [g_level]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lv_hint]
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
L121:
L119:
L117:
    JMP L122
L115:
    LDW r0, [g_state]
    CMP r0, 2
    JNE L123
    PUSH 4
    PUSH 133
    MOV r0, S157
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 133
    MOV r0, 300
    LDW r1, [g_steps]
    SUB r0, r1
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    JMP L124
L123:
    LDW r0, [g_state]
    CMP r0, 3
    JNE L125
    LDW r0, [g_fail]
    CMP r0, 1
    JNE L126
    PUSH 4
    PUSH 133
    MOV r0, S158
    PUSH r0
    PUSH 13
    CALL f_text
    ADD sp, 16
    JMP L127
L126:
    LDW r0, [g_fail]
    CMP r0, 2
    JNE L128
    PUSH 4
    PUSH 133
    MOV r0, S159
    PUSH r0
    PUSH 13
    CALL f_text
    ADD sp, 16
    JMP L129
L128:
    PUSH 4
    PUSH 133
    MOV r0, S160
    PUSH r0
    PUSH 13
    CALL f_text
    ADD sp, 16
L129:
L127:
    JMP L130
L125:
    LDW r0, [g_state]
    CMP r0, 4
    JNE L131
    PUSH 4
    PUSH 133
    MOV r0, S161
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 133
    LDW r0, [g_nprog]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 133
    MOV r0, S162
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    ADD r0, 8
    PUSH r0
    PUSH 133
    LDW r0, [g_last_stars]
    PUSH r0
    CALL f_draw_stars
    ADD sp, 12
L131:
L130:
L124:
L122:
    MOV r0, z
L114:
    MOV sp, fp
    POP fp
    RET
f_draw_help:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 0
    PUSH 141
    PUSH 240
    PUSH 19
    PUSH 1
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_state]
    CMP r0, 1
    JNE L133
    LDW r0, [g_cursor]
    PUSH r0
    LDW r0, [g_nprog]
    ADD r0, 1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L134
    PUSH 4
    PUSH 142
    MOV r0, S163
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 4
    PUSH 151
    MOV r0, S164
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    JMP L135
L134:
    PUSH 4
    PUSH 142
    MOV r0, S165
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 4
    PUSH 151
    MOV r0, S166
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
L135:
    JMP L136
L133:
    LDW r0, [g_state]
    CMP r0, 2
    JNE L137
    PUSH 4
    PUSH 142
    MOV r0, S167
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 4
    PUSH 151
    MOV r0, S168
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    JMP L138
L137:
    LDW r0, [g_state]
    CMP r0, 3
    JNE L139
    PUSH 4
    PUSH 142
    MOV r0, S169
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 4
    PUSH 151
    MOV r0, S170
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    JMP L140
L139:
    LDW r0, [g_state]
    CMP r0, 4
    JNE L141
    PUSH 4
    PUSH 142
    MOV r0, S171
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 4
    PUSH 151
    MOV r0, S172
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
L141:
L140:
L138:
L136:
    MOV r0, z
L132:
    MOV sp, fp
    POP fp
    RET
f_draw_level:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 1
    CALL f_cls
    ADD sp, 4
    PUSH 4
    PUSH 2
    MOV r0, S173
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
    STW r0, [fp-4]
    LDW r0, [fp-4]
    ADD r0, 12
    PUSH r0
    PUSH 2
    LDW r0, [g_level]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lv_name]
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 196
    PUSH 2
    MOV r0, S174
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 2
    LDW r0, [g_level]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lv_best]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    CALL f_draw_grid
    CALL f_draw_list
    CALL f_draw_line_a
    CALL f_draw_help
    MOV r0, z
L142:
    MOV sp, fp
    POP fp
    RET
f_draw_title_level:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 198
    PUSH 110
    PUSH 18
    PUSH 8
    PUSH 1
    CALL f_rect
    ADD sp, 20
    PUSH 198
    PUSH 110
    LDW r0, [g_level]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    MOV r0, z
L143:
    MOV sp, fp
    POP fp
    RET
f_draw_title:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 1
    CALL f_cls
    ADD sp, 4
    PUSH 87
    PUSH 4
    MOV r0, S175
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 17
    MOV r0, S176
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 26
    MOV r0, S177
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 35
    MOV r0, S178
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 44
    MOV r0, S179
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 53
    MOV r0, S180
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 62
    MOV r0, S181
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 71
    MOV r0, S182
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 80
    MOV r0, S183
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 89
    MOV r0, S184
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 110
    MOV r0, S185
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 122
    MOV r0, S186
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    PUSH 3
    PUSH 134
    MOV r0, S187
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    CALL f_draw_title_level
    MOV r0, z
L144:
    MOV sp, fp
    POP fp
    RET
f_draw_end:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    PUSH 1
    CALL f_cls
    ADD sp, 4
    PUSH 69
    PUSH 6
    MOV r0, S188
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    MOV r0, z
    STW r0, [fp-4]
L146:
    LDW r0, [fp-4]
    LDW r1, [g_nlevels]
    CMP r0, r1
    JGE L148
    MOV r0, 24
    PUSH r0
    LDW r0, [fp-4]
    DIV r0, 7
    MUL r0, 108
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-8]
    MOV r0, 24
    PUSH r0
    LDW r0, [fp-4]
    MOD r0, 7
    MUL r0, 11
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-12]
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    MOV r0, S189
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    LDW r0, [fp-8]
    ADD r0, 18
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_stars]
    PUSH r0
    CALL f_draw_stars
    ADD sp, 12
L147:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L146
L148:
    PUSH 24
    PUSH 108
    MOV r0, S190
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    PUSH 108
    LDW r0, [g_total_stars]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    PUSH 108
    MOV r0, S191
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    PUSH 108
    LDW r0, [g_nlevels]
    MUL r0, 3
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    PUSH 108
    MOV r0, S192
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    LDW r0, [g_total_stars]
    PUSH r0
    LDW r0, [g_nlevels]
    MUL r0, 3
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L149
    PUSH 24
    PUSH 122
    MOV r0, S193
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    JMP L150
L149:
    PUSH 24
    PUSH 122
    MOV r0, S194
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
L150:
    PUSH 24
    PUSH 142
    MOV r0, S195
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
L145:
    MOV sp, fp
    POP fp
    RET
f_go_title:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, z
    STW r0, [g_state]
    MOV r0, -1
    STW r0, [g_hl]
    CALL f_draw_title
    MOV r0, z
L151:
    MOV sp, fp
    POP fp
    RET
f_go_editor:
    PUSH fp
    MOV fp, sp
; no locals
    CALL f_load_level
    MOV r0, 1
    STW r0, [g_state]
    MOV r0, -1
    STW r0, [g_hl]
    MOV r0, z
    STW r0, [g_msg]
    CALL f_draw_level
    MOV r0, z
L152:
    MOV sp, fp
    POP fp
    RET
f_start_level:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, z
    STW r0, [g_nprog]
    MOV r0, z
    STW r0, [g_cursor]
    CALL f_go_editor
    MOV r0, z
L153:
    MOV sp, fp
    POP fp
    RET
f_refuse:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    STW r0, [g_msg]
    PUSH 180
    PUSH 60
    CALL f_tone
    ADD sp, 8
    CALL f_draw_line_a
    MOV r0, z
L154:
    MOV sp, fp
    POP fp
    RET
f_set_hl:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    LDW r0, [g_hl]
    STW r0, [fp-4]
    LDW r0, [fp+12]
    STW r0, [g_hl]
    LDW r0, [fp+8]
    STW r0, [g_hl_color]
    LDW r0, [fp-4]
    CMP r0, 0
    JLT L156
    LDW r0, [fp-4]
    LDW r1, [g_nprog]
    CMP r0, r1
    JGE L156
    LDW r0, [fp-4]
    ADD r0, 1
    PUSH r0
    CALL f_draw_row
    ADD sp, 4
L156:
    LDW r0, [fp+12]
    CMP r0, 0
    JLT L157
    LDW r0, [fp+12]
    LDW r1, [g_nprog]
    CMP r0, r1
    JGE L157
    LDW r0, [fp+12]
    LDW r1, [fp-4]
    CMP r0, r1
    JEQ L157
    LDW r0, [fp+12]
    ADD r0, 1
    PUSH r0
    CALL f_draw_row
    ADD sp, 4
L157:
    MOV r0, z
L155:
    MOV sp, fp
    POP fp
    RET
f_start_run:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_nprog]
    CMP r0, 0
    JNE L159
    PUSH 3
    CALL f_refuse
    ADD sp, 4
    MOV r0, z
    JMP L158
L159:
    CALL f_check_blocks
    CMP r0, 0
    JNE L160
    PUSH 2
    CALL f_refuse
    ADD sp, 4
    MOV r0, z
    JMP L158
L160:
    MOV r0, 2
    STW r0, [g_state]
    MOV r0, z
    STW r0, [g_pc]
    MOV r0, z
    STW r0, [g_steps]
    MOV r0, z
    STW r0, [g_fail]
    MOV r0, 1
    STW r0, [g_stepmode]
    MOV r0, z
    STW r0, [g_wait_frames]
    MOV r0, z
    STW r0, [g_hl]
    MOV r0, 9
    STW r0, [g_hl_color]
    LDW r0, [g_cursor]
    PUSH r0
    CALL f_draw_row
    ADD sp, 4
    LDW r0, [g_cursor]
    CMP r0, 1
    JEQ L161
    PUSH 1
    CALL f_draw_row
    ADD sp, 4
L161:
    CALL f_draw_line_a
    CALL f_draw_help
    MOV r0, z
L158:
    MOV sp, fp
    POP fp
    RET
f_run_failed:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    STW r0, [g_fail]
    MOV r0, 3
    STW r0, [g_state]
    LDW r0, [fp+8]
    CMP r0, 1
    JNE L163
    PUSH 110
    PUSH 400
    CALL f_tone
    ADD sp, 8
    JMP L164
L163:
    PUSH 150
    PUSH 300
    CALL f_tone
    ADD sp, 8
L164:
    LDW r0, [g_pc]
    LDW r1, [g_nprog]
    CMP r0, r1
    JGE L165
    LDW r0, [g_pc]
    PUSH r0
    PUSH 7
    CALL f_set_hl
    ADD sp, 8
    JMP L166
L165:
    PUSH -1
    PUSH 7
    CALL f_set_hl
    ADD sp, 8
L166:
    CALL f_draw_line_a
    CALL f_draw_help
    MOV r0, z
L162:
    MOV sp, fp
    POP fp
    RET
f_level_solved:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    MOV r0, 1
    STW r0, [fp-4]
    LDW r0, [g_nprog]
    PUSH r0
    LDW r0, [g_level]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lv_best]
    ADD r0, 1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGT L168
    MOV r0, 2
    STW r0, [fp-4]
L168:
    LDW r0, [g_nprog]
    PUSH r0
    LDW r0, [g_level]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lv_best]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGT L169
    MOV r0, 3
    STW r0, [fp-4]
L169:
    LDW r0, [fp-4]
    STW r0, [g_last_stars]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [g_level]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_stars]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L170
    LDW r0, [g_level]
    SUB r0, 1
    SHL r0, 2
    LDW r2, [fp-4]
    STW r2, [r0+g_stars]
L170:
    LDW r0, [g_solved_count]
    ADD r0, 1
    STW r0, [g_solved_count]
    MOV r0, 4
    STW r0, [g_state]
    PUSH -1
    PUSH 9
    CALL f_set_hl
    ADD sp, 8
    MOV r0, z
    STW r0, [g_tune_at]
    MOV r0, z
    STW r0, [g_tune_wait]
    CALL f_draw_line_a
    CALL f_draw_help
    MOV r0, z
L167:
    MOV sp, fp
    POP fp
    RET
f_do_step:
    PUSH fp
    MOV fp, sp
    SUB sp, 16
    LDW r0, [g_pc]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    STW r0, [fp-4]
    STW z, [fp-8]
    LDW r0, [g_rx]
    STW r0, [fp-12]
    LDW r0, [g_ry]
    STW r0, [fp-16]
    LDW r0, [g_steps]
    ADD r0, 1
    STW r0, [g_steps]
    MOV r0, 5
    STW r0, [g_wait_frames]
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L172
    CALL f_wall_ahead
    CMP r0, 0
    JEQ L173
    PUSH 1
    CALL f_run_failed
    ADD sp, 4
    MOV r0, z
    JMP L171
L173:
    LDW r0, [g_rx]
    PUSH r0
    LDW r0, [g_rdir]
    SHL r0, 2
    LDW r0, [r0+g_dir_dx]
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_rx]
    LDW r0, [g_ry]
    PUSH r0
    LDW r0, [g_rdir]
    SHL r0, 2
    LDW r0, [r0+g_dir_dy]
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_ry]
    LDW r0, [g_ry]
    MUL r0, 9
    LDW r1, [g_rx]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_grid]
    CMP r0, 3
    JNE L174
    LDW r0, [g_ry]
    MUL r0, 9
    LDW r1, [g_rx]
    ADD r0, r1
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_grid]
    LDW r0, [g_parcels_left]
    SUB r0, 1
    STW r0, [g_parcels_left]
    PUSH 880
    PUSH 40
    CALL f_tone
    ADD sp, 8
    JMP L175
L174:
    PUSH 660
    PUSH 25
    CALL f_tone
    ADD sp, 8
L175:
    LDW r0, [fp-12]
    PUSH r0
    LDW r0, [fp-16]
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
    LDW r0, [g_rx]
    PUSH r0
    LDW r0, [g_ry]
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
    LDW r0, [g_pc]
    ADD r0, 1
    STW r0, [g_pc]
    MOV r0, 12
    STW r0, [g_wait_frames]
    JMP L176
L172:
    LDW r0, [fp-4]
    CMP r0, 1
    JEQ L178
    LDW r0, [fp-4]
    CMP r0, 2
    JNE L177
L178:
    LDW r0, [fp-4]
    CMP r0, 1
    JNE L179
    LDW r0, [g_rdir]
    ADD r0, 3
    MOD r0, 4
    STW r0, [g_rdir]
    JMP L180
L179:
    LDW r0, [g_rdir]
    ADD r0, 1
    MOD r0, 4
    STW r0, [g_rdir]
L180:
    PUSH 520
    PUSH 25
    CALL f_tone
    ADD sp, 8
    LDW r0, [g_rx]
    PUSH r0
    LDW r0, [g_ry]
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
    LDW r0, [g_pc]
    ADD r0, 1
    STW r0, [g_pc]
    MOV r0, 12
    STW r0, [g_wait_frames]
    JMP L181
L177:
    LDW r0, [fp-4]
    CMP r0, 6
    JGT L182
    LDW r0, [fp-4]
    SUB r0, 1
    PUSH r0
    LDW r0, [g_pc]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_count]
    PUSH 330
    PUSH 15
    CALL f_tone
    ADD sp, 8
    LDW r0, [g_pc]
    ADD r0, 1
    STW r0, [g_pc]
    JMP L183
L182:
    LDW r0, [fp-4]
    CMP r0, 7
    JNE L184
    PUSH 330
    PUSH 15
    CALL f_tone
    ADD sp, 8
    CALL f_wall_ahead
    CMP r0, 0
    JEQ L185
    LDW r0, [g_pc]
    ADD r0, 1
    STW r0, [g_pc]
    JMP L186
L185:
    LDW r0, [g_pc]
    SHL r0, 2
    LDW r0, [r0+g_match]
    ADD r0, 1
    STW r0, [g_pc]
L186:
    JMP L187
L184:
    LDW r0, [g_pc]
    SHL r0, 2
    LDW r0, [r0+g_match]
    STW r0, [fp-8]
    PUSH 330
    PUSH 15
    CALL f_tone
    ADD sp, 8
    LDW r0, [g_pc]
    ADD r0, 1
    STW r0, [g_pc]
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_prog]
    CMP r0, 7
    JEQ L188
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_count]
    SUB r0, 1
    PUSH r0
    LDW r0, [fp-8]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_count]
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_count]
    CMP r0, 0
    JLE L189
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [g_pc]
L189:
L188:
L187:
L183:
L181:
L176:
    CALL f_goal_met
    CMP r0, 0
    JEQ L190
    CALL f_level_solved
    MOV r0, z
    JMP L171
L190:
    LDW r0, [g_pc]
    LDW r1, [g_nprog]
    CMP r0, r1
    JLT L191
    PUSH 2
    CALL f_run_failed
    ADD sp, 4
    MOV r0, z
    JMP L171
L191:
    LDW r0, [g_steps]
    CMP r0, 300
    JLT L192
    PUSH 3
    CALL f_run_failed
    ADD sp, 4
    MOV r0, z
    JMP L171
L192:
    LDW r0, [g_pc]
    PUSH r0
    PUSH 9
    CALL f_set_hl
    ADD sp, 8
    PUSH 52
    PUSH 133
    PUSH 24
    PUSH 8
    PUSH 1
    CALL f_rect
    ADD sp, 20
    PUSH 52
    PUSH 133
    MOV r0, 300
    LDW r1, [g_steps]
    SUB r0, r1
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    MOV r0, z
L171:
    MOV sp, fp
    POP fp
    RET
f_play_tune:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_tune_at]
    CMP r0, 0
    JGE L194
    MOV r0, z
    JMP L193
L194:
    LDW r0, [g_tune_wait]
    CMP r0, 0
    JLE L195
    LDW r0, [g_tune_wait]
    SUB r0, 1
    STW r0, [g_tune_wait]
    MOV r0, z
    JMP L193
L195:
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
    JLT L196
    MOV r0, -1
    STW r0, [g_tune_at]
L196:
    MOV r0, z
L193:
    MOV sp, fp
    POP fp
    RET
f_move_cursor:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    LDW r0, [g_cursor]
    STW r0, [fp-4]
    LDW r0, [fp+8]
    CMP r0, 0
    JLT L199
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [g_nprog]
    ADD r0, 1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L198
L199:
    MOV r0, z
    JMP L197
L198:
    LDW r0, [fp+8]
    STW r0, [g_cursor]
    LDW r0, [fp-4]
    PUSH r0
    CALL f_draw_row
    ADD sp, 4
    LDW r0, [fp+8]
    PUSH r0
    CALL f_draw_row
    ADD sp, 4
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [g_nprog]
    ADD r0, 1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JEQ L201
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [g_nprog]
    ADD r0, 1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L200
L201:
    CALL f_draw_help
L200:
    MOV r0, z
L197:
    MOV sp, fp
    POP fp
    RET
f_edit_keys:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    LDW r0, [fp+8]
    CMP r0, 0
    JNE L203
    MOV r0, z
    JMP L202
L203:
    LDW r0, [g_msg]
    CMP r0, 0
    JEQ L204
    MOV r0, z
    STW r0, [g_msg]
    CALL f_draw_line_a
L204:
    LDW r0, [fp+8]
    AND r0, 1
    CMP r0, 0
    JEQ L205
    LDW r0, [g_cursor]
    SUB r0, 1
    PUSH r0
    CALL f_move_cursor
    ADD sp, 4
    JMP L206
L205:
    LDW r0, [fp+8]
    AND r0, 2
    CMP r0, 0
    JEQ L207
    LDW r0, [g_cursor]
    ADD r0, 1
    PUSH r0
    CALL f_move_cursor
    ADD sp, 4
    JMP L208
L207:
    LDW r0, [fp+8]
    AND r0, 16
    CMP r0, 0
    JEQ L209
    LDW r0, [g_cursor]
    PUSH r0
    LDW r0, [g_nprog]
    ADD r0, 1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L210
    CALL f_go_title
    MOV r0, z
    JMP L202
L210:
    LDW r0, [g_nprog]
    PUSH r0
    LDW r0, [g_level]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_lv_limit]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLT L211
    PUSH 1
    CALL f_refuse
    ADD sp, 4
    MOV r0, z
    JMP L202
L211:
    LDW r0, [g_nprog]
    STW r0, [fp-4]
L212:
    LDW r0, [fp-4]
    LDW r1, [g_cursor]
    CMP r0, r1
    JLE L214
    LDW r0, [fp-4]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_prog]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_prog]
L213:
    LDW r0, [fp-4]
    SUB r0, 1
    STW r0, [fp-4]
    JMP L212
L214:
    LDW r0, [g_cursor]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_prog]
    LDW r0, [g_nprog]
    ADD r0, 1
    STW r0, [g_nprog]
    LDW r0, [g_cursor]
    ADD r0, 1
    STW r0, [g_cursor]
    PUSH 440
    PUSH 20
    CALL f_tone
    ADD sp, 8
    CALL f_draw_list
    JMP L215
L209:
    LDW r0, [fp+8]
    AND r0, 32
    CMP r0, 0
    JEQ L216
    LDW r0, [g_cursor]
    CMP r0, 1
    JLT L218
    LDW r0, [g_cursor]
    LDW r1, [g_nprog]
    CMP r0, r1
    JLE L217
L218:
    MOV r0, z
    JMP L202
L217:
    LDW r0, [g_cursor]
    SUB r0, 1
    STW r0, [fp-4]
L219:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [g_nprog]
    SUB r0, 1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGE L221
    LDW r0, [fp-4]
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_prog]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_prog]
L220:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L219
L221:
    LDW r0, [g_nprog]
    SUB r0, 1
    STW r0, [g_nprog]
    LDW r0, [g_cursor]
    LDW r1, [g_nprog]
    CMP r0, r1
    JLE L222
    LDW r0, [g_nprog]
    STW r0, [g_cursor]
L222:
    PUSH 300
    PUSH 20
    CALL f_tone
    ADD sp, 8
    CALL f_draw_list
    JMP L223
L216:
    LDW r0, [fp+8]
    AND r0, 12
    CMP r0, 0
    JEQ L224
    LDW r0, [g_cursor]
    CMP r0, 1
    JLT L226
    LDW r0, [g_cursor]
    LDW r1, [g_nprog]
    CMP r0, r1
    JLE L225
L226:
    MOV r0, z
    JMP L202
L225:
    LDW r0, [fp+8]
    AND r0, 4
    CMP r0, 0
    JEQ L227
    LDW r0, [g_cursor]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_prog]
    ADD r0, 9
    SUB r0, 1
    MOD r0, 9
    PUSH r0
    LDW r0, [g_cursor]
    SUB r0, 1
    SHL r0, 2
    POP r2
    STW r2, [r0+g_prog]
    JMP L228
L227:
    LDW r0, [g_cursor]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_prog]
    ADD r0, 1
    MOD r0, 9
    PUSH r0
    LDW r0, [g_cursor]
    SUB r0, 1
    SHL r0, 2
    POP r2
    STW r2, [r0+g_prog]
L228:
    CALL f_draw_list
    JMP L229
L224:
    LDW r0, [fp+8]
    AND r0, 64
    CMP r0, 0
    JEQ L230
    CALL f_start_run
L230:
L229:
L223:
L215:
L208:
L206:
    MOV r0, z
L202:
    MOV sp, fp
    POP fp
    RET
f_run_keys:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    AND r0, 32
    CMP r0, 0
    JEQ L232
    CALL f_go_editor
    MOV r0, z
    JMP L231
L232:
    LDW r0, [fp+8]
    AND r0, 64
    CMP r0, 0
    JEQ L233
    MOV r0, z
    STW r0, [g_stepmode]
    MOV r0, z
    STW r0, [g_wait_frames]
L233:
    LDW r0, [fp+8]
    AND r0, 16
    CMP r0, 0
    JEQ L234
    MOV r0, 1
    STW r0, [g_stepmode]
    CALL f_do_step
    MOV r0, z
    JMP L231
L234:
    LDW r0, [g_stepmode]
    CMP r0, 0
    JNE L235
    LDW r0, [g_wait_frames]
    CMP r0, 0
    JLE L236
    LDW r0, [g_wait_frames]
    SUB r0, 1
    STW r0, [g_wait_frames]
    JMP L237
L236:
    CALL f_do_step
L237:
L235:
    MOV r0, z
L231:
    MOV sp, fp
    POP fp
    RET
f_main:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    CALL f_draw_title
    CALL f_keys
    STW r0, [g_prev_keys]
L239:
    CALL f_frame
L241:
    CALL f_getc
    CMP r0, 0
    JEQ L242
    JMP L241
L242:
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
    JNE L243
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L244
    MOV r0, z
    JMP L238
L244:
    LDW r0, [fp-8]
    AND r0, 4
    CMP r0, 0
    JEQ L245
    LDW r0, [g_level]
    LDW r1, [g_nlevels]
    ADD r0, r1
    SUB r0, 2
    LDW r1, [g_nlevels]
    MOD r0, r1
    ADD r0, 1
    STW r0, [g_level]
    CALL f_draw_title_level
L245:
    LDW r0, [fp-8]
    AND r0, 8
    CMP r0, 0
    JEQ L246
    LDW r0, [g_level]
    LDW r1, [g_nlevels]
    MOD r0, r1
    ADD r0, 1
    STW r0, [g_level]
    CALL f_draw_title_level
L246:
    LDW r0, [fp-8]
    AND r0, 80
    CMP r0, 0
    JEQ L247
    CALL f_start_level
L247:
    JMP L248
L243:
    LDW r0, [g_state]
    CMP r0, 1
    JNE L249
    LDW r0, [fp-8]
    PUSH r0
    CALL f_edit_keys
    ADD sp, 4
    JMP L250
L249:
    LDW r0, [g_state]
    CMP r0, 2
    JNE L251
    LDW r0, [fp-8]
    PUSH r0
    CALL f_run_keys
    ADD sp, 4
    JMP L252
L251:
    LDW r0, [g_state]
    CMP r0, 3
    JNE L253
    LDW r0, [fp-8]
    AND r0, 64
    CMP r0, 0
    JEQ L254
    CALL f_go_title
    JMP L255
L254:
    LDW r0, [fp-8]
    AND r0, 48
    CMP r0, 0
    JEQ L256
    CALL f_go_editor
L256:
L255:
    JMP L257
L253:
    LDW r0, [g_state]
    CMP r0, 4
    JNE L258
    LDW r0, [fp-8]
    AND r0, 64
    CMP r0, 0
    JEQ L259
    CALL f_go_title
    JMP L260
L259:
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L261
    CALL f_go_editor
    JMP L262
L261:
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L263
    LDW r0, [g_level]
    LDW r1, [g_nlevels]
    CMP r0, r1
    JGE L264
    LDW r0, [g_level]
    ADD r0, 1
    STW r0, [g_level]
    CALL f_start_level
    JMP L265
L264:
    MOV r0, z
    STW r0, [g_total_stars]
    MOV r0, z
    STW r0, [fp-12]
L266:
    LDW r0, [fp-12]
    LDW r1, [g_nlevels]
    CMP r0, r1
    JGE L268
    LDW r0, [g_total_stars]
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_stars]
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_total_stars]
L267:
    LDW r0, [fp-12]
    ADD r0, 1
    STW r0, [fp-12]
    JMP L266
L268:
    MOV r0, 5
    STW r0, [g_state]
    CALL f_draw_end
L265:
L263:
L262:
L260:
    JMP L269
L258:
    LDW r0, [fp-8]
    AND r0, 80
    CMP r0, 0
    JEQ L270
    CALL f_go_title
L270:
L269:
L257:
L252:
L250:
L248:
    JMP L239
L240:
    MOV r0, z
L238:
    MOV sp, fp
    POP fp
    RET
.align 4
g_nlevels:
    .word 14
g_maps:
    .word S0, S1, S2, S3, S4, S5, S6, S7, S8, S9, S10, S11, S12, S13, S14, S15
    .word S16, S17, S18, S19, S20, S21, S22, S23, S24, S25, S26, S27, S28, S29, S30, S31
    .word S32, S33, S34, S35, S36, S37, S38, S39, S40, S41, S42, S43, S44, S45, S46, S47
    .word S48, S49, S50, S51, S52, S53, S54, S55, S56, S57, S58, S59, S60, S61, S62, S63
    .word S64, S65, S66, S67, S68, S69, S70, S71, S72, S73, S74, S75, S76, S77, S78, S79
    .word S80, S81, S82, S83, S84, S85, S86, S87, S88, S89, S90, S91, S92, S93, S94, S95
    .word S96, S97, S98, S99, S100, S101, S102, S103, S104, S105, S106, S107, S108, S109, S110, S111
g_lv_limit:
    .word 5, 7, 9, 4, 6, 8, 7, 8, 6, 10, 10, 9, 8, 10
g_lv_best:
    .word 3, 5, 7, 3, 4, 6, 5, 6, 6, 8, 8, 8, 7, 9
g_lv_name:
    .word S112, S113, S114, S115, S116, S117, S118, S119, S120, S121, S122, S123, S124, S125
g_lv_hint:
    .word S126, S127, S128, S129, S130, S131, S132, S133, S134, S135, S136, S137, S138, S139
g_kind_name:
    .word S140, S141, S142, S143, S144, S145, S146, S147, S148
g_dir_dx:
    .word 0, 1, 0, -1
g_dir_dy:
    .word -1, 0, 1, 0
g_state:
    .zero 4
g_level:
    .word 1
g_prog:
    .zero 40
g_nprog:
    .zero 4
g_cursor:
    .zero 4
g_msg:
    .zero 4
g_grid:
    .zero 288
g_rx:
    .zero 4
g_ry:
    .zero 4
g_rdir:
    .zero 4
g_parcels_left:
    .zero 4
g_pc:
    .zero 4
g_steps:
    .zero 4
g_stepmode:
    .zero 4
g_fail:
    .zero 4
g_last_stars:
    .zero 4
g_stars:
    .zero 56
g_solved_count:
    .zero 4
g_total_stars:
    .zero 4
g_nparcels:
    .zero 4
g_match:
    .zero 40
g_count:
    .zero 40
g_indent:
    .zero 40
g_hl:
    .word -1
g_hl_color:
    .zero 4
g_wait_frames:
    .zero 4
g_prev_keys:
    .zero 4
g_tune_at:
    .word -1
g_tune_wait:
    .zero 4
g_tune:
    .word 523, 659, 784, 1047
S0:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S1:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S2:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S3:
    .byte 35, 35, 62, 46, 46, 70, 35, 35, 35, 0
S4:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S5:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S6:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S7:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S8:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S9:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S10:
    .byte 35, 35, 62, 46, 46, 35, 35, 35, 35, 0
S11:
    .byte 35, 35, 35, 35, 46, 35, 35, 35, 35, 0
S12:
    .byte 35, 35, 35, 35, 70, 35, 35, 35, 35, 0
S13:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S14:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S15:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S16:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S17:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S18:
    .byte 35, 35, 35, 35, 46, 70, 35, 35, 35, 0
S19:
    .byte 35, 35, 35, 35, 46, 35, 35, 35, 35, 0
S20:
    .byte 35, 35, 62, 46, 46, 35, 35, 35, 35, 0
S21:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S22:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S23:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S24:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S25:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S26:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S27:
    .byte 35, 62, 46, 46, 46, 46, 70, 35, 35, 0
S28:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S29:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S30:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S31:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S32:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S33:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S34:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S35:
    .byte 62, 46, 46, 46, 46, 46, 46, 46, 70, 0
S36:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S37:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S38:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S39:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S40:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S41:
    .byte 35, 35, 35, 35, 35, 35, 46, 70, 35, 0
S42:
    .byte 35, 35, 35, 35, 35, 46, 46, 35, 35, 0
S43:
    .byte 35, 35, 35, 35, 46, 46, 35, 35, 35, 0
S44:
    .byte 35, 35, 35, 46, 46, 35, 35, 35, 35, 0
S45:
    .byte 35, 35, 62, 46, 35, 35, 35, 35, 35, 0
S46:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S47:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S48:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S49:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S50:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S51:
    .byte 35, 35, 35, 112, 46, 112, 35, 35, 35, 0
S52:
    .byte 35, 35, 35, 46, 35, 46, 35, 35, 35, 0
S53:
    .byte 35, 35, 35, 62, 46, 112, 35, 35, 35, 0
S54:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S55:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S56:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S57:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S58:
    .byte 35, 35, 112, 46, 46, 46, 112, 35, 35, 0
S59:
    .byte 35, 35, 46, 35, 35, 35, 46, 35, 35, 0
S60:
    .byte 35, 35, 46, 35, 35, 35, 46, 35, 35, 0
S61:
    .byte 35, 35, 46, 35, 35, 35, 46, 35, 35, 0
S62:
    .byte 35, 35, 62, 46, 46, 46, 112, 35, 35, 0
S63:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S64:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S65:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S66:
    .byte 35, 35, 70, 46, 35, 35, 35, 35, 35, 0
S67:
    .byte 35, 35, 35, 46, 35, 35, 35, 35, 35, 0
S68:
    .byte 35, 35, 35, 46, 35, 35, 35, 35, 35, 0
S69:
    .byte 35, 35, 62, 46, 35, 35, 35, 35, 35, 0
S70:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S71:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S72:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S73:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S74:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S75:
    .byte 35, 35, 35, 35, 46, 70, 35, 35, 35, 0
S76:
    .byte 35, 35, 35, 46, 46, 35, 35, 35, 35, 0
S77:
    .byte 35, 46, 46, 46, 35, 35, 35, 35, 35, 0
S78:
    .byte 62, 46, 35, 35, 35, 35, 35, 35, 35, 0
S79:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S80:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S81:
    .byte 35, 46, 46, 46, 46, 46, 46, 35, 35, 0
S82:
    .byte 35, 46, 35, 35, 35, 35, 46, 35, 35, 0
S83:
    .byte 35, 46, 35, 46, 70, 35, 46, 35, 35, 0
S84:
    .byte 35, 46, 35, 46, 35, 35, 46, 35, 35, 0
S85:
    .byte 35, 46, 35, 46, 46, 46, 46, 35, 35, 0
S86:
    .byte 35, 94, 35, 35, 35, 35, 35, 35, 35, 0
S87:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S88:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S89:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S90:
    .byte 35, 112, 46, 46, 46, 46, 112, 35, 35, 0
S91:
    .byte 35, 46, 35, 35, 35, 35, 46, 35, 35, 0
S92:
    .byte 35, 46, 35, 35, 35, 35, 112, 35, 35, 0
S93:
    .byte 35, 62, 46, 46, 46, 112, 112, 35, 35, 0
S94:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S95:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S96:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S97:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S98:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S99:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S100:
    .byte 35, 70, 46, 46, 46, 46, 35, 35, 35, 0
S101:
    .byte 35, 35, 35, 35, 35, 46, 35, 35, 35, 0
S102:
    .byte 35, 62, 46, 46, 46, 46, 35, 35, 35, 0
S103:
    .byte 35, 35, 35, 35, 35, 35, 35, 35, 35, 0
S104:
    .byte 46, 46, 46, 46, 46, 46, 46, 46, 46, 0
S105:
    .byte 46, 35, 35, 35, 35, 35, 35, 35, 46, 0
S106:
    .byte 46, 35, 46, 46, 46, 46, 46, 35, 46, 0
S107:
    .byte 46, 35, 46, 35, 35, 35, 46, 35, 46, 0
S108:
    .byte 46, 35, 46, 35, 70, 46, 46, 35, 46, 0
S109:
    .byte 46, 35, 46, 35, 35, 35, 35, 35, 46, 0
S110:
    .byte 46, 35, 46, 46, 46, 46, 46, 46, 46, 0
S111:
    .byte 94, 35, 35, 35, 35, 35, 35, 35, 35, 0
S112:
    .byte 71, 111, 32, 102, 111, 114, 119, 97, 114, 100, 0
S113:
    .byte 84, 117, 114, 110, 32, 114, 105, 103, 104, 116, 0
S114:
    .byte 76, 101, 102, 116, 32, 97, 110, 100, 32, 114, 105, 103, 104, 116, 0
S115:
    .byte 82, 101, 112, 101, 97, 116, 0
S116:
    .byte 76, 111, 110, 103, 32, 114, 111, 97, 100, 0
S117:
    .byte 83, 116, 97, 105, 114, 115, 0
S118:
    .byte 80, 97, 114, 99, 101, 108, 115, 0
S119:
    .byte 82, 111, 117, 110, 100, 32, 116, 104, 101, 32, 98, 108, 111, 99, 107, 0
S120:
    .byte 73, 102, 32, 119, 97, 108, 108, 0
S121:
    .byte 85, 110, 101, 118, 101, 110, 32, 115, 116, 97, 105, 114, 115, 0
S122:
    .byte 83, 112, 105, 114, 97, 108, 0
S123:
    .byte 82, 105, 110, 103, 32, 114, 111, 97, 100, 0
S124:
    .byte 68, 111, 117, 98, 108, 101, 32, 115, 116, 101, 112, 0
S125:
    .byte 84, 104, 101, 32, 108, 111, 110, 103, 32, 119, 97, 121, 0
S126:
    .byte 82, 101, 97, 99, 104, 32, 116, 104, 101, 32, 102, 108, 97, 103, 46, 32, 70, 79, 82, 87, 65, 82, 68, 32, 109, 111, 118, 101, 115, 32, 111, 110, 101, 32, 99, 101, 108, 108, 46, 0
S127:
    .byte 82, 73, 71, 72, 84, 32, 116, 117, 114, 110, 115, 32, 116, 104, 101, 32, 114, 111, 98, 111, 116, 32, 111, 110, 32, 105, 116, 115, 32, 99, 101, 108, 108, 46, 0
S128:
    .byte 76, 69, 70, 84, 32, 116, 117, 114, 110, 115, 32, 116, 104, 101, 32, 111, 116, 104, 101, 114, 32, 119, 97, 121, 46, 0
S129:
    .byte 82, 69, 80, 69, 65, 84, 32, 53, 44, 32, 70, 79, 82, 87, 65, 82, 68, 44, 32, 69, 78, 68, 32, 109, 111, 118, 101, 115, 32, 53, 32, 99, 101, 108, 108, 115, 46, 0
S130:
    .byte 65, 32, 82, 69, 80, 69, 65, 84, 32, 99, 97, 110, 32, 104, 111, 108, 100, 32, 116, 119, 111, 32, 99, 111, 109, 109, 97, 110, 100, 115, 46, 0
S131:
    .byte 80, 117, 116, 32, 116, 104, 101, 32, 116, 117, 114, 110, 115, 32, 105, 110, 115, 105, 100, 101, 32, 116, 104, 101, 32, 82, 69, 80, 69, 65, 84, 46, 0
S132:
    .byte 80, 105, 99, 107, 32, 117, 112, 32, 101, 118, 101, 114, 121, 32, 112, 97, 114, 99, 101, 108, 46, 0
S133:
    .byte 65, 32, 82, 69, 80, 69, 65, 84, 32, 99, 97, 110, 32, 104, 111, 108, 100, 32, 97, 110, 111, 116, 104, 101, 114, 32, 82, 69, 80, 69, 65, 84, 46, 0
S134:
    .byte 82, 101, 112, 101, 97, 116, 32, 73, 70, 32, 87, 65, 76, 76, 44, 32, 76, 69, 70, 84, 44, 32, 69, 78, 68, 44, 32, 70, 79, 82, 87, 65, 82, 68, 46, 0
S135:
    .byte 65, 110, 32, 73, 70, 32, 87, 65, 76, 76, 32, 99, 97, 110, 32, 104, 111, 108, 100, 32, 116, 104, 114, 101, 101, 32, 99, 111, 109, 109, 97, 110, 100, 115, 46, 0
S136:
    .byte 80, 117, 116, 32, 97, 32, 82, 69, 80, 69, 65, 84, 32, 53, 32, 105, 110, 115, 105, 100, 101, 32, 97, 32, 82, 69, 80, 69, 65, 84, 32, 52, 46, 0
S137:
    .byte 84, 104, 101, 32, 115, 105, 100, 101, 115, 32, 104, 97, 118, 101, 32, 100, 105, 102, 102, 101, 114, 101, 110, 116, 32, 108, 101, 110, 103, 116, 104, 115, 46, 0
S138:
    .byte 67, 104, 101, 99, 107, 32, 102, 111, 114, 32, 97, 32, 119, 97, 108, 108, 32, 101, 118, 101, 114, 121, 32, 115, 101, 99, 111, 110, 100, 32, 99, 101, 108, 108, 46, 0
S139:
    .byte 84, 104, 101, 32, 102, 105, 114, 115, 116, 32, 115, 105, 100, 101, 32, 104, 97, 115, 32, 97, 110, 32, 111, 100, 100, 32, 108, 101, 110, 103, 116, 104, 46, 0
S140:
    .byte 70, 79, 82, 87, 65, 82, 68, 0
S141:
    .byte 76, 69, 70, 84, 0
S142:
    .byte 82, 73, 71, 72, 84, 0
S143:
    .byte 82, 69, 80, 69, 65, 84, 32, 50, 0
S144:
    .byte 82, 69, 80, 69, 65, 84, 32, 51, 0
S145:
    .byte 82, 69, 80, 69, 65, 84, 32, 52, 0
S146:
    .byte 82, 69, 80, 69, 65, 84, 32, 53, 0
S147:
    .byte 73, 70, 32, 87, 65, 76, 76, 0
S148:
    .byte 69, 78, 68, 0
S149:
    .byte 83, 84, 65, 82, 84, 0
S150:
    .byte 84, 73, 84, 76, 69, 32, 83, 67, 82, 69, 69, 78, 0
S151:
    .byte 62, 0
S152:
    .byte 76, 73, 78, 69, 83, 32, 0
S153:
    .byte 47, 0
S154:
    .byte 84, 104, 101, 32, 108, 105, 115, 116, 32, 105, 115, 32, 102, 117, 108, 108, 46, 32, 88, 32, 100, 101, 108, 101, 116, 101, 115, 32, 97, 32, 108, 105, 110, 101, 46, 0
S155:
    .byte 69, 97, 99, 104, 32, 82, 69, 80, 69, 65, 84, 32, 97, 110, 100, 32, 73, 70, 32, 87, 65, 76, 76, 32, 110, 101, 101, 100, 115, 32, 111, 110, 101, 32, 69, 78, 68, 46, 0
S156:
    .byte 84, 104, 101, 32, 108, 105, 115, 116, 32, 105, 115, 32, 101, 109, 112, 116, 121, 46, 32, 90, 47, 83, 112, 97, 99, 101, 32, 97, 100, 100, 115, 32, 97, 32, 108, 105, 110, 101, 46, 0
S157:
    .byte 66, 97, 116, 116, 101, 114, 121, 32, 0
S158:
    .byte 84, 104, 101, 32, 114, 111, 98, 111, 116, 32, 104, 105, 116, 32, 97, 32, 119, 97, 108, 108, 46, 32, 84, 104, 101, 32, 114, 117, 110, 32, 102, 97, 105, 108, 101, 100, 46, 0
S159:
    .byte 84, 104, 101, 32, 108, 105, 115, 116, 32, 101, 110, 100, 101, 100, 32, 98, 101, 102, 111, 114, 101, 32, 116, 104, 101, 32, 103, 111, 97, 108, 46, 0
S160:
    .byte 84, 104, 101, 32, 98, 97, 116, 116, 101, 114, 121, 32, 105, 115, 32, 101, 109, 112, 116, 121, 46, 32, 84, 104, 101, 32, 114, 117, 110, 32, 102, 97, 105, 108, 101, 100, 46, 0
S161:
    .byte 83, 111, 108, 118, 101, 100, 32, 119, 105, 116, 104, 32, 0
S162:
    .byte 32, 108, 105, 110, 101, 115, 46, 0
S163:
    .byte 90, 47, 83, 112, 97, 99, 101, 32, 103, 111, 101, 115, 32, 98, 97, 99, 107, 32, 116, 111, 32, 116, 104, 101, 32, 116, 105, 116, 108, 101, 32, 115, 99, 114, 101, 101, 110, 46, 0
S164:
    .byte 85, 112, 32, 109, 111, 118, 101, 115, 32, 98, 97, 99, 107, 32, 116, 111, 32, 116, 104, 101, 32, 108, 105, 115, 116, 46, 0
S165:
    .byte 85, 112, 47, 68, 111, 119, 110, 32, 109, 111, 118, 101, 32, 32, 76, 101, 102, 116, 47, 82, 105, 103, 104, 116, 32, 99, 104, 97, 110, 103, 101, 32, 97, 32, 108, 105, 110, 101, 0
S166:
    .byte 90, 47, 83, 112, 97, 99, 101, 32, 97, 100, 100, 32, 32, 88, 32, 100, 101, 108, 101, 116, 101, 32, 32, 69, 110, 116, 101, 114, 32, 115, 116, 97, 114, 116, 0
S167:
    .byte 69, 110, 116, 101, 114, 32, 114, 117, 110, 32, 32, 90, 47, 83, 112, 97, 99, 101, 32, 111, 110, 101, 32, 115, 116, 101, 112, 32, 32, 88, 32, 115, 116, 111, 112, 0
S168:
    .byte 84, 104, 101, 32, 114, 117, 110, 32, 115, 116, 111, 112, 115, 32, 97, 116, 32, 116, 104, 101, 32, 103, 111, 97, 108, 46, 0
S169:
    .byte 90, 47, 83, 112, 97, 99, 101, 32, 111, 114, 32, 88, 32, 103, 111, 101, 115, 32, 98, 97, 99, 107, 32, 116, 111, 32, 116, 104, 101, 32, 108, 105, 115, 116, 46, 0
S170:
    .byte 69, 110, 116, 101, 114, 32, 103, 111, 101, 115, 32, 116, 111, 32, 116, 104, 101, 32, 116, 105, 116, 108, 101, 32, 115, 99, 114, 101, 101, 110, 46, 0
S171:
    .byte 90, 47, 83, 112, 97, 99, 101, 32, 110, 101, 120, 116, 32, 108, 101, 118, 101, 108, 32, 32, 88, 32, 101, 100, 105, 116, 32, 97, 103, 97, 105, 110, 0
S172:
    .byte 69, 110, 116, 101, 114, 32, 103, 111, 101, 115, 32, 116, 111, 32, 116, 104, 101, 32, 116, 105, 116, 108, 101, 32, 115, 99, 114, 101, 101, 110, 46, 0
S173:
    .byte 76, 69, 86, 69, 76, 32, 0
S174:
    .byte 66, 69, 83, 84, 32, 0
S175:
    .byte 84, 73, 78, 32, 67, 79, 85, 82, 73, 69, 82, 0
S176:
    .byte 87, 114, 105, 116, 101, 32, 97, 32, 108, 105, 115, 116, 32, 111, 102, 32, 99, 111, 109, 109, 97, 110, 100, 115, 32, 102, 111, 114, 32, 116, 104, 101, 32, 114, 111, 98, 111, 116, 46, 0
S177:
    .byte 70, 79, 82, 87, 65, 82, 68, 32, 109, 111, 118, 101, 115, 32, 111, 110, 101, 32, 99, 101, 108, 108, 46, 32, 76, 69, 70, 84, 32, 97, 110, 100, 32, 82, 73, 71, 72, 84, 0
S178:
    .byte 116, 117, 114, 110, 46, 32, 82, 69, 80, 69, 65, 84, 32, 110, 32, 114, 117, 110, 115, 32, 116, 104, 101, 32, 108, 105, 110, 101, 115, 32, 117, 112, 32, 116, 111, 32, 105, 116, 115, 0
S179:
    .byte 69, 78, 68, 32, 110, 32, 116, 105, 109, 101, 115, 46, 32, 73, 70, 32, 87, 65, 76, 76, 32, 114, 117, 110, 115, 32, 116, 104, 101, 32, 108, 105, 110, 101, 115, 32, 117, 112, 0
S180:
    .byte 116, 111, 32, 105, 116, 115, 32, 69, 78, 68, 32, 119, 104, 101, 110, 32, 97, 32, 119, 97, 108, 108, 32, 105, 115, 32, 97, 104, 101, 97, 100, 46, 0
S181:
    .byte 82, 101, 97, 99, 104, 32, 116, 104, 101, 32, 102, 108, 97, 103, 32, 111, 114, 32, 112, 105, 99, 107, 32, 117, 112, 32, 101, 118, 101, 114, 121, 32, 112, 97, 114, 99, 101, 108, 46, 0
S182:
    .byte 70, 79, 82, 87, 65, 82, 68, 32, 105, 110, 116, 111, 32, 97, 32, 119, 97, 108, 108, 32, 101, 110, 100, 115, 32, 116, 104, 101, 32, 114, 117, 110, 46, 0
S183:
    .byte 65, 32, 108, 101, 118, 101, 108, 32, 104, 97, 115, 32, 97, 32, 108, 105, 110, 101, 32, 108, 105, 109, 105, 116, 46, 32, 69, 78, 68, 32, 99, 111, 117, 110, 116, 115, 46, 0
S184:
    .byte 65, 32, 108, 105, 115, 116, 32, 97, 115, 32, 115, 104, 111, 114, 116, 32, 97, 115, 32, 66, 69, 83, 84, 32, 101, 97, 114, 110, 115, 32, 51, 32, 115, 116, 97, 114, 115, 46, 0
S185:
    .byte 76, 101, 102, 116, 47, 82, 105, 103, 104, 116, 32, 112, 105, 99, 107, 32, 116, 104, 101, 32, 115, 116, 97, 114, 116, 32, 108, 101, 118, 101, 108, 0
S186:
    .byte 90, 47, 83, 112, 97, 99, 101, 32, 111, 114, 32, 69, 110, 116, 101, 114, 32, 115, 116, 97, 114, 116, 115, 32, 116, 104, 101, 32, 103, 97, 109, 101, 46, 0
S187:
    .byte 88, 32, 113, 117, 105, 116, 115, 32, 116, 111, 32, 116, 104, 101, 32, 115, 104, 101, 108, 108, 46, 0
S188:
    .byte 76, 65, 83, 84, 32, 76, 69, 86, 69, 76, 32, 83, 79, 76, 86, 69, 68, 0
S189:
    .byte 76, 101, 118, 101, 108, 32, 0
S190:
    .byte 84, 111, 116, 97, 108, 32, 114, 97, 116, 105, 110, 103, 32, 0
S191:
    .byte 32, 111, 102, 32, 0
S192:
    .byte 32, 115, 116, 97, 114, 115, 0
S193:
    .byte 69, 118, 101, 114, 121, 32, 108, 101, 118, 101, 108, 32, 104, 97, 115, 32, 51, 32, 115, 116, 97, 114, 115, 46, 0
S194:
    .byte 65, 32, 115, 104, 111, 114, 116, 101, 114, 32, 108, 105, 115, 116, 32, 101, 97, 114, 110, 115, 32, 109, 111, 114, 101, 32, 115, 116, 97, 114, 115, 46, 0
S195:
    .byte 90, 47, 83, 112, 97, 99, 101, 32, 111, 114, 32, 69, 110, 116, 101, 114, 32, 103, 111, 101, 115, 32, 116, 111, 32, 116, 104, 101, 32, 116, 105, 116, 108, 101, 46, 0
