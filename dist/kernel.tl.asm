f_glyph:
    PUSH fp
    MOV fp, sp
    SUB sp, 16
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    STW z, [fp-16]
    LDW r0, [fp+12]
    CMP r0, 32
    JLT L2
    LDW r0, [fp+12]
    CMP r0, 126
    JLE L1
L2:
    MOV r0, 63
    STW r0, [fp+12]
L1:
    LDW r0, [fp+12]
    SUB r0, 32
    MUL r0, 5
    STW r0, [fp+12]
    MOV r0, z
    STW r0, [fp-4]
L3:
    LDW r0, [fp-4]
    CMP r0, 5
    JGE L5
    LDW r0, [fp+12]
    LDW r1, [fp-4]
    ADD r0, r1
    SHL r0, 2
    LDW r0, [r0+g_font]
    STW r0, [fp-8]
    LDW r0, [fp+20]
    LDW r1, [fp-4]
    ADD r0, r1
    STW r0, [fp-12]
    LDW r0, [fp-12]
    CMP r0, 0
    JLT L6
    LDW r0, [fp-12]
    CMP r0, 240
    JGE L6
    LDW r0, [fp+16]
    STW r0, [fp-16]
L7:
    LDW r0, [fp-8]
    CMP r0, 0
    JEQ L8
    LDW r0, [fp-8]
    AND r0, 1
    CMP r0, 0
    JEQ L9
    LDW r0, [fp-16]
    CMP r0, 0
    JLT L9
    LDW r0, [fp-16]
    CMP r0, 160
    JGE L9
    MOV r0, 917504
    PUSH r0
    LDW r0, [fp-16]
    MUL r0, 240
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp-12]
    ADD r0, r1
    LDW r1, [fp+8]
    STB r1, [r0]
L9:
    LDW r0, [fp-8]
    SAR r0, 1
    STW r0, [fp-8]
    LDW r0, [fp-16]
    ADD r0, 1
    STW r0, [fp-16]
    JMP L7
L8:
L6:
L4:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L3
L5:
    MOV r0, z
L0:
    MOV sp, fp
    POP fp
    RET
f_draw_rect:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    LDW r0, [fp+24]
    CMP r0, 0
    JGE L11
    LDW r0, [fp+16]
    LDW r1, [fp+24]
    ADD r0, r1
    STW r0, [fp+16]
    MOV r0, z
    STW r0, [fp+24]
L11:
    LDW r0, [fp+20]
    CMP r0, 0
    JGE L12
    LDW r0, [fp+12]
    LDW r1, [fp+20]
    ADD r0, r1
    STW r0, [fp+12]
    MOV r0, z
    STW r0, [fp+20]
L12:
    LDW r0, [fp+24]
    LDW r1, [fp+16]
    ADD r0, r1
    CMP r0, 240
    JLE L13
    MOV r0, 240
    LDW r1, [fp+24]
    SUB r0, r1
    STW r0, [fp+16]
L13:
    LDW r0, [fp+20]
    LDW r1, [fp+12]
    ADD r0, r1
    CMP r0, 160
    JLE L14
    MOV r0, 160
    LDW r1, [fp+20]
    SUB r0, r1
    STW r0, [fp+12]
L14:
    LDW r0, [fp+16]
    CMP r0, 0
    JLE L16
    LDW r0, [fp+12]
    CMP r0, 0
    JGT L15
L16:
    MOV r0, z
    JMP L10
L15:
    MOV r0, 917504
    PUSH r0
    LDW r0, [fp+20]
    MUL r0, 240
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp+24]
    ADD r0, r1
    STW r0, [fp-4]
L17:
    LDW r0, [fp+12]
    CMP r0, 0
    JLE L18
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp+16]
    POP r2
    POP r1
    FILL r1, r2
    LDW r0, [fp-4]
    ADD r0, 240
    STW r0, [fp-4]
    LDW r0, [fp+12]
    SUB r0, 1
    STW r0, [fp+12]
    JMP L17
L18:
    MOV r0, z
    JMP L10
    MOV r0, z
L10:
    MOV sp, fp
    POP fp
    RET
f_draw_text:
    PUSH fp
    MOV fp, sp
; no locals
L20:
    LDW r0, [fp+12]
    LDB r0, [r0]
    CMP r0, 0
    JEQ L21
    LDW r0, [fp+20]
    PUSH r0
    LDW r0, [fp+16]
    PUSH r0
    LDW r0, [fp+12]
    LDB r0, [r0]
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    CALL f_glyph
    ADD sp, 16
    LDW r0, [fp+20]
    ADD r0, 6
    STW r0, [fp+20]
    LDW r0, [fp+12]
    ADD r0, 1
    STW r0, [fp+12]
    JMP L20
L21:
    LDW r0, [fp+20]
    JMP L19
    MOV r0, z
L19:
    MOV sp, fp
    POP fp
    RET
f_to_dec:
    PUSH fp
    MOV fp, sp
    SUB sp, 24
    MOV r0, z
    STW r0, [fp-16]
    LDW r0, [fp+8]
    STW r0, [fp-20]
    MOV r0, z
    STW r0, [fp-24]
    LDW r0, [fp+12]
    CMP r0, 0
    JGE L23
    MOV r0, 1
    STW r0, [fp-24]
L23:
    LDW r0, [fp+12]
    CMP r0, 0
    JLE L24
    LDW r0, [fp+12]
    NEG r0, r0
    STW r0, [fp+12]
L24:
    MOV r0, fp-12
    PUSH r0
    MOV r0, 48
    PUSH r0
    LDW r0, [fp+12]
    MOD r0, 10
    MOV r1, r0
    POP r0
    SUB r0, r1
    MOV r1, r0
    POP r0
    STB r1, [r0]
    LDW r0, [fp+12]
    DIV r0, 10
    STW r0, [fp+12]
    MOV r0, 1
    STW r0, [fp-16]
L25:
    LDW r0, [fp+12]
    CMP r0, 0
    JEQ L26
    MOV r0, fp-12
    LDW r1, [fp-16]
    ADD r0, r1
    PUSH r0
    MOV r0, 48
    PUSH r0
    LDW r0, [fp+12]
    MOD r0, 10
    MOV r1, r0
    POP r0
    SUB r0, r1
    MOV r1, r0
    POP r0
    STB r1, [r0]
    LDW r0, [fp+12]
    DIV r0, 10
    STW r0, [fp+12]
    LDW r0, [fp-16]
    ADD r0, 1
    STW r0, [fp-16]
    JMP L25
L26:
    LDW r0, [fp-24]
    CMP r0, 0
    JEQ L27
    LDW r0, [fp-20]
    MOV r1, 45
    STB r1, [r0]
    LDW r0, [fp-20]
    ADD r0, 1
    STW r0, [fp-20]
L27:
L28:
    LDW r0, [fp-16]
    CMP r0, 0
    JLE L29
    LDW r0, [fp-16]
    SUB r0, 1
    STW r0, [fp-16]
    LDW r0, [fp-20]
    PUSH r0
    MOV r0, fp-12
    LDW r1, [fp-16]
    ADD r0, r1
    LDB r0, [r0]
    MOV r1, r0
    POP r0
    STB r1, [r0]
    LDW r0, [fp-20]
    ADD r0, 1
    STW r0, [fp-20]
    JMP L28
L29:
    LDW r0, [fp-20]
    MOV r1, 0
    STB r1, [r0]
    LDW r0, [fp+8]
    JMP L22
    MOV r0, z
L22:
    MOV sp, fp
    POP fp
    RET
f_cell_clear:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+12]
    MUL r0, 6
    PUSH r0
    LDW r0, [fp+8]
    MUL r0, 8
    PUSH r0
    PUSH 6
    PUSH 8
    LDW r0, [g_bg]
    PUSH r0
    CALL f_draw_rect
    ADD sp, 20
    MOV r0, z
L30:
    MOV sp, fp
    POP fp
    RET
f_con_putc:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 983064
    LDW r1, [fp+8]
    STW r1, [r0]
    LDW r0, [fp+8]
    CMP r0, 10
    JNE L32
    MOV r0, z
    STW r0, [g_cx]
    LDW r0, [g_cy]
    ADD r0, 1
    STW r0, [g_cy]
    JMP L33
L32:
    LDW r0, [fp+8]
    CMP r0, 8
    JNE L34
    LDW r0, [g_cx]
    CMP r0, 0
    JLE L35
    LDW r0, [g_cx]
    SUB r0, 1
    STW r0, [g_cx]
    LDW r0, [g_cx]
    PUSH r0
    LDW r0, [g_cy]
    PUSH r0
    CALL f_cell_clear
    ADD sp, 8
L35:
    JMP L36
L34:
    LDW r0, [g_cx]
    PUSH r0
    LDW r0, [g_cy]
    PUSH r0
    CALL f_cell_clear
    ADD sp, 8
    LDW r0, [g_cx]
    MUL r0, 6
    PUSH r0
    LDW r0, [g_cy]
    MUL r0, 8
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [g_fg]
    PUSH r0
    CALL f_glyph
    ADD sp, 16
    LDW r0, [g_cx]
    ADD r0, 1
    STW r0, [g_cx]
    LDW r0, [g_cx]
    CMP r0, 40
    JLT L37
    MOV r0, z
    STW r0, [g_cx]
    LDW r0, [g_cy]
    ADD r0, 1
    STW r0, [g_cy]
L37:
L36:
L33:
    LDW r0, [g_cy]
    CMP r0, 20
    JLT L38
    MOV r0, 917504
    PUSH r0
    MOV r0, 919424
    PUSH r0
    MOV r0, 36480
    POP r2
    POP r1
    COPY r1, r2
    MOV r0, 953984
    PUSH r0
    LDW r0, [g_bg]
    PUSH r0
    MOV r0, 1920
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, 19
    STW r0, [g_cy]
L38:
    MOV r0, z
L31:
    MOV sp, fp
    POP fp
    RET
f_con_puts:
    PUSH fp
    MOV fp, sp
; no locals
L40:
    LDW r0, [fp+8]
    LDB r0, [r0]
    CMP r0, 0
    JEQ L41
    LDW r0, [fp+8]
    LDB r0, [r0]
    PUSH r0
    CALL f_con_putc
    ADD sp, 4
    LDW r0, [fp+8]
    ADD r0, 1
    STW r0, [fp+8]
    JMP L40
L41:
    MOV r0, z
L39:
    MOV sp, fp
    POP fp
    RET
f_con_putn:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    LDW r0, [fp+8]
    PUSH r0
    MOV r0, fp-12
    PUSH r0
    CALL f_to_dec
    ADD sp, 8
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, z
L42:
    MOV sp, fp
    POP fp
    RET
f_con_cls:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 917504
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    MOV r0, 38400
    POP r2
    POP r1
    FILL r1, r2
    LDW r0, [fp+8]
    STW r0, [g_bg]
    MOV r0, z
    STW r0, [g_cx]
    MOV r0, z
    STW r0, [g_cy]
    MOV r0, z
L43:
    MOV sp, fp
    POP fp
    RET
f_sys_exit:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+24]
    PUSH r0
    CALL f_kill
    ADD sp, 4
    MOV r0, z
L44:
    MOV sp, fp
    POP fp
    RET
f_sys_putc:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+24]
    PUSH r0
    CALL f_con_putc
    ADD sp, 4
    MOV r0, z
    JMP L45
    MOV r0, z
L45:
    MOV sp, fp
    POP fp
    RET
f_sys_puts:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+24]
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, z
    JMP L46
    MOV r0, z
L46:
    MOV sp, fp
    POP fp
    RET
f_sys_putn:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+24]
    PUSH r0
    CALL f_con_putn
    ADD sp, 4
    MOV r0, z
    JMP L47
    MOV r0, z
L47:
    MOV sp, fp
    POP fp
    RET
f_sys_getc:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 983044
    LDW r0, [r0]
    JMP L48
    MOV r0, z
L48:
    MOV sp, fp
    POP fp
    RET
f_sys_keys:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 983040
    LDW r0, [r0]
    JMP L49
    MOV r0, z
L49:
    MOV sp, fp
    POP fp
    RET
f_sys_frame:
    PUSH fp
    MOV fp, sp
; no locals
    WAIT
    LDW r0, [g_ticks]
    JMP L50
    MOV r0, z
L50:
    MOV sp, fp
    POP fp
    RET
f_sys_ticks:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_ticks]
    JMP L51
    MOV r0, z
L51:
    MOV sp, fp
    POP fp
    RET
f_sys_cls:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 1
    STW r0, [g_used_gfx]
    LDW r0, [fp+24]
    PUSH r0
    CALL f_con_cls
    ADD sp, 4
    MOV r0, z
    JMP L52
    MOV r0, z
L52:
    MOV sp, fp
    POP fp
    RET
f_sys_pset:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 1
    STW r0, [g_used_gfx]
    LDW r0, [fp+24]
    CMP r0, 0
    JLT L54
    LDW r0, [fp+24]
    CMP r0, 240
    JGE L54
    LDW r0, [fp+20]
    CMP r0, 0
    JLT L54
    LDW r0, [fp+20]
    CMP r0, 160
    JGE L54
    MOV r0, 917504
    PUSH r0
    LDW r0, [fp+20]
    MUL r0, 240
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp+24]
    ADD r0, r1
    LDW r1, [fp+16]
    STB r1, [r0]
L54:
    MOV r0, z
    JMP L53
    MOV r0, z
L53:
    MOV sp, fp
    POP fp
    RET
f_sys_rect:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 1
    STW r0, [g_used_gfx]
    LDW r0, [fp+24]
    PUSH r0
    LDW r0, [fp+20]
    PUSH r0
    LDW r0, [fp+16]
    PUSH r0
    LDW r0, [fp+12]
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    CALL f_draw_rect
    ADD sp, 20
    JMP L55
    MOV r0, z
L55:
    MOV sp, fp
    POP fp
    RET
f_sys_text:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 1
    STW r0, [g_used_gfx]
    LDW r0, [fp+24]
    PUSH r0
    LDW r0, [fp+20]
    PUSH r0
    LDW r0, [fp+16]
    PUSH r0
    LDW r0, [fp+12]
    PUSH r0
    CALL f_draw_text
    ADD sp, 16
    JMP L56
    MOV r0, z
L56:
    MOV sp, fp
    POP fp
    RET
f_sys_num:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    MOV r0, 1
    STW r0, [g_used_gfx]
    LDW r0, [fp+24]
    PUSH r0
    LDW r0, [fp+20]
    PUSH r0
    LDW r0, [fp+16]
    PUSH r0
    MOV r0, fp-12
    PUSH r0
    CALL f_to_dec
    ADD sp, 8
    PUSH r0
    LDW r0, [fp+12]
    PUSH r0
    CALL f_draw_text
    ADD sp, 16
    JMP L57
    MOV r0, z
L57:
    MOV sp, fp
    POP fp
    RET
f_sys_tone:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 983056
    LDW r1, [fp+24]
    STW r1, [r0]
    MOV r0, 983060
    LDW r1, [fp+20]
    STW r1, [r0]
    MOV r0, z
    JMP L58
    MOV r0, z
L58:
    MOV sp, fp
    POP fp
    RET
f_sys_rand:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_seed]
    MUL r0, 1103515245
    ADD r0, 12345
    STW r0, [g_seed]
    LDW r0, [fp+24]
    CMP r0, 0
    JGT L60
    MOV r0, z
    JMP L59
L60:
    LDW r0, [g_seed]
    SAR r0, 16
    AND r0, 32767
    LDW r1, [fp+24]
    MOD r0, r1
    JMP L59
    MOV r0, z
L59:
    MOV sp, fp
    POP fp
    RET
f_sys_srand:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+24]
    STW r0, [g_seed]
    MOV r0, z
    JMP L61
    MOV r0, z
L61:
    MOV sp, fp
    POP fp
    RET
f_sys_locate:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+24]
    CMP r0, 0
    JLT L63
    LDW r0, [fp+24]
    CMP r0, 40
    JGE L63
    LDW r0, [fp+24]
    STW r0, [g_cx]
L63:
    LDW r0, [fp+20]
    CMP r0, 0
    JLT L64
    LDW r0, [fp+20]
    CMP r0, 20
    JGE L64
    LDW r0, [fp+20]
    STW r0, [g_cy]
L64:
    MOV r0, z
    JMP L62
    MOV r0, z
L62:
    MOV sp, fp
    POP fp
    RET
f_sys_color:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+24]
    STW r0, [g_fg]
    LDW r0, [fp+20]
    STW r0, [g_bg]
    MOV r0, z
    JMP L65
    MOV r0, z
L65:
    MOV sp, fp
    POP fp
    RET
f_sys_pget:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+24]
    CMP r0, 0
    JLT L67
    LDW r0, [fp+24]
    CMP r0, 240
    JGE L67
    LDW r0, [fp+20]
    CMP r0, 0
    JLT L67
    LDW r0, [fp+20]
    CMP r0, 160
    JGE L67
    MOV r0, 917504
    PUSH r0
    LDW r0, [fp+20]
    MUL r0, 240
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp+24]
    ADD r0, r1
    LDB r0, [r0]
    JMP L66
L67:
    MOV r0, z
    JMP L66
    MOV r0, z
L66:
    MOV sp, fp
    POP fp
    RET
f_sys_blit:
    PUSH fp
    MOV fp, sp
    SUB sp, 20
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    STW z, [fp-16]
    STW z, [fp-20]
    MOV r0, 1
    STW r0, [g_used_gfx]
    MOV r0, z
    STW r0, [fp-8]
L69:
    LDW r0, [fp-8]
    LDW r1, [fp+12]
    CMP r0, r1
    JGE L71
    LDW r0, [fp+20]
    LDW r1, [fp-8]
    ADD r0, r1
    STW r0, [fp-20]
    LDW r0, [fp-20]
    CMP r0, 0
    JLT L72
    LDW r0, [fp-20]
    CMP r0, 160
    JGE L72
    MOV r0, z
    STW r0, [fp-4]
L73:
    LDW r0, [fp-4]
    LDW r1, [fp+16]
    CMP r0, r1
    JGE L75
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r1, [fp+8]
    ADD r0, r1
    LDW r0, [r0]
    STW r0, [fp-12]
    LDW r0, [fp+24]
    LDW r1, [fp-4]
    ADD r0, r1
    STW r0, [fp-16]
    LDW r0, [fp-12]
    CMP r0, 0
    JEQ L76
    LDW r0, [fp-16]
    CMP r0, 0
    JLT L76
    LDW r0, [fp-16]
    CMP r0, 240
    JGE L76
    MOV r0, 917504
    PUSH r0
    LDW r0, [fp-20]
    MUL r0, 240
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp-16]
    ADD r0, r1
    LDW r1, [fp-12]
    STB r1, [r0]
L76:
L74:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L73
L75:
L72:
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp+16]
    MUL r0, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp+8]
L70:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L69
L71:
    MOV r0, z
    JMP L68
    MOV r0, z
L68:
    MOV sp, fp
    POP fp
    RET
f_prog_count:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 65540
    LDW r0, [r0]
    JMP L77
    MOV r0, z
L77:
    MOV sp, fp
    POP fp
    RET
f_prog_entry:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 65552
    PUSH r0
    LDW r0, [fp+8]
    MUL r0, 32
    MOV r1, r0
    POP r0
    ADD r0, r1
    JMP L78
    MOV r0, z
L78:
    MOV sp, fp
    POP fp
    RET
f_streq:
    PUSH fp
    MOV fp, sp
; no locals
L80:
    LDW r0, [fp+12]
    LDB r0, [r0]
    CMP r0, 0
    JEQ L81
    LDW r0, [fp+12]
    LDB r0, [r0]
    PUSH r0
    LDW r0, [fp+8]
    LDB r0, [r0]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L81
    LDW r0, [fp+12]
    ADD r0, 1
    STW r0, [fp+12]
    LDW r0, [fp+8]
    ADD r0, 1
    STW r0, [fp+8]
    JMP L80
L81:
    LDW r0, [fp+12]
    LDB r0, [r0]
    PUSH r0
    LDW r0, [fp+8]
    LDB r0, [r0]
    MOV r1, r0
    POP r0
    CMP r0, r1
    SEQ r0
    JMP L79
    MOV r0, z
L79:
    MOV sp, fp
    POP fp
    RET
f_prog_find:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-4]
L83:
    LDW r0, [fp-4]
    PUSH r0
    CALL f_prog_count
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGE L85
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    CALL f_prog_entry
    ADD sp, 4
    PUSH r0
    CALL f_streq
    ADD sp, 8
    CMP r0, 0
    JEQ L86
    LDW r0, [fp-4]
    JMP L82
L86:
L84:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L83
L85:
    MOV r0, -1
    JMP L82
    MOV r0, z
L82:
    MOV sp, fp
    POP fp
    RET
f_prog_run:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    LDW r0, [fp+8]
    PUSH r0
    CALL f_prog_entry
    ADD sp, 4
    STW r0, [fp-4]
    STW z, [fp-8]
    MOV r0, 262144
    PUSH r0
    LDW r0, [fp-4]
    ADD r0, 16
    LDW r0, [r0]
    PUSH r0
    LDW r0, [fp-4]
    ADD r0, 20
    LDW r0, [r0]
    POP r2
    POP r1
    COPY r1, r2
L88:
    MOV r0, 983044
    LDW r0, [r0]
    CMP r0, 0
    JEQ L89
    JMP L88
L89:
    LDW r0, [g_seed]
    PUSH r0
    LDW r0, [g_ticks]
    MUL r0, 7919
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_seed]
    MOV r0, z
    STW r0, [g_used_gfx]
    LDW r0, [fp+8]
    ADD r0, 1
    STW r0, [g_cur_prog]
    PUSH 262144
    CALL f_exec
    ADD sp, 4
    STW r0, [fp-8]
    MOV r0, z
    STW r0, [g_cur_prog]
    PUSH 0
    PUSH 0
    PUSH 0
    PUSH 0
    PUSH 0
    CALL f_sys_tone
    ADD sp, 20
    MOV r0, 15
    STW r0, [g_fg]
    LDW r0, [g_used_gfx]
    CMP r0, 0
    JNE L91
    LDW r0, [fp-8]
    CMP r0, 0
    JGE L90
L91:
    PUSH 0
    CALL f_con_cls
    ADD sp, 4
L90:
    MOV r0, z
    STW r0, [g_bg]
L92:
    MOV r0, 983044
    LDW r0, [r0]
    CMP r0, 0
    JEQ L93
    JMP L92
L93:
    LDW r0, [g_cx]
    CMP r0, 0
    JLE L94
    MOV r0, 65544
    LDW r0, [r0]
    CMP r0, 0
    JNE L94
    PUSH 10
    CALL f_con_putc
    ADD sp, 4
L94:
    LDW r0, [fp-8]
    CMP r0, -1
    JNE L95
    MOV r0, S0
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
L95:
    LDW r0, [fp-8]
    CMP r0, -2
    JNE L96
    MOV r0, S1
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, 983068
    LDW r0, [r0]
    PUSH r0
    CALL f_con_putn
    ADD sp, 4
    MOV r0, S2
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
L96:
    LDW r0, [fp-8]
    JMP L87
    MOV r0, z
L87:
    MOV sp, fp
    POP fp
    RET
f_list:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, z
    STW r0, [fp-4]
L98:
    LDW r0, [fp-4]
    PUSH r0
    CALL f_prog_count
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGE L100
    LDW r0, [fp-4]
    PUSH r0
    CALL f_prog_entry
    ADD sp, 4
    STW r0, [fp-8]
    MOV r0, S3
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    LDW r0, [fp-8]
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    PUSH 32
    CALL f_con_putc
    ADD sp, 4
L101:
    LDW r0, [g_cx]
    CMP r0, 14
    JGE L102
    PUSH 32
    CALL f_con_putc
    ADD sp, 4
    JMP L101
L102:
    LDW r0, [fp-8]
    ADD r0, 20
    LDW r0, [r0]
    PUSH r0
    CALL f_con_putn
    ADD sp, 4
    MOV r0, S4
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    LDW r0, [fp-8]
    ADD r0, 24
    LDW r0, [r0]
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    PUSH 10
    CALL f_con_putc
    ADD sp, 4
L99:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L98
L100:
    MOV r0, z
L97:
    MOV sp, fp
    POP fp
    RET
f_help:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, S5
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S6
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S7
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S8
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S9
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S10
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S11
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S12
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, z
L103:
    MOV sp, fp
    POP fp
    RET
f_about:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, S13
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S14
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S15
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S16
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, z
L104:
    MOV sp, fp
    POP fp
    RET
f_readline:
    PUSH fp
    MOV fp, sp
    SUB sp, 16
    MOV r0, z
    STW r0, [fp-4]
    STW z, [fp-8]
    CALL f_prog_count
    STW r0, [fp-12]
    STW z, [fp-16]
L106:
    MOV r0, 983044
    LDW r0, [r0]
    STW r0, [fp-8]
    LDW r0, [fp-8]
    CMP r0, 0
    JNE L108
    LDW r0, [g_ticks]
    DIV r0, 20
    AND r0, 1
    CMP r0, 0
    JEQ L109
    LDW r0, [g_cx]
    MUL r0, 6
    PUSH r0
    LDW r0, [g_cy]
    MUL r0, 8
    ADD r0, 7
    PUSH r0
    PUSH 5
    PUSH 1
    LDW r0, [g_bg]
    PUSH r0
    CALL f_draw_rect
    ADD sp, 20
    JMP L110
L109:
    LDW r0, [g_cx]
    MUL r0, 6
    PUSH r0
    LDW r0, [g_cy]
    MUL r0, 8
    ADD r0, 7
    PUSH r0
    PUSH 5
    PUSH 1
    LDW r0, [g_fg]
    PUSH r0
    CALL f_draw_rect
    ADD sp, 20
L110:
    WAIT
    JMP L106
L108:
    LDW r0, [g_cx]
    MUL r0, 6
    PUSH r0
    LDW r0, [g_cy]
    MUL r0, 8
    ADD r0, 7
    PUSH r0
    PUSH 5
    PUSH 1
    LDW r0, [g_bg]
    PUSH r0
    CALL f_draw_rect
    ADD sp, 20
    LDW r0, [fp-8]
    CMP r0, 10
    JNE L111
    MOV r0, g_line
    LDW r1, [fp-4]
    ADD r0, r1
    MOV r1, 0
    STB r1, [r0]
    PUSH 10
    CALL f_con_putc
    ADD sp, 4
    LDW r0, [fp-4]
    JMP L105
L111:
    LDW r0, [fp-8]
    CMP r0, 8
    JNE L112
    LDW r0, [fp-4]
    CMP r0, 0
    JLE L113
    LDW r0, [fp-4]
    SUB r0, 1
    STW r0, [fp-4]
    PUSH 8
    CALL f_con_putc
    ADD sp, 4
L113:
    JMP L114
L112:
    LDW r0, [fp-8]
    CMP r0, 17
    JEQ L116
    LDW r0, [fp-8]
    CMP r0, 18
    JNE L115
L116:
    LDW r0, [fp-12]
    CMP r0, 0
    JLE L115
    LDW r0, [fp-8]
    CMP r0, 18
    JNE L117
    LDW r0, [g_sel]
    ADD r0, 1
    LDW r1, [fp-12]
    MOD r0, r1
    STW r0, [g_sel]
    JMP L118
L117:
    LDW r0, [g_sel]
    CMP r0, 0
    JGT L119
    LDW r0, [fp-12]
    SUB r0, 1
    STW r0, [g_sel]
    JMP L120
L119:
    LDW r0, [g_sel]
    SUB r0, 1
    STW r0, [g_sel]
L120:
L118:
L121:
    LDW r0, [fp-4]
    CMP r0, 0
    JLE L122
    LDW r0, [fp-4]
    SUB r0, 1
    STW r0, [fp-4]
    PUSH 8
    CALL f_con_putc
    ADD sp, 4
    JMP L121
L122:
    MOV r0, g_line
    PUSH r0
    MOV r0, S17
    PUSH r0
    MOV r0, 4
    POP r2
    POP r1
    COPY r1, r2
    MOV r0, 4
    STW r0, [fp-4]
    LDW r0, [g_sel]
    PUSH r0
    CALL f_prog_entry
    ADD sp, 4
    STW r0, [fp-16]
L123:
    LDW r0, [fp-16]
    LDB r0, [r0]
    CMP r0, 0
    JEQ L124
    MOV r0, g_line
    LDW r1, [fp-4]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-16]
    LDB r0, [r0]
    MOV r1, r0
    POP r0
    STB r1, [r0]
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    LDW r0, [fp-16]
    ADD r0, 1
    STW r0, [fp-16]
    JMP L123
L124:
    MOV r0, g_line
    LDW r1, [fp-4]
    ADD r0, r1
    MOV r1, 0
    STB r1, [r0]
    MOV r0, g_line
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    JMP L125
L115:
    LDW r0, [fp-8]
    CMP r0, 32
    JLT L126
    LDW r0, [fp-8]
    CMP r0, 127
    JGE L126
    LDW r0, [fp-4]
    CMP r0, 36
    JGE L126
    MOV r0, g_line
    LDW r1, [fp-4]
    ADD r0, r1
    LDW r1, [fp-8]
    STB r1, [r0]
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    LDW r0, [fp-8]
    PUSH r0
    CALL f_con_putc
    ADD sp, 4
L126:
L125:
L114:
    JMP L106
L107:
    MOV r0, z
L105:
    MOV sp, fp
    POP fp
    RET
f_shell_exec:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    MOV r0, g_line
    STW r0, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
L128:
    LDW r0, [fp-4]
    LDB r0, [r0]
    CMP r0, 32
    JNE L129
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L128
L129:
    LDW r0, [fp-4]
    LDB r0, [r0]
    CMP r0, 0
    JNE L130
    MOV r0, z
    JMP L127
L130:
    LDW r0, [fp-4]
    STW r0, [fp-8]
L131:
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 0
    JEQ L132
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 32
    JEQ L132
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L131
L132:
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 0
    JEQ L133
    LDW r0, [fp-8]
    MOV r1, 0
    STB r1, [r0]
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
L134:
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 32
    JNE L135
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L134
L135:
L133:
    LDW r0, [fp-4]
    PUSH r0
    MOV r0, S18
    PUSH r0
    CALL f_streq
    ADD sp, 8
    CMP r0, 0
    JEQ L136
    CALL f_help
    JMP L137
L136:
    LDW r0, [fp-4]
    PUSH r0
    MOV r0, S19
    PUSH r0
    CALL f_streq
    ADD sp, 8
    CMP r0, 0
    JNE L139
    LDW r0, [fp-4]
    PUSH r0
    MOV r0, S20
    PUSH r0
    CALL f_streq
    ADD sp, 8
    CMP r0, 0
    JEQ L138
L139:
    CALL f_list
    JMP L140
L138:
    LDW r0, [fp-4]
    PUSH r0
    MOV r0, S21
    PUSH r0
    CALL f_streq
    ADD sp, 8
    CMP r0, 0
    JEQ L141
    PUSH 0
    CALL f_con_cls
    ADD sp, 4
    JMP L142
L141:
    LDW r0, [fp-4]
    PUSH r0
    MOV r0, S22
    PUSH r0
    CALL f_streq
    ADD sp, 8
    CMP r0, 0
    JEQ L143
    CALL f_about
    JMP L144
L143:
    LDW r0, [fp-4]
    PUSH r0
    MOV r0, S23
    PUSH r0
    CALL f_streq
    ADD sp, 8
    CMP r0, 0
    JEQ L145
    LDW r0, [g_ticks]
    DIV r0, 60
    PUSH r0
    CALL f_con_putn
    ADD sp, 4
    MOV r0, S24
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    JMP L146
L145:
    LDW r0, [fp-4]
    PUSH r0
    MOV r0, S25
    PUSH r0
    CALL f_streq
    ADD sp, 8
    CMP r0, 0
    JEQ L147
    LDW r0, [fp-8]
    STW r0, [fp-4]
L147:
    LDW r0, [fp-4]
    PUSH r0
    CALL f_prog_find
    ADD sp, 4
    STW r0, [fp-12]
    LDW r0, [fp-12]
    CMP r0, 0
    JLT L148
    LDW r0, [fp-12]
    PUSH r0
    CALL f_prog_run
    ADD sp, 4
    JMP L149
L148:
    LDW r0, [fp-4]
    LDB r0, [r0]
    CMP r0, 0
    JNE L150
    MOV r0, S26
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    JMP L151
L150:
    MOV r0, S27
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    LDW r0, [fp-4]
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S28
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
L151:
L149:
L146:
L144:
L142:
L140:
L137:
    MOV r0, z
    JMP L127
    MOV r0, z
L127:
    MOV sp, fp
    POP fp
    RET
f_kmain:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, 983052
    MOV r1, 1
    STW r1, [r0]
    MOV r0, 1
    IEN r0
    PUSH 0
    CALL f_con_cls
    ADD sp, 4
    MOV r0, 65544
    LDW r0, [r0]
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, 0
    JEQ L153
    LDW r0, [fp-4]
    SUB r0, 1
    PUSH r0
    CALL f_prog_run
    ADD sp, 4
    HALT
L153:
    MOV r0, 9
    STW r0, [g_fg]
    MOV r0, S29
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, 15
    STW r0, [g_fg]
    CALL f_prog_count
    PUSH r0
    CALL f_con_putn
    ADD sp, 4
    MOV r0, S30
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, S31
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
L154:
    MOV r0, 10
    STW r0, [g_fg]
    MOV r0, S32
    PUSH r0
    CALL f_con_puts
    ADD sp, 4
    MOV r0, 15
    STW r0, [g_fg]
    CALL f_readline
    CALL f_shell_exec
    JMP L154
L155:
    MOV r0, z
L152:
    MOV sp, fp
    POP fp
    RET
.align 4
g_ticks:
    .zero 4
g_running:
    .zero 4
g_saved_sp:
    .zero 4
g_cur_prog:
    .zero 4
g_used_gfx:
    .zero 4
g_cx:
    .zero 4
g_cy:
    .zero 4
g_fg:
    .word 15
g_bg:
    .word 0
g_seed:
    .word 20261211
g_sel:
    .word -1
g_line:
    .zero 96
g_font:
    .word 0, 0, 0, 0, 0, 0, 0, 95, 0, 0, 0, 7, 0, 7, 0, 20
    .word 127, 20, 127, 20, 36, 42, 127, 42, 18, 35, 19, 8, 100, 98, 54, 73
    .word 85, 34, 80, 0, 5, 3, 0, 0, 0, 28, 34, 65, 0, 0, 65, 34
    .word 28, 0, 20, 8, 62, 8, 20, 8, 8, 62, 8, 8, 0, 80, 48, 0
    .word 0, 8, 8, 8, 8, 8, 0, 96, 96, 0, 0, 32, 16, 8, 4, 2
    .word 62, 81, 73, 69, 62, 0, 66, 127, 64, 0, 66, 97, 81, 73, 70, 33
    .word 65, 69, 75, 49, 24, 20, 18, 127, 16, 39, 69, 69, 69, 57, 60, 74
    .word 73, 73, 48, 1, 113, 9, 5, 3, 54, 73, 73, 73, 54, 6, 73, 73
    .word 41, 30, 0, 54, 54, 0, 0, 0, 86, 54, 0, 0, 8, 20, 34, 65
    .word 0, 20, 20, 20, 20, 20, 0, 65, 34, 20, 8, 2, 1, 81, 9, 6
    .word 50, 73, 121, 65, 62, 126, 17, 17, 17, 126, 127, 73, 73, 73, 54, 62
    .word 65, 65, 65, 34, 127, 65, 65, 34, 28, 127, 73, 73, 73, 65, 127, 9
    .word 9, 9, 1, 62, 65, 73, 73, 122, 127, 8, 8, 8, 127, 0, 65, 127
    .word 65, 0, 32, 64, 65, 63, 1, 127, 8, 20, 34, 65, 127, 64, 64, 64
    .word 64, 127, 2, 12, 2, 127, 127, 4, 8, 16, 127, 62, 65, 65, 65, 62
    .word 127, 9, 9, 9, 6, 62, 65, 81, 33, 94, 127, 9, 25, 41, 70, 70
    .word 73, 73, 73, 49, 1, 1, 127, 1, 1, 63, 64, 64, 64, 63, 31, 32
    .word 64, 32, 31, 63, 64, 56, 64, 63, 99, 20, 8, 20, 99, 7, 8, 112
    .word 8, 7, 97, 81, 73, 69, 67, 0, 127, 65, 65, 0, 2, 4, 8, 16
    .word 32, 0, 65, 65, 127, 0, 4, 2, 1, 2, 4, 64, 64, 64, 64, 64
    .word 0, 1, 2, 4, 0, 32, 84, 84, 84, 120, 127, 72, 68, 68, 56, 56
    .word 68, 68, 68, 32, 56, 68, 68, 72, 127, 56, 84, 84, 84, 24, 8, 126
    .word 9, 1, 2, 12, 82, 82, 82, 62, 127, 8, 4, 4, 120, 0, 68, 125
    .word 64, 0, 32, 64, 68, 61, 0, 127, 16, 40, 68, 0, 0, 65, 127, 64
    .word 0, 124, 4, 24, 4, 120, 124, 8, 4, 4, 120, 56, 68, 68, 68, 56
    .word 124, 20, 20, 20, 8, 8, 20, 20, 24, 124, 124, 8, 4, 4, 8, 72
    .word 84, 84, 84, 32, 4, 63, 68, 64, 32, 60, 64, 64, 32, 124, 28, 32
    .word 64, 32, 28, 60, 64, 48, 64, 60, 68, 40, 16, 40, 68, 12, 80, 80
    .word 80, 60, 68, 100, 84, 76, 68, 0, 8, 54, 65, 0, 0, 0, 127, 0
    .word 0, 0, 65, 54, 8, 0, 8, 4, 8, 16, 8
S0:
    .byte 83, 116, 111, 112, 112, 101, 100, 32, 119, 105, 116, 104, 32, 69, 115, 99, 46, 10, 0
S1:
    .byte 83, 116, 111, 112, 112, 101, 100, 32, 98, 121, 32, 67, 80, 85, 32, 102, 97, 117, 108, 116, 32, 0
S2:
    .byte 46, 10, 0
S3:
    .byte 32, 32, 0
S4:
    .byte 32, 98, 121, 116, 101, 115, 10, 32, 32, 32, 32, 0
S5:
    .byte 67, 111, 109, 109, 97, 110, 100, 115, 58, 10, 0
S6:
    .byte 32, 32, 108, 105, 115, 116, 32, 32, 32, 32, 32, 32, 32, 115, 104, 111, 119, 32, 116, 104, 101, 32, 112, 114, 111, 103, 114, 97, 109, 115, 10, 0
S7:
    .byte 32, 32, 114, 117, 110, 32, 78, 65, 77, 69, 32, 32, 32, 114, 117, 110, 32, 97, 32, 112, 114, 111, 103, 114, 97, 109, 10, 0
S8:
    .byte 32, 32, 99, 108, 115, 32, 32, 32, 32, 32, 32, 32, 32, 99, 108, 101, 97, 114, 32, 116, 104, 101, 32, 115, 99, 114, 101, 101, 110, 10, 0
S9:
    .byte 32, 32, 116, 105, 109, 101, 32, 32, 32, 32, 32, 32, 32, 115, 104, 111, 119, 32, 115, 101, 99, 111, 110, 100, 115, 32, 115, 105, 110, 99, 101, 32, 98, 111, 111, 116, 10, 0
S10:
    .byte 32, 32, 97, 98, 111, 117, 116, 32, 32, 32, 32, 32, 32, 97, 98, 111, 117, 116, 32, 116, 104, 105, 115, 32, 115, 121, 115, 116, 101, 109, 10, 0
S11:
    .byte 85, 112, 32, 97, 110, 100, 32, 68, 111, 119, 110, 32, 112, 105, 99, 107, 32, 97, 32, 112, 114, 111, 103, 114, 97, 109, 46, 10, 0
S12:
    .byte 69, 115, 99, 32, 115, 116, 111, 112, 115, 32, 97, 32, 114, 117, 110, 110, 105, 110, 103, 32, 112, 114, 111, 103, 114, 97, 109, 46, 10, 0
S13:
    .byte 72, 101, 97, 114, 116, 104, 32, 114, 117, 110, 115, 32, 111, 110, 32, 116, 104, 101, 32, 67, 73, 78, 68, 69, 82, 45, 51, 50, 32, 67, 80, 85, 46, 10, 0
S14:
    .byte 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 97, 110, 100, 32, 97, 108, 108, 32, 112, 114, 111, 103, 114, 97, 109, 115, 32, 97, 114, 101, 10, 0
S15:
    .byte 109, 97, 99, 104, 105, 110, 101, 32, 99, 111, 100, 101, 32, 98, 117, 105, 108, 116, 32, 98, 121, 32, 116, 104, 101, 32, 84, 97, 108, 108, 121, 10, 0
S16:
    .byte 99, 111, 109, 112, 105, 108, 101, 114, 32, 97, 110, 100, 32, 116, 104, 101, 32, 97, 115, 115, 101, 109, 98, 108, 101, 114, 46, 10, 0
S17:
    .byte 114, 117, 110, 32, 0
S18:
    .byte 104, 101, 108, 112, 0
S19:
    .byte 108, 105, 115, 116, 0
S20:
    .byte 108, 115, 0
S21:
    .byte 99, 108, 115, 0
S22:
    .byte 97, 98, 111, 117, 116, 0
S23:
    .byte 116, 105, 109, 101, 0
S24:
    .byte 32, 115, 101, 99, 111, 110, 100, 115, 10, 0
S25:
    .byte 114, 117, 110, 0
S26:
    .byte 85, 115, 97, 103, 101, 58, 32, 114, 117, 110, 32, 78, 65, 77, 69, 10, 0
S27:
    .byte 85, 110, 107, 110, 111, 119, 110, 58, 32, 0
S28:
    .byte 10, 84, 121, 112, 101, 32, 104, 101, 108, 112, 32, 102, 111, 114, 32, 99, 111, 109, 109, 97, 110, 100, 115, 46, 10, 0
S29:
    .byte 72, 69, 65, 82, 84, 72, 32, 49, 46, 48, 32, 111, 110, 32, 67, 73, 78, 68, 69, 82, 45, 51, 50, 10, 0
S30:
    .byte 32, 112, 114, 111, 103, 114, 97, 109, 115, 32, 105, 110, 32, 116, 104, 101, 32, 115, 116, 111, 114, 101, 46, 10, 0
S31:
    .byte 84, 121, 112, 101, 32, 104, 101, 108, 112, 32, 102, 111, 114, 32, 99, 111, 109, 109, 97, 110, 100, 115, 46, 10, 0
S32:
    .byte 62, 32, 0
