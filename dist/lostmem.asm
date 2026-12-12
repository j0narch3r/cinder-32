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
f_nl:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 10
    CALL f_putc
    ADD sp, 4
    MOV r0, z
    STW r0, [g_col]
    CALL f_frame
    MOV r0, z
L35:
    MOV sp, fp
    POP fp
    RET
f_flush:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    LDW r0, [g_wlen]
    CMP r0, 0
    JNE L37
    MOV r0, z
    JMP L36
L37:
    LDW r0, [g_col]
    LDW r1, [g_wlen]
    ADD r0, r1
    CMP r0, 39
    JLE L38
    CALL f_nl
L38:
    MOV r0, z
    STW r0, [fp-4]
L39:
    LDW r0, [fp-4]
    LDW r1, [g_wlen]
    CMP r0, r1
    JGE L41
    MOV r0, g_wbuf
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    PUSH r0
    CALL f_putc
    ADD sp, 4
L40:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L39
L41:
    LDW r0, [g_col]
    LDW r1, [g_wlen]
    ADD r0, r1
    STW r0, [g_col]
    MOV r0, z
    STW r0, [g_wlen]
    MOV r0, z
L36:
    MOV sp, fp
    POP fp
    RET
f_outc:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    CMP r0, 32
    JEQ L44
    LDW r0, [fp+8]
    CMP r0, 10
    JNE L43
L44:
    CALL f_flush
    LDW r0, [fp+8]
    CMP r0, 10
    JNE L45
    CALL f_nl
    JMP L46
L45:
    LDW r0, [g_col]
    CMP r0, 0
    JLE L47
    LDW r0, [g_col]
    CMP r0, 39
    JGE L47
    PUSH 32
    CALL f_putc
    ADD sp, 4
    LDW r0, [g_col]
    ADD r0, 1
    STW r0, [g_col]
L47:
L46:
    MOV r0, z
    JMP L42
L43:
    LDW r0, [g_wlen]
    CMP r0, 39
    JGE L48
    MOV r0, g_wbuf
    LDW r1, [g_wlen]
    ADD r0, r1
    LDW r1, [fp+8]
    STB r1, [r0]
    LDW r0, [g_wlen]
    ADD r0, 1
    STW r0, [g_wlen]
L48:
    MOV r0, z
L42:
    MOV sp, fp
    POP fp
    RET
f_outs:
    PUSH fp
    MOV fp, sp
; no locals
L50:
    LDW r0, [fp+8]
    LDB r0, [r0]
    CMP r0, 0
    JEQ L51
    LDW r0, [fp+8]
    LDB r0, [r0]
    PUSH r0
    CALL f_outc
    ADD sp, 4
    LDW r0, [fp+8]
    ADD r0, 1
    STW r0, [fp+8]
    JMP L50
L51:
    MOV r0, z
L49:
    MOV sp, fp
    POP fp
    RET
f_outn:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    CMP r0, 0
    JGE L53
    PUSH 45
    CALL f_outc
    ADD sp, 4
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp+8]
    NEG r0, r0
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L54
    MOV r0, S115
    PUSH r0
    CALL f_outs
    ADD sp, 4
    MOV r0, z
    JMP L52
L54:
    LDW r0, [fp+8]
    NEG r0, r0
    STW r0, [fp+8]
L53:
    LDW r0, [fp+8]
    CMP r0, 10
    JLT L55
    LDW r0, [fp+8]
    DIV r0, 10
    PUSH r0
    CALL f_outn
    ADD sp, 4
L55:
    MOV r0, 48
    PUSH r0
    LDW r0, [fp+8]
    MOD r0, 10
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    CALL f_outc
    ADD sp, 4
    MOV r0, z
L52:
    MOV sp, fp
    POP fp
    RET
f_outx:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    MOV r0, 28
    STW r0, [fp-4]
    MOV r0, z
    STW r0, [fp-8]
    STW z, [fp-12]
    MOV r0, S116
    PUSH r0
    CALL f_outs
    ADD sp, 4
L57:
    LDW r0, [fp-4]
    CMP r0, 0
    JLT L58
    LDW r0, [fp+8]
    LDW r1, [fp-4]
    SAR r0, r1
    AND r0, 15
    STW r0, [fp-12]
    LDW r0, [fp-12]
    CMP r0, 0
    JNE L60
    LDW r0, [fp-8]
    CMP r0, 0
    JNE L60
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L59
L60:
    MOV r0, S117
    LDW r1, [fp-12]
    ADD r0, r1
    LDB r0, [r0]
    PUSH r0
    CALL f_outc
    ADD sp, 4
    MOV r0, 1
    STW r0, [fp-8]
L59:
    LDW r0, [fp-4]
    SUB r0, 4
    STW r0, [fp-4]
    JMP L57
L58:
    MOV r0, z
L56:
    MOV sp, fp
    POP fp
    RET
f_say:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-8]
L62:
    LDW r0, [fp+8]
    LDB r0, [r0]
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L64
    JMP L63
L64:
    LDW r0, [fp+8]
    ADD r0, 1
    STW r0, [fp+8]
    LDW r0, [fp-4]
    CMP r0, 37
    JNE L65
    LDW r0, [fp+8]
    LDB r0, [r0]
    STW r0, [fp-4]
    LDW r0, [fp+8]
    ADD r0, 1
    STW r0, [fp+8]
    LDW r0, [fp-4]
    CMP r0, 100
    JNE L66
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_arg]
    PUSH r0
    CALL f_outn
    ADD sp, 4
    JMP L67
L66:
    LDW r0, [fp-4]
    CMP r0, 120
    JNE L68
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_arg]
    PUSH r0
    CALL f_outx
    ADD sp, 4
    JMP L69
L68:
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r0, [r0+g_arg]
    PUSH r0
    CALL f_outs
    ADD sp, 4
L69:
L67:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L70
L65:
    LDW r0, [fp-4]
    PUSH r0
    CALL f_outc
    ADD sp, 4
L70:
    JMP L62
L63:
    CALL f_flush
    MOV r0, z
L61:
    MOV sp, fp
    POP fp
    RET
f_sayl:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    PUSH r0
    CALL f_say
    ADD sp, 4
    CALL f_nl
    MOV r0, z
L71:
    MOV sp, fp
    POP fp
    RET
f_kind:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    CMP r0, 3
    JGT L73
    MOV r0, z
    JMP L72
L73:
    LDW r0, [fp+8]
    CMP r0, 6
    JGT L74
    MOV r0, 1
    JMP L72
L74:
    LDW r0, [fp+8]
    CMP r0, 12
    JGT L75
    MOV r0, 2
    JMP L72
L75:
    MOV r0, 3
    JMP L72
    MOV r0, z
L72:
    MOV sp, fp
    POP fp
    RET
f_exit_to:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_exits]
    PUSH r0
    LDW r0, [fp+8]
    MUL r0, 5
    MOV r1, r0
    POP r0
    SAR r0, r1
    AND r0, 31
    SUB r0, 3
    JMP L76
    MOV r0, z
L76:
    MOV sp, fp
    POP fp
    RET
f_ink:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    PUSH r0
    PUSH 0
    CALL f_color
    ADD sp, 8
    MOV r0, z
L77:
    MOV sp, fp
    POP fp
    RET
f_list_at:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-8]
    MOV r0, z
    STW r0, [fp-4]
L79:
    LDW r0, [fp-4]
    CMP r0, 5
    JGE L81
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_loc]
    LDW r1, [fp+12]
    CMP r0, r1
    JNE L82
    LDW r0, [fp-8]
    CMP r0, 0
    JEQ L83
    PUSH 44
    CALL f_outc
    ADD sp, 4
    JMP L84
L83:
    LDW r0, [fp+8]
    PUSH r0
    CALL f_say
    ADD sp, 4
L84:
    PUSH 32
    CALL f_outc
    ADD sp, 4
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_iname]
    PUSH r0
    CALL f_outs
    ADD sp, 4
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
L82:
L80:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L79
L81:
    LDW r0, [fp-8]
    CMP r0, 0
    JEQ L85
    PUSH 46
    CALL f_outc
    ADD sp, 4
    CALL f_flush
    CALL f_nl
L85:
    LDW r0, [fp-8]
    JMP L78
    MOV r0, z
L78:
    MOV sp, fp
    POP fp
    RET
f_find_self:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, z
    STW r0, [fp-4]
L87:
    LDW r0, [fp-4]
    PUSH r0
    MOV r0, 65540
    LDW r0, [r0]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGE L89
    MOV r0, 65552
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 32
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    MOV r0, S118
    PUSH r0
    CALL f_strcmp
    ADD sp, 8
    CMP r0, 0
    JNE L90
    LDW r0, [fp-8]
    JMP L86
L90:
L88:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L87
L89:
    MOV r0, z
    JMP L86
    MOV r0, z
L86:
    MOV sp, fp
    POP fp
    RET
f_room_args:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-8]
    LDW r0, [g_room]
    SHL r0, 2
    LDW r0, [r0+g_raddr]
    LDB r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    LDW r0, [g_room]
    CMP r0, 0
    JNE L92
    MOV r0, z
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    MOV r0, 4
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    MOV r0, 8
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+8]
    MOV r0, 12
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+12]
    JMP L93
L92:
    LDW r0, [g_room]
    CMP r0, 2
    JNE L94
    CALL f_ticks
    PUSH r0
    POP r2
    STW r2, [g_arg]
    JMP L95
L94:
    LDW r0, [g_room]
    CMP r0, 4
    JNE L96
    MOV r0, g_tmp
    PUSH r0
    MOV r0, 65536
    PUSH r0
    MOV r0, 4
    POP r2
    POP r1
    COPY r1, r2
    MOV r2, g_tmp
    STW r2, [g_arg]
    MOV r0, 65540
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    MOV r0, 65544
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+8]
    MOV r0, 65532
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+12]
    JMP L97
L96:
    LDW r0, [g_room]
    CMP r0, 7
    JNE L98
    MOV r0, 262146
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    JMP L99
L98:
    LDW r0, [g_room]
    CMP r0, 8
    JNE L100
    MOV r2, g_loc
    STW r2, [g_arg]
    LDW r0, [g_rdesc+32]
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    JMP L101
L100:
    LDW r0, [g_room]
    CMP r0, 10
    JNE L102
    MOV r2, fp-4
    STW r2, [g_arg]
    LDW r2, [g_ret_addr]
    STW r2, [g_arg+4]
    JMP L103
L102:
    LDW r0, [g_room]
    CMP r0, 15
    JNE L104
    MOV r0, 983048
    LDW r0, [r0]
    STW r0, [fp-8]
    LDW r2, [fp-8]
    STW r2, [g_arg]
    LDW r0, [fp-8]
    DIV r0, 60
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    MOV r0, 983052
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+8]
L104:
L103:
L101:
L99:
L97:
L95:
L93:
    MOV r0, z
L91:
    MOV sp, fp
    POP fp
    RET
f_room_extras:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    LDW r0, [g_room]
    CMP r0, 1
    JNE L106
    MOV r0, 65544
    LDW r0, [r0]
    CMP r0, 0
    JNE L107
    MOV r0, S119
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L108
L107:
    MOV r0, S120
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L108:
    JMP L109
L106:
    LDW r0, [g_room]
    CMP r0, 3
    JNE L110
    MOV r0, z
    STW r0, [fp-4]
L111:
    LDW r0, [fp-4]
    CMP r0, 20
    JGE L113
    LDW r0, [fp-4]
    CMP r0, 0
    JEQ L114
    PUSH 44
    CALL f_outc
    ADD sp, 4
L114:
    PUSH 32
    CALL f_outc
    ADD sp, 4
    LDW r0, [fp-4]
    PUSH r0
    CALL f_outn
    ADD sp, 4
    PUSH 58
    CALL f_outc
    ADD sp, 4
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_sname]
    PUSH r0
    CALL f_outs
    ADD sp, 4
L112:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L111
L113:
    PUSH 46
    CALL f_outc
    ADD sp, 4
    CALL f_flush
    CALL f_nl
    JMP L115
L110:
    LDW r0, [g_room]
    CMP r0, 5
    JNE L116
    MOV r0, 65540
    LDW r0, [r0]
    STW r0, [fp-8]
    MOV r0, z
    STW r0, [fp-4]
L117:
    LDW r0, [fp-4]
    LDW r1, [fp-8]
    CMP r0, r1
    JGE L119
    LDW r0, [fp-4]
    CMP r0, 12
    JGE L119
    MOV r0, 65552
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 32
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-12]
    LDW r2, [fp-12]
    STW r2, [g_arg]
    LDW r0, [fp-12]
    ADD r0, 20
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    LDW r0, [fp-12]
    ADD r0, 16
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+8]
    MOV r0, S121
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L118:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L117
L119:
    JMP L120
L116:
    LDW r0, [g_room]
    CMP r0, 6
    JNE L121
    CALL f_find_self
    STW r0, [fp-12]
    LDW r0, [fp-12]
    CMP r0, 0
    JEQ L122
    LDW r0, [fp-12]
    ADD r0, 16
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    LDW r0, [fp-12]
    ADD r0, 20
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    MOV r0, S122
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L122:
    JMP L123
L121:
    LDW r0, [g_room]
    CMP r0, 14
    JNE L124
    LDW r0, [g_loc]
    CMP r0, 14
    JNE L125
    MOV r0, S123
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L125:
L124:
L123:
L120:
L115:
L109:
    MOV r0, z
L105:
    MOV sp, fp
    POP fp
    RET
f_show_room:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-8]
    PUSH 9
    CALL f_ink
    ADD sp, 4
    LDW r0, [g_room]
    SHL r0, 2
    LDW r0, [r0+g_rname]
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    PUSH 15
    CALL f_ink
    ADD sp, 4
    LDW r0, [fp+8]
    CMP r0, 0
    JEQ L127
    CALL f_room_args
    LDW r0, [g_room]
    SHL r0, 2
    LDW r0, [r0+g_rdesc]
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    CALL f_room_extras
L127:
    LDW r0, [g_room]
    CMP r0, 10
    JNE L128
    LDW r0, [g_npile]
    CMP r0, 0
    JEQ L129
    MOV r0, S124
    PUSH r0
    CALL f_say
    ADD sp, 4
    LDW r0, [g_npile]
    SUB r0, 1
    STW r0, [fp-4]
L130:
    LDW r0, [fp-4]
    CMP r0, 0
    JLT L132
    PUSH 32
    CALL f_outc
    ADD sp, 4
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_pile]
    SHL r0, 2
    LDW r0, [r0+g_iname]
    PUSH r0
    CALL f_outs
    ADD sp, 4
    LDW r0, [fp-4]
    CMP r0, 0
    JEQ L133
    PUSH 44
    CALL f_outc
    ADD sp, 4
L133:
L131:
    LDW r0, [fp-4]
    SUB r0, 1
    STW r0, [fp-4]
    JMP L130
L132:
    PUSH 46
    CALL f_outc
    ADD sp, 4
    CALL f_flush
    CALL f_nl
L129:
    JMP L134
L128:
    LDW r0, [g_room]
    PUSH r0
    MOV r0, S125
    PUSH r0
    CALL f_list_at
    ADD sp, 8
L134:
    PUSH 6
    CALL f_ink
    ADD sp, 4
    MOV r0, S126
    PUSH r0
    CALL f_say
    ADD sp, 4
    MOV r0, z
    STW r0, [fp-8]
    MOV r0, z
    STW r0, [fp-4]
L135:
    LDW r0, [fp-4]
    CMP r0, 6
    JGE L137
    LDW r0, [g_room]
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    CALL f_exit_to
    ADD sp, 8
    CMP r0, 0
    JLT L138
    LDW r0, [fp-8]
    CMP r0, 0
    JEQ L139
    PUSH 44
    CALL f_outc
    ADD sp, 4
L139:
    PUSH 32
    CALL f_outc
    ADD sp, 4
    LDW r0, [fp-4]
    MUL r0, 2
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_wtext]
    PUSH r0
    CALL f_outs
    ADD sp, 4
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
L138:
L136:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L135
L137:
    PUSH 46
    CALL f_outc
    ADD sp, 4
    CALL f_flush
    CALL f_nl
    PUSH 15
    CALL f_ink
    ADD sp, 4
    MOV r0, z
L126:
    MOV sp, fp
    POP fp
    RET
f_enter_room:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_room]
    SHL r0, 2
    LDW r0, [r0+g_seen]
    CMP r0, 0
    SEQ r0
    PUSH r0
    CALL f_show_room
    ADD sp, 4
    LDW r0, [g_room]
    SHL r0, 2
    MOV r2, 1
    STW r2, [r0+g_seen]
    MOV r0, z
L140:
    MOV sp, fp
    POP fp
    RET
f_new_game:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, z
    STW r0, [fp-4]
L142:
    LDW r0, [fp-4]
    CMP r0, 20
    JGE L144
    LDW r0, [fp-4]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_seen]
L143:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L142
L144:
    MOV r2, 14
    STW r2, [g_loc]
    MOV r2, 10
    STW r2, [g_loc+4]
    MOV r2, 10
    STW r2, [g_loc+8]
    MOV r2, 1
    STW r2, [g_loc+12]
    MOV r2, 6
    STW r2, [g_loc+16]
    MOV r2, 2
    STW r2, [g_pile]
    MOV r2, 1
    STW r2, [g_pile+4]
    MOV r0, 2
    STW r0, [g_npile]
    MOV r0, z
    STW r0, [g_dare]
    MOV r0, z
    STW r0, [g_why]
    MOV r0, 7
    STW r0, [g_room]
    MOV r0, 7
    STW r0, [g_ret_room]
    MOV r0, 150
    STW r0, [g_moves]
    MOV r0, 1
    STW r0, [g_state]
    MOV r0, z
L141:
    MOV sp, fp
    POP fp
    RET
f_lose:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    STW r0, [g_why]
    MOV r0, 3
    STW r0, [g_state]
    MOV r0, z
L145:
    MOV sp, fp
    POP fp
    RET
f_read_line:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    MOV r0, z
    STW r0, [fp-4]
    STW z, [fp-8]
    PUSH 10
    CALL f_ink
    ADD sp, 4
    LDW r0, [g_moves]
    PUSH r0
    CALL f_putn
    ADD sp, 4
    MOV r0, S127
    PUSH r0
    CALL f_puts
    ADD sp, 4
    PUSH 14
    CALL f_ink
    ADD sp, 4
    PUSH 95
    CALL f_putc
    ADD sp, 4
    MOV r0, 1
    STW r0, [g_ready]
L147:
    CALL f_getc
    STW r0, [fp-8]
    LDW r0, [fp-8]
    CMP r0, 0
    JNE L149
    CALL f_frame
    JMP L147
L149:
    LDW r0, [fp-8]
    CMP r0, 10
    JNE L150
    JMP L148
L150:
    LDW r0, [fp-8]
    CMP r0, 8
    JNE L151
    LDW r0, [fp-4]
    CMP r0, 0
    JLE L152
    LDW r0, [fp-4]
    SUB r0, 1
    STW r0, [fp-4]
    PUSH 8
    CALL f_putc
    ADD sp, 4
    PUSH 8
    CALL f_putc
    ADD sp, 4
    PUSH 95
    CALL f_putc
    ADD sp, 4
L152:
    JMP L153
L151:
    LDW r0, [fp-8]
    CMP r0, 32
    JLT L154
    LDW r0, [fp-8]
    CMP r0, 127
    JGE L154
    LDW r0, [fp-4]
    CMP r0, 30
    JGE L154
    PUSH 8
    CALL f_putc
    ADD sp, 4
    LDW r0, [fp-8]
    PUSH r0
    CALL f_putc
    ADD sp, 4
    PUSH 95
    CALL f_putc
    ADD sp, 4
    LDW r0, [fp-8]
    CMP r0, 65
    JLT L155
    LDW r0, [fp-8]
    CMP r0, 90
    JGT L155
    LDW r0, [fp-8]
    ADD r0, 32
    STW r0, [fp-8]
L155:
    MOV r0, g_line
    LDW r1, [fp-4]
    ADD r0, r1
    LDW r1, [fp-8]
    STB r1, [r0]
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
L154:
L153:
    JMP L147
L148:
    MOV r0, z
    STW r0, [g_ready]
    LDW r0, [g_turns]
    ADD r0, 1
    STW r0, [g_turns]
    PUSH 8
    CALL f_putc
    ADD sp, 4
    PUSH 10
    CALL f_putc
    ADD sp, 4
    MOV r0, z
    STW r0, [g_col]
    MOV r0, g_line
    LDW r1, [fp-4]
    ADD r0, r1
    MOV r1, 0
    STB r1, [r0]
    PUSH 15
    CALL f_ink
    ADD sp, 4
    LDW r0, [fp-4]
    JMP L146
    MOV r0, z
L146:
    MOV sp, fp
    POP fp
    RET
f_lookup:
    PUSH fp
    MOV fp, sp
    SUB sp, 20
    STW z, [fp-4]
    LDW r0, [fp+8]
    STW r0, [fp-8]
    MOV r0, z
    STW r0, [fp-12]
    MOV r0, z
    STW r0, [fp-16]
    MOV r0, z
    STW r0, [fp-20]
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 45
    JNE L157
    MOV r0, 1
    STW r0, [fp-16]
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
L157:
L158:
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 48
    JLT L159
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 57
    JGT L159
    LDW r0, [fp-20]
    CMP r0, 9
    JGE L160
    LDW r0, [fp-12]
    MUL r0, 10
    PUSH r0
    LDW r0, [fp-8]
    LDB r0, [r0]
    MOV r1, r0
    POP r0
    ADD r0, r1
    SUB r0, 48
    STW r0, [fp-12]
L160:
    LDW r0, [fp-20]
    ADD r0, 1
    STW r0, [fp-20]
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L158
L159:
    LDW r0, [fp-20]
    CMP r0, 0
    JLE L161
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 0
    JNE L161
    LDW r0, [fp-16]
    CMP r0, 0
    JEQ L162
    LDW r0, [fp-12]
    NEG r0, r0
    STW r0, [fp-12]
L162:
    LDW r0, [fp-12]
    STW r0, [g_numv]
    MOV r0, 1
    STW r0, [g_hasnum]
    MOV r0, 60
    JMP L156
L161:
    MOV r0, z
    STW r0, [fp-4]
L163:
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_wtext]
    CMP r0, 0
    JEQ L165
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_wtext]
    PUSH r0
    CALL f_strcmp
    ADD sp, 8
    CMP r0, 0
    JNE L166
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_wcode]
    JMP L156
L166:
L164:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L163
L165:
    MOV r0, -1
    JMP L156
    MOV r0, z
L156:
    MOV sp, fp
    POP fp
    RET
f_parse:
    PUSH fp
    MOV fp, sp
    SUB sp, 16
    MOV r0, g_line
    STW r0, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    STW z, [fp-16]
    MOV r0, -1
    STW r0, [g_verb]
    MOV r0, -1
    STW r0, [g_noun]
    MOV r0, z
    STW r0, [g_hasnum]
    MOV r0, z
    STW r0, [g_badword]
L168:
L170:
    LDW r0, [fp-4]
    LDB r0, [r0]
    CMP r0, 32
    JNE L171
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L170
L171:
    LDW r0, [fp-4]
    LDB r0, [r0]
    CMP r0, 0
    JNE L172
    JMP L169
L172:
    LDW r0, [fp-4]
    STW r0, [fp-8]
L173:
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 0
    JEQ L174
    LDW r0, [fp-8]
    LDB r0, [r0]
    CMP r0, 32
    JEQ L174
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L173
L174:
    LDW r0, [fp-8]
    LDB r0, [r0]
    STW r0, [fp-16]
    LDW r0, [fp-8]
    MOV r1, 0
    STB r1, [r0]
    LDW r0, [fp-4]
    PUSH r0
    CALL f_lookup
    ADD sp, 4
    STW r0, [fp-12]
    LDW r0, [fp-12]
    CMP r0, -1
    JNE L175
    LDW r0, [g_badword]
    CMP r0, 0
    JNE L176
    LDW r0, [fp-4]
    STW r0, [g_badword]
L176:
    JMP L177
L175:
    LDW r0, [fp-12]
    CMP r0, 99
    JEQ L178
    LDW r0, [g_verb]
    CMP r0, -1
    JNE L179
    LDW r0, [fp-12]
    STW r0, [g_verb]
    JMP L180
L179:
    LDW r0, [g_noun]
    CMP r0, -1
    JNE L181
    LDW r0, [fp-12]
    CMP r0, 60
    JEQ L181
    LDW r0, [fp-12]
    STW r0, [g_noun]
L181:
L180:
L178:
L177:
    LDW r0, [fp-16]
    CMP r0, 0
    JNE L182
    JMP L169
L182:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L168
L169:
    MOV r0, z
L167:
    MOV sp, fp
    POP fp
    RET
f_walk:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    LDW r0, [g_room]
    PUSH r0
    LDW r0, [fp+8]
    PUSH r0
    CALL f_exit_to
    ADD sp, 8
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, -1
    JNE L184
    MOV r0, S128
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L183
L184:
    LDW r0, [fp-4]
    CMP r0, -2
    JNE L185
    LDW r0, [g_dared]
    PUSH r0
    MOV r0, 10
    LDW r1, [fp+8]
    ADD r0, r1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JEQ L186
    MOV r0, S129
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, 10
    LDW r1, [fp+8]
    ADD r0, r1
    STW r0, [g_dare]
    MOV r0, z
    JMP L183
L186:
    PUSH 4
    CALL f_lose
    ADD sp, 4
    MOV r0, z
    JMP L183
L185:
    LDW r0, [fp-4]
    CMP r0, -3
    JNE L187
    LDW r0, [g_dared]
    PUSH r0
    MOV r0, 10
    LDW r1, [fp+8]
    ADD r0, r1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JEQ L188
    MOV r0, S130
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, 10
    LDW r1, [fp+8]
    ADD r0, r1
    STW r0, [g_dare]
    MOV r0, z
    JMP L183
L188:
    PUSH 3
    CALL f_lose
    ADD sp, 4
    MOV r0, z
    JMP L183
L187:
    LDW r0, [fp-4]
    STW r0, [g_room]
    LDW r0, [g_moves]
    SUB r0, 1
    STW r0, [g_moves]
    LDW r0, [g_moves]
    CMP r0, 0
    JGT L189
    PUSH 1
    CALL f_lose
    ADD sp, 4
    MOV r0, z
    JMP L183
L189:
    CALL f_enter_room
    LDW r0, [g_moves]
    CMP r0, 20
    JEQ L191
    LDW r0, [g_moves]
    CMP r0, 5
    JNE L190
L191:
    PUSH 13
    CALL f_ink
    ADD sp, 4
    LDW r2, [g_moves]
    STW r2, [g_arg]
    MOV r0, S131
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    PUSH 15
    CALL f_ink
    ADD sp, 4
L190:
    MOV r0, z
L183:
    MOV sp, fp
    POP fp
    RET
f_pop_item:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_loc]
    CMP r0, 100
    JEQ L193
    MOV r0, S132
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L192
L193:
    LDW r0, [g_npile]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_pile]
    LDW r1, [fp+8]
    CMP r0, r1
    JEQ L194
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_iname]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    LDW r0, [g_npile]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_pile]
    SHL r0, 2
    LDW r0, [r0+g_iname]
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    MOV r0, S133
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L192
L194:
    LDW r0, [g_npile]
    SUB r0, 1
    STW r0, [g_npile]
    LDW r0, [fp+8]
    SHL r0, 2
    MOV r2, 100
    STW r2, [r0+g_loc]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_iname]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    MOV r0, S134
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
L192:
    MOV sp, fp
    POP fp
    RET
f_take:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    LDW r0, [g_noun]
    CMP r0, 0
    JGE L196
    MOV r0, S135
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L195
L196:
    LDW r0, [g_noun]
    CMP r0, 30
    JLT L198
    LDW r0, [g_noun]
    CMP r0, 35
    JLT L197
L198:
    MOV r0, S136
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L195
L197:
    LDW r0, [g_noun]
    SUB r0, 30
    STW r0, [fp-4]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_iname]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_loc]
    CMP r0, 100
    JNE L199
    MOV r0, S137
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L195
L199:
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_loc]
    LDW r1, [g_room]
    CMP r0, r1
    JEQ L200
    MOV r0, S138
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L195
L200:
    LDW r0, [fp-4]
    CMP r0, 4
    JNE L201
    LDW r0, [g_room]
    CMP r0, 6
    JNE L201
    MOV r0, S139
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L195
L201:
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L202
    LDW r0, [g_room]
    CMP r0, 14
    JNE L202
    MOV r0, 983040
    LDW r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    LDW r0, [g_arg]
    AND r0, 1
    CMP r0, 0
    JNE L203
    MOV r0, S140
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L195
L203:
    MOV r2, 100
    STW r2, [g_loc]
    MOV r0, S141
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L195
L202:
    LDW r0, [g_room]
    CMP r0, 10
    JNE L204
    LDW r0, [fp-4]
    PUSH r0
    CALL f_pop_item
    ADD sp, 4
    MOV r0, z
    JMP L195
L204:
    LDW r0, [fp-4]
    SHL r0, 2
    MOV r2, 100
    STW r2, [r0+g_loc]
    MOV r0, S142
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
L195:
    MOV sp, fp
    POP fp
    RET
f_drop:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    LDW r0, [g_room]
    PUSH r0
    CALL f_kind
    ADD sp, 4
    STW r0, [fp-8]
    LDW r0, [g_noun]
    CMP r0, 0
    JGE L206
    MOV r0, S143
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L205
L206:
    LDW r0, [g_noun]
    CMP r0, 30
    JLT L208
    LDW r0, [g_noun]
    CMP r0, 35
    JLT L207
L208:
    MOV r0, S144
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L205
L207:
    LDW r0, [g_noun]
    SUB r0, 30
    STW r0, [fp-4]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_iname]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_loc]
    CMP r0, 100
    JEQ L209
    MOV r0, S145
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L205
L209:
    LDW r0, [fp-8]
    CMP r0, 1
    JNE L210
    MOV r0, S146
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L205
L210:
    LDW r0, [fp-8]
    CMP r0, 2
    JEQ L211
    MOV r0, S147
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L205
L211:
    LDW r0, [g_room]
    CMP r0, 10
    JNE L212
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L213
    MOV r0, S148
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L205
L213:
    LDW r0, [g_npile]
    SHL r0, 2
    LDW r2, [fp-4]
    STW r2, [r0+g_pile]
    LDW r0, [g_npile]
    ADD r0, 1
    STW r0, [g_npile]
    LDW r0, [fp-4]
    SHL r0, 2
    MOV r2, 10
    STW r2, [r0+g_loc]
    MOV r0, S149
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L205
L212:
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r2, [g_room]
    STW r2, [r0+g_loc]
    MOV r0, S150
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
L205:
    MOV sp, fp
    POP fp
    RET
f_examine:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    LDW r0, [g_noun]
    CMP r0, 0
    JGE L215
    MOV r0, S151
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L214
L215:
    LDW r0, [g_noun]
    CMP r0, 35
    JNE L216
    LDW r0, [g_room]
    CMP r0, 2
    JNE L217
    MOV r0, S152
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L218
L217:
    MOV r0, S153
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L218:
    MOV r0, z
    JMP L214
L216:
    LDW r0, [g_noun]
    CMP r0, 30
    JGE L219
    MOV r0, S154
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L214
L219:
    LDW r0, [g_noun]
    SUB r0, 30
    STW r0, [fp-4]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_iname]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_loc]
    CMP r0, 100
    JEQ L220
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_loc]
    LDW r1, [g_room]
    CMP r0, r1
    JEQ L220
    MOV r0, S155
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L214
L220:
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_idesc]
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
L214:
    MOV sp, fp
    POP fp
    RET
f_inventory:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 100
    MOV r0, S156
    PUSH r0
    CALL f_list_at
    ADD sp, 8
    CMP r0, 0
    JNE L222
    MOV r0, S157
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L222:
    MOV r0, z
L221:
    MOV sp, fp
    POP fp
    RET
f_do_pop:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_room]
    CMP r0, 10
    JEQ L224
    MOV r0, S158
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L223
L224:
    LDW r0, [g_npile]
    CMP r0, 0
    JNE L225
    MOV r0, S159
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L223
L225:
    LDW r0, [g_npile]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_pile]
    PUSH r0
    CALL f_pop_item
    ADD sp, 4
    MOV r0, z
L223:
    MOV sp, fp
    POP fp
    RET
f_do_write:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    LDW r0, [g_room]
    PUSH r0
    CALL f_kind
    ADD sp, 4
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, 1
    JNE L227
    LDW r0, [g_dared]
    CMP r0, 3
    JEQ L228
    MOV r0, S160
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, 3
    STW r0, [g_dare]
    MOV r0, z
    JMP L226
L228:
    PUSH 2
    CALL f_lose
    ADD sp, 4
    MOV r0, z
    JMP L226
L227:
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L229
    MOV r0, S161
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L226
L229:
    LDW r0, [g_room]
    CMP r0, 11
    JNE L230
    MOV r0, S162
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, 955898
    PUSH r0
    MOV r0, 9
    PUSH r0
    MOV r0, 6
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, z
    JMP L226
L230:
    LDW r0, [g_room]
    CMP r0, 16
    JNE L231
    MOV r0, 983056
    MOV r1, 440
    STW r1, [r0]
    MOV r0, 983060
    MOV r1, 200
    STW r1, [r0]
    MOV r0, S163
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L226
L231:
    LDW r0, [g_room]
    CMP r0, 17
    JNE L232
    MOV r0, 983064
    MOV r1, 33
    STW r1, [r0]
    MOV r0, S164
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L226
L232:
    LDW r0, [g_room]
    CMP r0, 15
    JNE L233
    MOV r0, S165
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L226
L233:
    LDW r0, [fp-4]
    CMP r0, 3
    JNE L234
    MOV r0, S166
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L226
L234:
    MOV r0, 524288
    PUSH r0
    MOV r0, 524288
    LDB r0, [r0]
    ADD r0, 1
    MOV r1, r0
    POP r0
    STB r1, [r0]
    MOV r0, 524288
    LDB r0, [r0]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    MOV r0, S167
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
L226:
    MOV sp, fp
    POP fp
    RET
f_do_wait:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_room]
    PUSH r0
    CALL f_kind
    ADD sp, 4
    CMP r0, 0
    JNE L236
    MOV r0, S168
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L235
L236:
    MOV r0, S169
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    LDW r0, [g_room]
    STW r0, [g_ret_room]
    MOV r0, 2
    STW r0, [g_room]
    CALL f_enter_room
    MOV r0, z
L235:
    MOV sp, fp
    POP fp
    RET
f_do_iret:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_room]
    CMP r0, 2
    JNE L238
    MOV r0, S170
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    LDW r0, [g_ret_room]
    STW r0, [g_room]
    CALL f_enter_room
    MOV r0, z
    JMP L237
L238:
    LDW r0, [g_room]
    PUSH r0
    CALL f_kind
    ADD sp, 4
    CMP r0, 0
    JNE L239
    MOV r0, S171
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L240
L239:
    MOV r0, S172
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L240:
    MOV r0, z
L237:
    MOV sp, fp
    POP fp
    RET
f_do_copy:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_room]
    CMP r0, 6
    JNE L242
    LDW r0, [g_loc+16]
    CMP r0, 6
    JNE L242
    MOV r2, 100
    STW r2, [g_loc+16]
    MOV r0, S173
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L241
L242:
    MOV r0, S174
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
L241:
    MOV sp, fp
    POP fp
    RET
f_do_sys:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    LDW r0, [g_hasnum]
    CMP r0, 0
    JNE L244
    MOV r0, S175
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L243
L244:
    LDW r2, [g_numv]
    STW r2, [g_arg]
    LDW r0, [g_numv]
    CMP r0, 0
    JLT L246
    LDW r0, [g_numv]
    CMP r0, 19
    JLE L245
L246:
    SYS 99
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    MOV r0, S176
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L243
L245:
    LDW r0, [g_numv]
    CMP r0, 0
    JNE L247
    MOV r0, 2
    STW r0, [g_state]
    MOV r0, z
    JMP L243
L247:
    LDW r0, [g_numv]
    SHL r0, 2
    LDW r0, [r0+g_sname]
    PUSH r0
    POP r2
    STW r2, [g_arg+4]
    LDW r0, [g_numv]
    CMP r0, 13
    JNE L248
    PUSH 660
    PUSH 150
    CALL f_tone
    ADD sp, 8
    MOV r0, S177
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L243
L248:
    LDW r0, [g_numv]
    CMP r0, 5
    JNE L249
    CALL f_keys
    STW r0, [fp-4]
    JMP L250
L249:
    LDW r0, [g_numv]
    CMP r0, 6
    JNE L251
    CALL f_frame
    STW r0, [fp-4]
    JMP L252
L251:
    LDW r0, [g_numv]
    CMP r0, 7
    JNE L253
    CALL f_ticks
    STW r0, [fp-4]
    JMP L254
L253:
    LDW r0, [g_numv]
    CMP r0, 14
    JNE L255
    PUSH 100
    CALL f_rand
    ADD sp, 4
    STW r0, [fp-4]
    JMP L256
L255:
    MOV r0, S178
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L243
L256:
L254:
L252:
L250:
    LDW r2, [fp-4]
    STW r2, [g_arg+8]
    MOV r0, S179
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
L243:
    MOV sp, fp
    POP fp
    RET
f_use:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    LDW r0, [g_noun]
    CMP r0, 0
    JGE L258
    MOV r0, S180
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L257
L258:
    LDW r0, [g_noun]
    CMP r0, 35
    JNE L259
    CALL f_do_iret
    MOV r0, z
    JMP L257
L259:
    LDW r0, [g_noun]
    CMP r0, 30
    JGE L260
    MOV r0, S181
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L257
L260:
    LDW r0, [g_noun]
    SUB r0, 30
    STW r0, [fp-4]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_iname]
    PUSH r0
    POP r2
    STW r2, [g_arg]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_loc]
    CMP r0, 100
    JEQ L261
    MOV r0, S182
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L257
L261:
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L262
    CALL f_do_pop
    JMP L263
L262:
    LDW r0, [fp-4]
    CMP r0, 1
    JNE L264
    CALL f_do_write
    JMP L265
L264:
    LDW r0, [fp-4]
    CMP r0, 2
    JNE L266
    CALL f_do_wait
    JMP L267
L266:
    LDW r0, [fp-4]
    CMP r0, 3
    JNE L268
    CALL f_do_copy
    JMP L269
L268:
    CALL f_do_sys
L269:
L267:
L265:
L263:
    MOV r0, z
L257:
    MOV sp, fp
    POP fp
    RET
f_help:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, S183
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
L270:
    MOV sp, fp
    POP fp
    RET
f_hint:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_loc+16]
    CMP r0, 100
    JNE L272
    MOV r0, S184
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L273
L272:
    LDW r0, [g_loc+12]
    CMP r0, 100
    JNE L274
    LDW r0, [g_room]
    PUSH r0
    CALL f_kind
    ADD sp, 4
    CMP r0, 0
    JNE L275
    MOV r0, S185
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L276
L275:
    MOV r0, S186
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L276:
    JMP L277
L274:
    LDW r0, [g_room]
    PUSH r0
    CALL f_kind
    ADD sp, 4
    CMP r0, 0
    JNE L278
    MOV r0, S187
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L279
L278:
    LDW r0, [g_loc+8]
    CMP r0, 100
    JNE L280
    MOV r0, S188
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L281
L280:
    LDW r0, [g_loc]
    CMP r0, 100
    JNE L282
    MOV r0, S189
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L283
L282:
    MOV r0, S190
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L283:
L281:
L279:
L277:
L273:
    MOV r0, z
L271:
    MOV sp, fp
    POP fp
    RET
f_act:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_dare]
    STW r0, [g_dared]
    MOV r0, z
    STW r0, [g_dare]
    LDW r0, [g_badword]
    CMP r0, 0
    JEQ L285
    LDW r2, [g_badword]
    STW r2, [g_arg]
    MOV r0, S191
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L284
L285:
    LDW r0, [g_verb]
    CMP r0, 0
    JGE L286
    MOV r0, S192
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L284
L286:
    LDW r0, [g_verb]
    CMP r0, 60
    JNE L287
    MOV r0, S193
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, z
    JMP L284
L287:
    LDW r0, [g_verb]
    CMP r0, 5
    JGT L288
    LDW r0, [g_verb]
    PUSH r0
    CALL f_walk
    ADD sp, 4
    MOV r0, z
    JMP L284
L288:
    LDW r0, [g_verb]
    CMP r0, 30
    JLT L289
    LDW r0, [g_verb]
    STW r0, [g_noun]
    MOV r0, 16
    STW r0, [g_verb]
L289:
    LDW r0, [g_verb]
    CMP r0, 10
    JNE L290
    LDW r0, [g_noun]
    CMP r0, 0
    JLT L291
    LDW r0, [g_noun]
    CMP r0, 5
    JGT L291
    LDW r0, [g_noun]
    PUSH r0
    CALL f_walk
    ADD sp, 4
    JMP L292
L291:
    MOV r0, S194
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L292:
    JMP L293
L290:
    LDW r0, [g_verb]
    CMP r0, 11
    JNE L294
    LDW r0, [g_noun]
    CMP r0, 0
    JGE L294
    PUSH 1
    CALL f_show_room
    ADD sp, 4
    JMP L295
L294:
    LDW r0, [g_verb]
    CMP r0, 11
    JEQ L297
    LDW r0, [g_verb]
    CMP r0, 12
    JNE L296
L297:
    CALL f_examine
    JMP L298
L296:
    LDW r0, [g_verb]
    CMP r0, 13
    JNE L299
    CALL f_take
    JMP L300
L299:
    LDW r0, [g_verb]
    CMP r0, 14
    JNE L301
    CALL f_drop
    JMP L302
L301:
    LDW r0, [g_verb]
    CMP r0, 15
    JNE L303
    CALL f_inventory
    JMP L304
L303:
    LDW r0, [g_verb]
    CMP r0, 16
    JNE L305
    CALL f_use
    JMP L306
L305:
    LDW r0, [g_verb]
    CMP r0, 17
    JNE L307
    CALL f_help
    JMP L308
L307:
    LDW r0, [g_verb]
    CMP r0, 18
    JNE L309
    CALL f_hint
    JMP L310
L309:
    LDW r0, [g_dared]
    CMP r0, 4
    JEQ L311
    MOV r0, S195
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, 4
    STW r0, [g_dare]
    JMP L312
L311:
    MOV r0, z
    STW r0, [g_state]
L312:
L310:
L308:
L306:
L304:
L302:
L300:
L298:
L295:
L293:
    MOV r0, z
L284:
    MOV sp, fp
    POP fp
    RET
f_title:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, z
    STW r0, [g_state]
    PUSH 0
    CALL f_cls
    ADD sp, 4
    MOV r0, z
    STW r0, [g_col]
    PUSH 9
    CALL f_ink
    ADD sp, 4
    MOV r0, S196
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    CALL f_nl
    PUSH 15
    CALL f_ink
    ADD sp, 4
    MOV r0, S197
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, S198
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r2, 150
    STW r2, [g_arg]
    MOV r0, S199
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    CALL f_nl
    PUSH 10
    CALL f_ink
    ADD sp, 4
    MOV r0, S200
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, S201
    PUSH r0
    CALL f_say
    ADD sp, 4
    MOV r0, 2
    STW r0, [g_ready]
L314:
    CALL f_getc
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, 10
    JNE L316
    JMP L315
L316:
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L317
    CALL f_frame
L317:
    JMP L314
L315:
    MOV r0, z
    STW r0, [g_ready]
    MOV r0, z
L313:
    MOV sp, fp
    POP fp
    RET
f_ending:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 0
    CALL f_cls
    ADD sp, 4
    MOV r0, z
    STW r0, [g_col]
    PUSH 15
    CALL f_ink
    ADD sp, 4
    LDW r0, [g_state]
    CMP r0, 2
    JNE L319
    MOV r0, S202
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    CALL f_nl
    PUSH 10
    CALL f_ink
    ADD sp, 4
    MOV r0, S203
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    CALL f_nl
    PUSH 9
    CALL f_ink
    ADD sp, 4
    MOV r0, 150
    LDW r1, [g_moves]
    SUB r0, r1
    PUSH r0
    POP r2
    STW r2, [g_arg]
    MOV r2, 150
    STW r2, [g_arg+4]
    MOV r0, S204
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    PUSH 523
    PUSH 100
    CALL f_tone
    ADD sp, 8
    PUSH 7
    CALL f_pause
    ADD sp, 4
    PUSH 659
    PUSH 100
    CALL f_tone
    ADD sp, 8
    PUSH 7
    CALL f_pause
    ADD sp, 4
    PUSH 784
    PUSH 200
    CALL f_tone
    ADD sp, 8
    JMP L320
L319:
    LDW r0, [g_why]
    CMP r0, 1
    JNE L321
    MOV r0, S205
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L322
L321:
    LDW r0, [g_why]
    CMP r0, 2
    JNE L323
    MOV r0, S206
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L324
L323:
    LDW r0, [g_why]
    CMP r0, 3
    JNE L325
    MOV r0, S207
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    JMP L326
L325:
    MOV r0, S208
    PUSH r0
    CALL f_sayl
    ADD sp, 4
L326:
L324:
L322:
    CALL f_nl
    PUSH 13
    CALL f_ink
    ADD sp, 4
    MOV r0, S209
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    PUSH 110
    PUSH 400
    CALL f_tone
    ADD sp, 8
L320:
    CALL f_nl
    PUSH 10
    CALL f_ink
    ADD sp, 4
    MOV r0, S210
    PUSH r0
    CALL f_sayl
    ADD sp, 4
    MOV r0, 3
    STW r0, [g_ready]
L327:
    CALL f_getc
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, 10
    JNE L329
    JMP L328
L329:
    LDW r0, [fp-4]
    CMP r0, 113
    JEQ L331
    LDW r0, [fp-4]
    CMP r0, 81
    JNE L330
L331:
    JMP L328
L330:
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L332
    CALL f_frame
L332:
    JMP L327
L328:
    MOV r0, z
    STW r0, [g_ready]
    LDW r0, [fp-4]
    CMP r0, 10
    SNE r0
    JMP L318
    MOV r0, z
L318:
    MOV sp, fp
    POP fp
    RET
f_main:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    LDW r0, [fp+4]
    STW r0, [g_ret_addr]
L334:
    CALL f_title
    CALL f_new_game
    PUSH 0
    CALL f_cls
    ADD sp, 4
    MOV r0, z
    STW r0, [g_col]
    CALL f_enter_room
L336:
    LDW r0, [g_state]
    CMP r0, 1
    JNE L337
    CALL f_read_line
    CALL f_parse
    CALL f_act
    JMP L336
L337:
    LDW r0, [g_state]
    CMP r0, 0
    JEQ L338
    CALL f_ending
    CMP r0, 0
    JEQ L339
    MOV r0, z
    JMP L333
L339:
L338:
    JMP L334
L335:
    MOV r0, z
L333:
    MOV sp, fp
    POP fp
    RET
.align 4
g_state:
    .zero 4
g_room:
    .zero 4
g_moves:
    .zero 4
g_why:
    .zero 4
g_ready:
    .zero 4
g_turns:
    .zero 4
g_loc:
    .zero 20
g_pile:
    .zero 32
g_npile:
    .zero 4
g_seen:
    .zero 80
g_ret_room:
    .zero 4
g_ret_addr:
    .zero 4
g_dare:
    .zero 4
g_dared:
    .zero 4
g_arg:
    .zero 16
g_wbuf:
    .zero 40
g_wlen:
    .zero 4
g_col:
    .zero 4
g_line:
    .zero 32
g_tmp:
    .zero 8
g_verb:
    .zero 4
g_noun:
    .zero 4
g_numv:
    .zero 4
g_hasnum:
    .zero 4
g_badword:
    .zero 4
g_wtext:
    .word S0, S1, S2, S3, S4, S5, S6, S7, S8, S9, S10, S11, S12, S13, S14, S15
    .word S16, S17, S18, S19, S20, S21, S22, S23, S24, S25, S26, S27, S28, S29, S30, S31
    .word S32, S33, S34, S35, S36, S37, S38, S39, S40, S41, S42, S43, S44, 0
g_wcode:
    .word 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 10, 11, 11
    .word 12, 12, 12, 13, 13, 14, 14, 15, 15, 15, 16, 16, 17, 17, 18, 19
    .word 19, 19, 30, 31, 31, 32, 33, 34, 35, 99, 99, 99, 99
g_iname:
    .word S45, S46, S47, S48, S49
g_idesc:
    .word S50, S51, S52, S53, S54
g_sname:
    .word S55, S56, S57, S58, S59, S60, S61, S62, S63, S64, S65, S66, S67, S68, S69, S70
    .word S71, S72, S73, S74
g_rname:
    .word S75, S76, S77, S78, S79, S80, S81, S82, S83, S84, S85, S86, S87, S88, S89, S90
    .word S91, S92, S93, S94
g_rdesc:
    .word S95, S96, S97, S98, S99, S100, S101, S102, S103, S104, S105, S106, S107, S108, S109, S110
    .word S111, S112, S113, S114
g_exits:
    .word 69275714, 174163010, 71370818, 136382530, 69247042, 69444674, 69478466, 69512258, 69546050, 69579842, 69613634, 69647426, 69681218, 691525201, 69274114, 69273680
    .word 539035714, 83953730, 69752898, 69894210
g_raddr:
    .word 0, 0, 0, 0, 0, 0, 0, 262144, 0, 524288, 0, 917504, 955904, 0, 983040, 0
    .word 983056, 983064, 983068, 1048575
S0:
    .byte 110, 0
S1:
    .byte 110, 111, 114, 116, 104, 0
S2:
    .byte 115, 0
S3:
    .byte 115, 111, 117, 116, 104, 0
S4:
    .byte 101, 0
S5:
    .byte 101, 97, 115, 116, 0
S6:
    .byte 119, 0
S7:
    .byte 119, 101, 115, 116, 0
S8:
    .byte 117, 0
S9:
    .byte 117, 112, 0
S10:
    .byte 100, 0
S11:
    .byte 100, 111, 119, 110, 0
S12:
    .byte 103, 111, 0
S13:
    .byte 119, 97, 108, 107, 0
S14:
    .byte 108, 111, 111, 107, 0
S15:
    .byte 108, 0
S16:
    .byte 101, 120, 97, 109, 105, 110, 101, 0
S17:
    .byte 120, 0
S18:
    .byte 114, 101, 97, 100, 0
S19:
    .byte 116, 97, 107, 101, 0
S20:
    .byte 103, 101, 116, 0
S21:
    .byte 100, 114, 111, 112, 0
S22:
    .byte 112, 117, 115, 104, 0
S23:
    .byte 105, 110, 118, 101, 110, 116, 111, 114, 121, 0
S24:
    .byte 105, 0
S25:
    .byte 105, 110, 118, 0
S26:
    .byte 117, 115, 101, 0
S27:
    .byte 114, 117, 110, 0
S28:
    .byte 104, 101, 108, 112, 0
S29:
    .byte 63, 0
S30:
    .byte 104, 105, 110, 116, 0
S31:
    .byte 113, 117, 105, 116, 0
S32:
    .byte 113, 0
S33:
    .byte 101, 120, 105, 116, 0
S34:
    .byte 112, 111, 112, 0
S35:
    .byte 115, 116, 119, 0
S36:
    .byte 119, 114, 105, 116, 101, 0
S37:
    .byte 119, 97, 105, 116, 0
S38:
    .byte 99, 111, 112, 121, 0
S39:
    .byte 115, 121, 115, 0
S40:
    .byte 105, 114, 101, 116, 0
S41:
    .byte 116, 104, 101, 0
S42:
    .byte 97, 0
S43:
    .byte 116, 111, 0
S44:
    .byte 97, 116, 0
S45:
    .byte 80, 79, 80, 0
S46:
    .byte 83, 84, 87, 0
S47:
    .byte 87, 65, 73, 84, 0
S48:
    .byte 67, 79, 80, 89, 0
S49:
    .byte 83, 89, 83, 0
S50:
    .byte 80, 79, 80, 32, 97, 44, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 49, 53, 46, 32, 97, 32, 61, 32, 109, 101, 109, 51, 50, 91, 115, 112, 93, 44, 32, 116, 104, 101, 110, 32, 115, 112, 32, 61, 32, 115, 112, 32, 43, 32, 52, 46, 32, 73, 116, 32, 116, 97, 107, 101, 115, 32, 116, 104, 101, 32, 116, 111, 112, 32, 119, 111, 114, 100, 32, 111, 102, 102, 32, 116, 104, 101, 32, 115, 116, 97, 99, 107, 46, 0
S51:
    .byte 83, 84, 87, 32, 97, 44, 32, 91, 83, 93, 44, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 49, 50, 46, 32, 109, 101, 109, 51, 50, 91, 83, 93, 32, 61, 32, 97, 46, 32, 73, 116, 32, 119, 114, 105, 116, 101, 115, 32, 111, 110, 101, 32, 119, 111, 114, 100, 32, 116, 111, 32, 109, 101, 109, 111, 114, 121, 46, 32, 84, 121, 112, 101, 32, 87, 82, 73, 84, 69, 32, 116, 111, 32, 117, 115, 101, 32, 105, 116, 46, 0
S52:
    .byte 87, 65, 73, 84, 44, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 49, 66, 46, 32, 73, 116, 32, 115, 116, 111, 112, 115, 32, 116, 104, 101, 32, 112, 114, 111, 103, 114, 97, 109, 32, 117, 110, 116, 105, 108, 32, 97, 110, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 32, 97, 114, 114, 105, 118, 101, 115, 46, 0
S53:
    .byte 67, 79, 80, 89, 32, 97, 44, 32, 83, 44, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 49, 69, 46, 32, 73, 116, 32, 99, 111, 112, 105, 101, 115, 32, 114, 48, 32, 98, 121, 116, 101, 115, 32, 102, 114, 111, 109, 32, 97, 100, 100, 114, 101, 115, 115, 32, 83, 32, 116, 111, 32, 97, 100, 100, 114, 101, 115, 115, 32, 97, 44, 32, 108, 111, 119, 101, 115, 116, 32, 97, 100, 100, 114, 101, 115, 115, 32, 102, 105, 114, 115, 116, 46, 0
S54:
    .byte 83, 89, 83, 32, 83, 44, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 49, 57, 46, 32, 73, 116, 32, 112, 117, 115, 104, 101, 115, 32, 116, 104, 101, 32, 97, 100, 100, 114, 101, 115, 115, 32, 111, 102, 32, 116, 104, 101, 32, 110, 101, 120, 116, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 44, 32, 112, 117, 115, 104, 101, 115, 32, 116, 104, 101, 32, 102, 108, 97, 103, 115, 44, 32, 115, 101, 116, 115, 32, 114, 48, 32, 61, 32, 83, 32, 97, 110, 100, 32, 108, 111, 97, 100, 115, 32, 112, 99, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 48, 120, 48, 67, 46, 32, 84, 121, 112, 101, 32, 83, 89, 83, 32, 97, 110, 100, 32, 97, 32, 110, 117, 109, 98, 101, 114, 32, 116, 111, 32, 117, 115, 101, 32, 105, 116, 46, 0
S55:
    .byte 101, 120, 105, 116, 0
S56:
    .byte 112, 117, 116, 99, 0
S57:
    .byte 112, 117, 116, 115, 0
S58:
    .byte 112, 117, 116, 110, 0
S59:
    .byte 103, 101, 116, 99, 0
S60:
    .byte 107, 101, 121, 115, 0
S61:
    .byte 102, 114, 97, 109, 101, 0
S62:
    .byte 116, 105, 99, 107, 115, 0
S63:
    .byte 99, 108, 115, 0
S64:
    .byte 112, 115, 101, 116, 0
S65:
    .byte 114, 101, 99, 116, 0
S66:
    .byte 116, 101, 120, 116, 0
S67:
    .byte 110, 117, 109, 0
S68:
    .byte 116, 111, 110, 101, 0
S69:
    .byte 114, 97, 110, 100, 0
S70:
    .byte 115, 114, 97, 110, 100, 0
S71:
    .byte 108, 111, 99, 97, 116, 101, 0
S72:
    .byte 99, 111, 108, 111, 114, 0
S73:
    .byte 112, 103, 101, 116, 0
S74:
    .byte 98, 108, 105, 116, 0
S75:
    .byte 86, 69, 67, 84, 79, 82, 83, 32, 40, 48, 120, 48, 48, 48, 48, 48, 41, 0
S76:
    .byte 75, 69, 82, 78, 69, 76, 32, 67, 79, 68, 69, 32, 40, 48, 120, 48, 48, 48, 49, 48, 41, 0
S77:
    .byte 84, 73, 77, 69, 82, 32, 72, 65, 78, 68, 76, 69, 82, 0
S78:
    .byte 83, 89, 83, 84, 69, 77, 32, 67, 65, 76, 76, 32, 84, 65, 66, 76, 69, 0
S79:
    .byte 83, 84, 79, 82, 69, 32, 72, 69, 65, 68, 69, 82, 32, 40, 48, 120, 49, 48, 48, 48, 48, 41, 0
S80:
    .byte 68, 73, 82, 69, 67, 84, 79, 82, 89, 32, 40, 48, 120, 49, 48, 48, 49, 48, 41, 0
S81:
    .byte 83, 84, 79, 82, 69, 68, 32, 80, 82, 79, 71, 82, 65, 77, 83, 0
S82:
    .byte 76, 79, 65, 68, 32, 65, 68, 68, 82, 69, 83, 83, 32, 40, 48, 120, 52, 48, 48, 48, 48, 41, 0
S83:
    .byte 71, 76, 79, 66, 65, 76, 83, 32, 65, 78, 68, 32, 83, 84, 82, 73, 78, 71, 83, 0
S84:
    .byte 70, 82, 69, 69, 32, 82, 65, 77, 0
S85:
    .byte 84, 72, 69, 32, 83, 84, 65, 67, 75, 0
S86:
    .byte 86, 73, 68, 69, 79, 32, 77, 69, 77, 79, 82, 89, 32, 40, 48, 120, 69, 48, 48, 48, 48, 41, 0
S87:
    .byte 85, 78, 76, 73, 83, 84, 69, 68, 32, 77, 69, 77, 79, 82, 89, 32, 40, 48, 120, 69, 57, 54, 48, 48, 41, 0
S88:
    .byte 68, 69, 86, 73, 67, 69, 32, 82, 69, 71, 73, 83, 84, 69, 82, 83, 32, 40, 48, 120, 70, 48, 48, 48, 48, 41, 0
S89:
    .byte 75, 69, 89, 66, 79, 65, 82, 68, 32, 68, 69, 86, 73, 67, 69, 0
S90:
    .byte 84, 73, 77, 69, 82, 32, 68, 69, 86, 73, 67, 69, 0
S91:
    .byte 83, 79, 85, 78, 68, 32, 68, 69, 86, 73, 67, 69, 0
S92:
    .byte 83, 69, 82, 73, 65, 76, 32, 80, 79, 82, 84, 32, 40, 48, 120, 70, 48, 48, 49, 56, 41, 0
S93:
    .byte 70, 65, 85, 76, 84, 32, 82, 69, 71, 73, 83, 84, 69, 82, 32, 40, 48, 120, 70, 48, 48, 49, 67, 41, 0
S94:
    .byte 69, 68, 71, 69, 32, 79, 70, 32, 77, 69, 77, 79, 82, 89, 32, 40, 48, 120, 70, 70, 70, 70, 70, 41, 0
S95:
    .byte 84, 104, 101, 32, 102, 105, 114, 115, 116, 32, 49, 54, 32, 98, 121, 116, 101, 115, 32, 111, 102, 32, 109, 101, 109, 111, 114, 121, 32, 97, 114, 101, 32, 102, 111, 117, 114, 32, 118, 101, 99, 116, 111, 114, 115, 46, 32, 82, 101, 115, 101, 116, 32, 97, 116, 32, 48, 120, 48, 48, 32, 114, 101, 97, 100, 115, 32, 37, 120, 46, 32, 70, 97, 117, 108, 116, 32, 97, 116, 32, 48, 120, 48, 52, 32, 114, 101, 97, 100, 115, 32, 37, 120, 46, 32, 84, 105, 109, 101, 114, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 32, 97, 116, 32, 48, 120, 48, 56, 32, 114, 101, 97, 100, 115, 32, 37, 120, 46, 32, 83, 121, 115, 116, 101, 109, 32, 99, 97, 108, 108, 32, 97, 116, 32, 48, 120, 48, 67, 32, 114, 101, 97, 100, 115, 32, 37, 120, 46, 32, 83, 89, 83, 32, 108, 111, 97, 100, 115, 32, 112, 99, 32, 102, 114, 111, 109, 32, 116, 104, 97, 116, 32, 108, 97, 115, 116, 32, 119, 111, 114, 100, 46, 32, 65, 100, 100, 114, 101, 115, 115, 32, 48, 32, 105, 115, 32, 116, 104, 101, 32, 108, 111, 119, 101, 115, 116, 32, 97, 100, 100, 114, 101, 115, 115, 44, 32, 115, 111, 32, 110, 111, 116, 104, 105, 110, 103, 32, 108, 105, 101, 115, 32, 119, 101, 115, 116, 46, 0
S96:
    .byte 84, 104, 105, 115, 32, 105, 115, 32, 116, 104, 101, 32, 99, 111, 100, 101, 32, 111, 102, 32, 72, 101, 97, 114, 116, 104, 44, 32, 116, 104, 101, 32, 111, 112, 101, 114, 97, 116, 105, 110, 103, 32, 115, 121, 115, 116, 101, 109, 46, 32, 73, 116, 32, 104, 111, 108, 100, 115, 32, 116, 104, 101, 32, 114, 101, 115, 101, 116, 32, 99, 111, 100, 101, 44, 32, 116, 104, 101, 32, 102, 97, 117, 108, 116, 32, 104, 97, 110, 100, 108, 101, 114, 44, 32, 116, 104, 101, 32, 99, 111, 110, 115, 111, 108, 101, 32, 116, 104, 97, 116, 32, 100, 114, 97, 119, 115, 32, 101, 118, 101, 114, 121, 32, 108, 101, 116, 116, 101, 114, 32, 121, 111, 117, 32, 114, 101, 97, 100, 44, 32, 97, 110, 100, 32, 116, 104, 101, 32, 115, 104, 101, 108, 108, 46, 32, 84, 104, 101, 32, 116, 105, 109, 101, 114, 32, 104, 97, 110, 100, 108, 101, 114, 32, 105, 115, 32, 100, 111, 119, 110, 46, 32, 84, 104, 101, 32, 115, 121, 115, 116, 101, 109, 32, 99, 97, 108, 108, 32, 116, 97, 98, 108, 101, 32, 105, 115, 32, 117, 112, 46, 32, 69, 97, 115, 116, 32, 105, 115, 32, 116, 104, 101, 32, 117, 110, 117, 115, 101, 100, 32, 101, 110, 100, 32, 111, 102, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 97, 114, 101, 97, 46, 32, 73, 116, 115, 32, 98, 121, 116, 101, 115, 32, 97, 114, 101, 32, 48, 44, 32, 97, 110, 100, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 48, 48, 32, 105, 115, 32, 72, 65, 76, 84, 46, 0
S97:
    .byte 84, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 48, 120, 48, 56, 32, 112, 111, 105, 110, 116, 115, 32, 104, 101, 114, 101, 46, 32, 84, 104, 101, 32, 104, 97, 110, 100, 108, 101, 114, 32, 97, 100, 100, 115, 32, 49, 32, 116, 111, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 39, 115, 32, 116, 105, 99, 107, 32, 99, 111, 117, 110, 116, 44, 32, 119, 104, 105, 99, 104, 32, 105, 115, 32, 37, 100, 32, 110, 111, 119, 46, 32, 87, 104, 105, 108, 101, 32, 97, 32, 112, 114, 111, 103, 114, 97, 109, 32, 114, 117, 110, 115, 32, 105, 116, 32, 97, 108, 115, 111, 32, 114, 101, 97, 100, 115, 32, 75, 69, 89, 83, 46, 32, 73, 102, 32, 69, 115, 99, 32, 105, 115, 32, 104, 101, 108, 100, 44, 32, 105, 116, 32, 101, 110, 100, 115, 32, 116, 104, 101, 32, 112, 114, 111, 103, 114, 97, 109, 32, 119, 105, 116, 104, 32, 101, 120, 105, 116, 32, 99, 111, 100, 101, 32, 45, 49, 46, 32, 84, 104, 101, 32, 67, 80, 85, 32, 99, 108, 101, 97, 114, 101, 100, 32, 73, 69, 32, 119, 104, 101, 110, 32, 105, 116, 32, 116, 111, 111, 107, 32, 116, 104, 101, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 44, 32, 115, 111, 32, 110, 111, 32, 111, 116, 104, 101, 114, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 32, 105, 115, 32, 116, 97, 107, 101, 110, 32, 105, 110, 32, 104, 101, 114, 101, 46, 32, 84, 104, 101, 32, 104, 97, 110, 100, 108, 101, 114, 32, 101, 110, 100, 115, 32, 119, 105, 116, 104, 32, 73, 82, 69, 84, 44, 32, 119, 104, 105, 99, 104, 32, 112, 111, 112, 115, 32, 116, 104, 101, 32, 102, 108, 97, 103, 115, 32, 97, 110, 100, 32, 112, 99, 46, 0
S98:
    .byte 83, 89, 83, 32, 110, 32, 112, 117, 116, 115, 32, 110, 32, 105, 110, 32, 114, 48, 32, 97, 110, 100, 32, 101, 110, 116, 101, 114, 115, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 46, 32, 65, 114, 103, 117, 109, 101, 110, 116, 115, 32, 97, 114, 101, 32, 105, 110, 32, 114, 49, 32, 116, 111, 32, 114, 53, 44, 32, 97, 110, 100, 32, 116, 104, 101, 32, 114, 101, 115, 117, 108, 116, 32, 99, 111, 109, 101, 115, 32, 98, 97, 99, 107, 32, 105, 110, 32, 114, 48, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 99, 111, 109, 112, 97, 114, 101, 115, 32, 110, 32, 119, 105, 116, 104, 32, 50, 48, 46, 32, 65, 32, 108, 111, 119, 101, 114, 32, 110, 117, 109, 98, 101, 114, 32, 115, 101, 108, 101, 99, 116, 115, 32, 111, 110, 101, 32, 111, 102, 32, 116, 104, 101, 32, 50, 48, 32, 101, 110, 116, 114, 105, 101, 115, 32, 104, 101, 114, 101, 46, 32, 65, 110, 121, 32, 111, 116, 104, 101, 114, 32, 110, 117, 109, 98, 101, 114, 32, 114, 101, 116, 117, 114, 110, 115, 32, 45, 49, 46, 32, 84, 104, 101, 32, 101, 110, 116, 114, 105, 101, 115, 32, 102, 111, 108, 108, 111, 119, 46, 0
S99:
    .byte 84, 104, 101, 32, 112, 114, 111, 103, 114, 97, 109, 32, 115, 116, 111, 114, 101, 32, 98, 101, 103, 105, 110, 115, 32, 104, 101, 114, 101, 46, 32, 73, 116, 115, 32, 102, 105, 114, 115, 116, 32, 102, 111, 117, 114, 32, 98, 121, 116, 101, 115, 32, 114, 101, 97, 100, 32, 37, 115, 46, 32, 84, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 48, 120, 49, 48, 48, 48, 52, 32, 105, 115, 32, 116, 104, 101, 32, 110, 117, 109, 98, 101, 114, 32, 111, 102, 32, 112, 114, 111, 103, 114, 97, 109, 115, 32, 97, 110, 100, 32, 114, 101, 97, 100, 115, 32, 37, 100, 46, 32, 84, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 48, 120, 49, 48, 48, 48, 56, 32, 105, 115, 32, 116, 104, 101, 32, 97, 117, 116, 111, 114, 117, 110, 32, 119, 111, 114, 100, 32, 97, 110, 100, 32, 114, 101, 97, 100, 115, 32, 37, 100, 46, 32, 87, 105, 116, 104, 32, 48, 32, 116, 104, 101, 114, 101, 44, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 115, 116, 97, 114, 116, 115, 32, 116, 104, 101, 32, 115, 104, 101, 108, 108, 32, 97, 116, 32, 98, 111, 111, 116, 46, 32, 87, 101, 115, 116, 32, 105, 115, 32, 116, 104, 101, 32, 117, 110, 117, 115, 101, 100, 32, 101, 110, 100, 32, 111, 102, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 97, 114, 101, 97, 46, 32, 84, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 48, 120, 70, 70, 70, 67, 32, 114, 101, 97, 100, 115, 32, 37, 100, 44, 32, 97, 110, 100, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 48, 48, 32, 105, 115, 32, 72, 65, 76, 84, 46, 0
S100:
    .byte 69, 97, 99, 104, 32, 112, 114, 111, 103, 114, 97, 109, 32, 104, 97, 115, 32, 97, 32, 51, 50, 45, 98, 121, 116, 101, 32, 101, 110, 116, 114, 121, 46, 32, 73, 116, 32, 104, 111, 108, 100, 115, 32, 49, 54, 32, 98, 121, 116, 101, 115, 32, 102, 111, 114, 32, 116, 104, 101, 32, 110, 97, 109, 101, 44, 32, 116, 104, 101, 110, 32, 116, 104, 101, 32, 97, 100, 100, 114, 101, 115, 115, 44, 32, 116, 104, 101, 32, 115, 105, 122, 101, 32, 97, 110, 100, 32, 116, 104, 101, 32, 97, 100, 100, 114, 101, 115, 115, 32, 111, 102, 32, 116, 104, 101, 32, 100, 101, 115, 99, 114, 105, 112, 116, 105, 111, 110, 46, 32, 84, 104, 101, 32, 101, 110, 116, 114, 105, 101, 115, 32, 102, 111, 108, 108, 111, 119, 46, 0
S101:
    .byte 84, 104, 101, 32, 112, 114, 111, 103, 114, 97, 109, 115, 32, 108, 105, 101, 32, 104, 101, 114, 101, 32, 98, 121, 116, 101, 32, 97, 102, 116, 101, 114, 32, 98, 121, 116, 101, 46, 32, 84, 104, 101, 32, 115, 116, 111, 114, 101, 32, 101, 110, 100, 115, 32, 97, 116, 32, 48, 120, 51, 70, 70, 70, 70, 46, 32, 65, 108, 108, 32, 111, 102, 32, 105, 116, 32, 105, 115, 32, 114, 101, 97, 100, 45, 111, 110, 108, 121, 46, 32, 65, 32, 119, 114, 105, 116, 101, 32, 99, 97, 117, 115, 101, 115, 32, 102, 97, 117, 108, 116, 32, 52, 44, 32, 97, 110, 100, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 101, 110, 100, 115, 32, 116, 104, 101, 32, 112, 114, 111, 103, 114, 97, 109, 32, 116, 104, 97, 116, 32, 116, 114, 105, 101, 100, 32, 105, 116, 46, 32, 80, 114, 111, 103, 114, 97, 109, 115, 32, 99, 97, 108, 108, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 119, 105, 116, 104, 32, 83, 89, 83, 44, 32, 115, 111, 32, 116, 104, 101, 115, 101, 32, 98, 121, 116, 101, 115, 32, 104, 111, 108, 100, 32, 109, 97, 110, 121, 32, 83, 89, 83, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 115, 46, 0
S102:
    .byte 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 99, 111, 112, 105, 101, 115, 32, 97, 32, 112, 114, 111, 103, 114, 97, 109, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 115, 116, 111, 114, 101, 32, 116, 111, 32, 116, 104, 105, 115, 32, 97, 100, 100, 114, 101, 115, 115, 32, 97, 110, 100, 32, 99, 97, 108, 108, 115, 32, 105, 116, 46, 32, 89, 111, 117, 32, 97, 114, 101, 32, 116, 104, 97, 116, 32, 112, 114, 111, 103, 114, 97, 109, 46, 32, 89, 111, 117, 114, 32, 102, 105, 114, 115, 116, 32, 98, 121, 116, 101, 32, 114, 101, 97, 100, 115, 32, 37, 120, 46, 32, 84, 104, 97, 116, 32, 105, 115, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 49, 54, 44, 32, 74, 77, 80, 44, 32, 119, 105, 116, 104, 32, 116, 104, 101, 32, 108, 111, 110, 103, 32, 98, 105, 116, 32, 48, 120, 56, 48, 46, 32, 73, 116, 32, 106, 117, 109, 112, 115, 32, 116, 111, 32, 109, 97, 105, 110, 32, 97, 116, 32, 37, 120, 46, 32, 82, 65, 77, 32, 102, 111, 114, 32, 116, 104, 101, 32, 114, 117, 110, 110, 105, 110, 103, 32, 112, 114, 111, 103, 114, 97, 109, 32, 103, 111, 101, 115, 32, 102, 114, 111, 109, 32, 104, 101, 114, 101, 32, 116, 111, 32, 48, 120, 68, 70, 70, 70, 70, 46, 32, 87, 101, 115, 116, 32, 105, 115, 32, 116, 111, 119, 97, 114, 100, 32, 108, 111, 119, 101, 114, 32, 97, 100, 100, 114, 101, 115, 115, 101, 115, 32, 97, 110, 100, 32, 101, 97, 115, 116, 32, 116, 111, 119, 97, 114, 100, 32, 104, 105, 103, 104, 101, 114, 32, 111, 110, 101, 115, 46, 0
S103:
    .byte 84, 104, 101, 32, 99, 111, 109, 112, 105, 108, 101, 114, 32, 112, 117, 116, 115, 32, 121, 111, 117, 114, 32, 99, 111, 100, 101, 32, 102, 105, 114, 115, 116, 44, 32, 116, 104, 101, 110, 32, 121, 111, 117, 114, 32, 103, 108, 111, 98, 97, 108, 32, 118, 97, 114, 105, 97, 98, 108, 101, 115, 44, 32, 116, 104, 101, 110, 32, 121, 111, 117, 114, 32, 115, 116, 114, 105, 110, 103, 115, 46, 32, 84, 104, 101, 32, 116, 97, 98, 108, 101, 32, 116, 104, 97, 116, 32, 115, 97, 121, 115, 32, 119, 104, 101, 114, 101, 32, 101, 97, 99, 104, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 32, 108, 105, 101, 115, 32, 115, 116, 97, 114, 116, 115, 32, 97, 116, 32, 37, 120, 46, 32, 84, 104, 101, 32, 115, 101, 110, 116, 101, 110, 99, 101, 32, 121, 111, 117, 32, 97, 114, 101, 32, 114, 101, 97, 100, 105, 110, 103, 32, 115, 116, 97, 114, 116, 115, 32, 97, 116, 32, 37, 120, 46, 0
S104:
    .byte 78, 111, 32, 99, 111, 100, 101, 32, 111, 114, 32, 100, 97, 116, 97, 32, 111, 102, 32, 121, 111, 117, 114, 115, 32, 105, 115, 32, 104, 101, 114, 101, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 100, 111, 101, 115, 32, 110, 111, 116, 32, 99, 108, 101, 97, 114, 32, 82, 65, 77, 32, 98, 101, 102, 111, 114, 101, 32, 105, 116, 32, 108, 111, 97, 100, 115, 32, 97, 32, 112, 114, 111, 103, 114, 97, 109, 44, 32, 115, 111, 32, 111, 108, 100, 32, 98, 121, 116, 101, 115, 32, 99, 97, 110, 32, 114, 101, 109, 97, 105, 110, 46, 32, 84, 104, 101, 32, 98, 121, 116, 101, 32, 97, 116, 32, 48, 120, 56, 48, 48, 48, 48, 32, 114, 101, 97, 100, 115, 32, 37, 100, 46, 0
S105:
    .byte 84, 104, 101, 32, 115, 116, 97, 99, 107, 32, 115, 116, 97, 114, 116, 115, 32, 97, 116, 32, 48, 120, 69, 48, 48, 48, 48, 32, 97, 110, 100, 32, 103, 114, 111, 119, 115, 32, 116, 111, 119, 97, 114, 100, 32, 108, 111, 119, 101, 114, 32, 97, 100, 100, 114, 101, 115, 115, 101, 115, 46, 32, 80, 85, 83, 72, 32, 108, 111, 119, 101, 114, 115, 32, 115, 112, 32, 98, 121, 32, 52, 32, 97, 110, 100, 32, 115, 116, 111, 114, 101, 115, 32, 97, 32, 119, 111, 114, 100, 46, 32, 80, 79, 80, 32, 114, 101, 97, 100, 115, 32, 116, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 115, 112, 32, 97, 110, 100, 32, 114, 97, 105, 115, 101, 115, 32, 115, 112, 32, 98, 121, 32, 52, 44, 32, 115, 111, 32, 116, 104, 101, 32, 108, 97, 115, 116, 32, 119, 111, 114, 100, 32, 112, 117, 115, 104, 101, 100, 32, 105, 115, 32, 116, 104, 101, 32, 102, 105, 114, 115, 116, 32, 111, 110, 101, 32, 98, 97, 99, 107, 46, 32, 89, 111, 117, 32, 115, 104, 97, 114, 101, 32, 116, 104, 105, 115, 32, 115, 116, 97, 99, 107, 32, 119, 105, 116, 104, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 46, 32, 65, 32, 108, 111, 99, 97, 108, 32, 118, 97, 114, 105, 97, 98, 108, 101, 32, 111, 102, 32, 116, 104, 101, 32, 102, 117, 110, 99, 116, 105, 111, 110, 32, 116, 104, 97, 116, 32, 98, 117, 105, 108, 116, 32, 116, 104, 105, 115, 32, 116, 101, 120, 116, 32, 105, 115, 32, 97, 116, 32, 37, 120, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 112, 117, 115, 104, 101, 100, 32, 116, 104, 101, 32, 114, 101, 116, 117, 114, 110, 32, 97, 100, 100, 114, 101, 115, 115, 32, 37, 120, 32, 119, 104, 101, 110, 32, 105, 116, 32, 99, 97, 108, 108, 101, 100, 32, 121, 111, 117, 46, 0
S106:
    .byte 84, 104, 101, 32, 115, 99, 114, 101, 101, 110, 32, 105, 115, 32, 50, 52, 48, 32, 98, 121, 32, 49, 54, 48, 32, 112, 105, 120, 101, 108, 115, 32, 119, 105, 116, 104, 32, 111, 110, 101, 32, 98, 121, 116, 101, 32, 112, 101, 114, 32, 112, 105, 120, 101, 108, 44, 32, 114, 111, 119, 32, 98, 121, 32, 114, 111, 119, 46, 32, 84, 104, 97, 116, 32, 105, 115, 32, 51, 56, 52, 48, 48, 32, 98, 121, 116, 101, 115, 44, 32, 117, 112, 32, 116, 111, 32, 48, 120, 69, 57, 53, 70, 70, 46, 32, 84, 104, 101, 32, 108, 111, 119, 32, 52, 32, 98, 105, 116, 115, 32, 111, 102, 32, 97, 32, 98, 121, 116, 101, 32, 112, 105, 99, 107, 32, 111, 110, 101, 32, 111, 102, 32, 49, 54, 32, 99, 111, 108, 111, 114, 115, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 100, 114, 97, 119, 115, 32, 101, 118, 101, 114, 121, 32, 108, 101, 116, 116, 101, 114, 32, 98, 121, 32, 119, 114, 105, 116, 105, 110, 103, 32, 98, 121, 116, 101, 115, 32, 104, 101, 114, 101, 46, 32, 84, 104, 101, 32, 102, 105, 114, 115, 116, 32, 98, 121, 116, 101, 32, 114, 101, 97, 100, 115, 32, 37, 100, 46, 0
S107:
    .byte 86, 105, 100, 101, 111, 32, 109, 101, 109, 111, 114, 121, 32, 101, 110, 100, 115, 32, 97, 116, 32, 48, 120, 69, 57, 53, 70, 70, 32, 97, 110, 100, 32, 116, 104, 101, 32, 100, 101, 118, 105, 99, 101, 32, 114, 101, 103, 105, 115, 116, 101, 114, 115, 32, 115, 116, 97, 114, 116, 32, 97, 116, 32, 48, 120, 70, 48, 48, 48, 48, 46, 32, 84, 104, 101, 32, 109, 101, 109, 111, 114, 121, 32, 109, 97, 112, 32, 108, 105, 115, 116, 115, 32, 110, 111, 116, 104, 105, 110, 103, 32, 105, 110, 32, 98, 101, 116, 119, 101, 101, 110, 46, 32, 84, 104, 101, 32, 101, 109, 117, 108, 97, 116, 111, 114, 32, 116, 114, 101, 97, 116, 115, 32, 116, 104, 101, 115, 101, 32, 50, 55, 49, 51, 54, 32, 98, 121, 116, 101, 115, 32, 97, 115, 32, 112, 108, 97, 105, 110, 32, 109, 101, 109, 111, 114, 121, 46, 32, 84, 104, 101, 32, 98, 121, 116, 101, 32, 97, 116, 32, 48, 120, 69, 57, 54, 48, 48, 32, 114, 101, 97, 100, 115, 32, 37, 100, 46, 0
S108:
    .byte 84, 104, 101, 32, 100, 101, 118, 105, 99, 101, 32, 114, 101, 103, 105, 115, 116, 101, 114, 115, 32, 97, 114, 101, 32, 51, 50, 45, 98, 105, 116, 32, 119, 111, 114, 100, 115, 32, 116, 104, 97, 116, 32, 115, 116, 97, 114, 116, 32, 97, 116, 32, 48, 120, 70, 48, 48, 48, 48, 46, 32, 75, 69, 89, 83, 32, 97, 110, 100, 32, 75, 69, 89, 67, 72, 44, 32, 116, 104, 101, 32, 107, 101, 121, 98, 111, 97, 114, 100, 44, 32, 97, 114, 101, 32, 110, 111, 114, 116, 104, 46, 32, 84, 73, 67, 75, 83, 32, 97, 110, 100, 32, 84, 73, 77, 69, 82, 95, 67, 84, 76, 44, 32, 116, 104, 101, 32, 116, 105, 109, 101, 114, 44, 32, 97, 114, 101, 32, 115, 111, 117, 116, 104, 46, 32, 83, 78, 68, 95, 70, 82, 69, 81, 32, 97, 110, 100, 32, 83, 78, 68, 95, 68, 85, 82, 44, 32, 116, 104, 101, 32, 115, 111, 117, 110, 100, 44, 32, 97, 114, 101, 32, 117, 112, 46, 32, 83, 69, 82, 73, 65, 76, 32, 105, 115, 32, 100, 111, 119, 110, 46, 32, 70, 65, 85, 76, 84, 32, 105, 115, 32, 101, 97, 115, 116, 46, 0
S109:
    .byte 75, 69, 89, 83, 32, 97, 116, 32, 48, 120, 70, 48, 48, 48, 48, 32, 115, 104, 111, 119, 115, 32, 116, 104, 101, 32, 98, 117, 116, 116, 111, 110, 115, 32, 104, 101, 108, 100, 32, 100, 111, 119, 110, 32, 114, 105, 103, 104, 116, 32, 110, 111, 119, 46, 32, 66, 105, 116, 32, 48, 44, 32, 118, 97, 108, 117, 101, 32, 49, 44, 32, 105, 115, 32, 116, 104, 101, 32, 85, 112, 32, 97, 114, 114, 111, 119, 46, 32, 66, 105, 116, 32, 54, 44, 32, 118, 97, 108, 117, 101, 32, 54, 52, 44, 32, 105, 115, 32, 69, 110, 116, 101, 114, 46, 32, 75, 69, 89, 83, 32, 114, 101, 97, 100, 115, 32, 37, 100, 32, 110, 111, 119, 46, 32, 75, 69, 89, 67, 72, 32, 97, 116, 32, 48, 120, 70, 48, 48, 48, 52, 32, 103, 105, 118, 101, 115, 32, 116, 104, 101, 32, 110, 101, 120, 116, 32, 116, 121, 112, 101, 100, 32, 99, 104, 97, 114, 97, 99, 116, 101, 114, 32, 97, 110, 100, 32, 114, 101, 109, 111, 118, 101, 115, 32, 105, 116, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 113, 117, 101, 117, 101, 46, 32, 84, 104, 101, 32, 113, 117, 101, 117, 101, 32, 104, 111, 108, 100, 115, 32, 54, 52, 32, 99, 104, 97, 114, 97, 99, 116, 101, 114, 115, 46, 0
S110:
    .byte 84, 73, 67, 75, 83, 32, 97, 116, 32, 48, 120, 70, 48, 48, 48, 56, 32, 99, 111, 117, 110, 116, 115, 32, 116, 105, 109, 101, 114, 32, 116, 105, 99, 107, 115, 32, 115, 105, 110, 99, 101, 32, 114, 101, 115, 101, 116, 46, 32, 84, 104, 101, 32, 116, 105, 109, 101, 114, 32, 116, 105, 99, 107, 115, 32, 54, 48, 32, 116, 105, 109, 101, 115, 32, 112, 101, 114, 32, 115, 101, 99, 111, 110, 100, 46, 32, 84, 73, 67, 75, 83, 32, 114, 101, 97, 100, 115, 32, 37, 100, 32, 110, 111, 119, 44, 32, 119, 104, 105, 99, 104, 32, 105, 115, 32, 37, 100, 32, 115, 101, 99, 111, 110, 100, 115, 46, 32, 66, 105, 116, 32, 48, 32, 111, 102, 32, 84, 73, 77, 69, 82, 95, 67, 84, 76, 32, 97, 116, 32, 48, 120, 70, 48, 48, 48, 67, 32, 101, 110, 97, 98, 108, 101, 115, 32, 116, 104, 101, 32, 116, 105, 109, 101, 114, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 44, 32, 97, 110, 100, 32, 84, 73, 77, 69, 82, 95, 67, 84, 76, 32, 114, 101, 97, 100, 115, 32, 37, 100, 46, 32, 73, 102, 32, 73, 69, 32, 105, 115, 32, 49, 44, 32, 116, 104, 101, 32, 67, 80, 85, 32, 116, 97, 107, 101, 115, 32, 116, 104, 101, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 32, 98, 101, 102, 111, 114, 101, 32, 116, 104, 101, 32, 110, 101, 120, 116, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 46, 32, 73, 116, 32, 112, 117, 115, 104, 101, 115, 32, 112, 99, 32, 97, 110, 100, 32, 116, 104, 101, 32, 102, 108, 97, 103, 115, 44, 32, 99, 108, 101, 97, 114, 115, 32, 73, 69, 32, 97, 110, 100, 32, 108, 111, 97, 100, 115, 32, 112, 99, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 48, 120, 48, 56, 46, 32, 87, 65, 73, 84, 32, 115, 116, 111, 112, 115, 32, 97, 32, 112, 114, 111, 103, 114, 97, 109, 32, 117, 110, 116, 105, 108, 32, 116, 104, 97, 116, 32, 104, 97, 112, 112, 101, 110, 115, 46, 0
S111:
    .byte 83, 78, 68, 95, 70, 82, 69, 81, 32, 97, 116, 32, 48, 120, 70, 48, 48, 49, 48, 32, 116, 97, 107, 101, 115, 32, 97, 32, 102, 114, 101, 113, 117, 101, 110, 99, 121, 32, 105, 110, 32, 104, 101, 114, 116, 122, 46, 32, 83, 78, 68, 95, 68, 85, 82, 32, 97, 116, 32, 48, 120, 70, 48, 48, 49, 52, 32, 116, 97, 107, 101, 115, 32, 97, 32, 108, 101, 110, 103, 116, 104, 32, 105, 110, 32, 109, 105, 108, 108, 105, 115, 101, 99, 111, 110, 100, 115, 46, 32, 65, 32, 119, 114, 105, 116, 101, 32, 116, 111, 32, 83, 78, 68, 95, 68, 85, 82, 32, 115, 116, 97, 114, 116, 115, 32, 97, 32, 115, 113, 117, 97, 114, 101, 45, 119, 97, 118, 101, 32, 116, 111, 110, 101, 32, 97, 116, 32, 116, 104, 101, 32, 102, 114, 101, 113, 117, 101, 110, 99, 121, 32, 105, 110, 32, 83, 78, 68, 95, 70, 82, 69, 81, 44, 32, 115, 111, 32, 116, 104, 101, 32, 102, 114, 101, 113, 117, 101, 110, 99, 121, 32, 104, 97, 115, 32, 116, 111, 32, 98, 101, 32, 119, 114, 105, 116, 116, 101, 110, 32, 102, 105, 114, 115, 116, 46, 32, 65, 32, 108, 101, 110, 103, 116, 104, 32, 111, 102, 32, 48, 32, 115, 116, 111, 112, 115, 32, 116, 104, 101, 32, 115, 111, 117, 110, 100, 46, 32, 66, 111, 116, 104, 32, 114, 101, 103, 105, 115, 116, 101, 114, 115, 32, 97, 114, 101, 32, 119, 114, 105, 116, 101, 45, 111, 110, 108, 121, 46, 32, 65, 32, 114, 101, 97, 100, 32, 111, 102, 32, 83, 78, 68, 95, 70, 82, 69, 81, 32, 103, 105, 118, 101, 115, 32, 37, 100, 46, 0
S112:
    .byte 65, 32, 98, 121, 116, 101, 32, 119, 114, 105, 116, 116, 101, 110, 32, 116, 111, 32, 83, 69, 82, 73, 65, 76, 32, 103, 111, 101, 115, 32, 116, 111, 32, 116, 104, 101, 32, 104, 111, 115, 116, 32, 99, 111, 110, 115, 111, 108, 101, 32, 111, 117, 116, 115, 105, 100, 101, 32, 116, 104, 105, 115, 32, 109, 97, 99, 104, 105, 110, 101, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 115, 101, 110, 100, 115, 32, 101, 118, 101, 114, 121, 32, 99, 111, 110, 115, 111, 108, 101, 32, 99, 104, 97, 114, 97, 99, 116, 101, 114, 32, 116, 104, 105, 115, 32, 119, 97, 121, 44, 32, 115, 111, 32, 101, 97, 99, 104, 32, 108, 101, 116, 116, 101, 114, 32, 121, 111, 117, 32, 114, 101, 97, 100, 32, 104, 97, 115, 32, 97, 108, 114, 101, 97, 100, 121, 32, 108, 101, 102, 116, 32, 116, 104, 114, 111, 117, 103, 104, 32, 104, 101, 114, 101, 46, 32, 84, 104, 101, 32, 114, 101, 103, 105, 115, 116, 101, 114, 32, 105, 115, 32, 119, 114, 105, 116, 101, 45, 111, 110, 108, 121, 44, 32, 97, 110, 100, 32, 110, 111, 116, 104, 105, 110, 103, 32, 99, 111, 109, 101, 115, 32, 98, 97, 99, 107, 32, 105, 110, 46, 32, 65, 32, 114, 101, 97, 100, 32, 103, 105, 118, 101, 115, 32, 37, 100, 46, 0
S113:
    .byte 70, 65, 85, 76, 84, 32, 104, 111, 108, 100, 115, 32, 116, 104, 101, 32, 99, 111, 100, 101, 32, 111, 102, 32, 116, 104, 101, 32, 108, 97, 115, 116, 32, 102, 97, 117, 108, 116, 46, 32, 49, 32, 105, 115, 32, 97, 110, 32, 117, 110, 107, 110, 111, 119, 110, 32, 111, 112, 99, 111, 100, 101, 46, 32, 50, 32, 105, 115, 32, 97, 32, 100, 105, 118, 105, 115, 105, 111, 110, 32, 98, 121, 32, 122, 101, 114, 111, 46, 32, 51, 32, 105, 115, 32, 97, 110, 32, 97, 100, 100, 114, 101, 115, 115, 32, 111, 117, 116, 115, 105, 100, 101, 32, 109, 101, 109, 111, 114, 121, 46, 32, 52, 32, 105, 115, 32, 97, 32, 119, 114, 105, 116, 101, 32, 116, 111, 32, 116, 104, 101, 32, 112, 114, 111, 103, 114, 97, 109, 32, 115, 116, 111, 114, 101, 46, 32, 73, 116, 32, 114, 101, 97, 100, 115, 32, 37, 100, 32, 110, 111, 119, 46, 32, 87, 104, 101, 110, 32, 97, 32, 114, 117, 110, 110, 105, 110, 103, 32, 112, 114, 111, 103, 114, 97, 109, 32, 102, 97, 117, 108, 116, 115, 44, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 101, 110, 100, 115, 32, 105, 116, 32, 119, 105, 116, 104, 32, 101, 120, 105, 116, 32, 99, 111, 100, 101, 32, 45, 50, 46, 32, 84, 104, 101, 32, 108, 97, 115, 116, 32, 98, 121, 116, 101, 32, 111, 102, 32, 109, 101, 109, 111, 114, 121, 32, 105, 115, 32, 101, 97, 115, 116, 46, 0
S114:
    .byte 77, 101, 109, 111, 114, 121, 32, 104, 97, 115, 32, 49, 32, 77, 105, 66, 46, 32, 73, 116, 115, 32, 108, 97, 115, 116, 32, 98, 121, 116, 101, 32, 105, 115, 32, 97, 116, 32, 48, 120, 70, 70, 70, 70, 70, 32, 97, 110, 100, 32, 114, 101, 97, 100, 115, 32, 37, 100, 46, 32, 80, 97, 115, 116, 32, 116, 104, 101, 32, 100, 101, 118, 105, 99, 101, 32, 114, 101, 103, 105, 115, 116, 101, 114, 115, 32, 97, 32, 114, 101, 97, 100, 32, 103, 105, 118, 101, 115, 32, 48, 32, 97, 110, 100, 32, 97, 32, 119, 114, 105, 116, 101, 32, 105, 115, 32, 105, 103, 110, 111, 114, 101, 100, 46, 32, 69, 97, 115, 116, 32, 111, 102, 32, 104, 101, 114, 101, 32, 105, 115, 32, 48, 120, 49, 48, 48, 48, 48, 48, 44, 32, 119, 104, 105, 99, 104, 32, 105, 115, 32, 111, 117, 116, 115, 105, 100, 101, 32, 109, 101, 109, 111, 114, 121, 46, 32, 65, 110, 32, 97, 99, 99, 101, 115, 115, 32, 116, 104, 101, 114, 101, 32, 99, 97, 117, 115, 101, 115, 32, 102, 97, 117, 108, 116, 32, 51, 46, 0
S115:
    .byte 50, 49, 52, 55, 52, 56, 51, 54, 52, 56, 0
S116:
    .byte 48, 120, 0
S117:
    .byte 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 0
S118:
    .byte 108, 111, 115, 116, 109, 101, 109, 0
S119:
    .byte 84, 104, 101, 32, 115, 104, 101, 108, 108, 32, 119, 97, 105, 116, 115, 32, 105, 110, 115, 105, 100, 101, 32, 105, 116, 115, 32, 114, 117, 110, 32, 99, 111, 109, 109, 97, 110, 100, 32, 117, 110, 116, 105, 108, 32, 116, 104, 101, 32, 114, 117, 110, 110, 105, 110, 103, 32, 112, 114, 111, 103, 114, 97, 109, 32, 101, 110, 100, 115, 46, 0
S120:
    .byte 84, 104, 101, 32, 97, 117, 116, 111, 114, 117, 110, 32, 119, 111, 114, 100, 32, 105, 115, 32, 115, 101, 116, 44, 32, 115, 111, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 115, 116, 97, 114, 116, 101, 100, 32, 121, 111, 117, 32, 97, 116, 32, 98, 111, 111, 116, 32, 97, 110, 100, 32, 110, 111, 32, 115, 104, 101, 108, 108, 32, 105, 115, 32, 119, 97, 105, 116, 105, 110, 103, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 104, 97, 108, 116, 115, 32, 116, 104, 101, 32, 67, 80, 85, 32, 119, 104, 101, 110, 32, 121, 111, 117, 32, 101, 110, 100, 46, 0
S121:
    .byte 37, 115, 58, 32, 37, 100, 32, 98, 121, 116, 101, 115, 32, 97, 116, 32, 37, 120, 0
S122:
    .byte 89, 111, 117, 114, 32, 111, 119, 110, 32, 115, 116, 111, 114, 101, 100, 32, 99, 111, 112, 121, 32, 115, 116, 97, 114, 116, 115, 32, 97, 116, 32, 37, 120, 32, 97, 110, 100, 32, 104, 97, 115, 32, 37, 100, 32, 98, 121, 116, 101, 115, 46, 0
S123:
    .byte 65, 32, 80, 79, 80, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 32, 105, 115, 32, 104, 101, 108, 100, 32, 98, 121, 32, 98, 105, 116, 32, 48, 32, 111, 102, 32, 75, 69, 89, 83, 46, 32, 73, 116, 32, 99, 111, 109, 101, 115, 32, 102, 114, 101, 101, 32, 111, 110, 108, 121, 32, 119, 104, 105, 108, 101, 32, 116, 104, 97, 116, 32, 98, 105, 116, 32, 105, 115, 32, 49, 46, 0
S124:
    .byte 79, 110, 32, 116, 104, 101, 32, 115, 116, 97, 99, 107, 44, 32, 116, 111, 112, 32, 119, 111, 114, 100, 32, 102, 105, 114, 115, 116, 58, 0
S125:
    .byte 89, 111, 117, 32, 115, 101, 101, 58, 0
S126:
    .byte 69, 120, 105, 116, 115, 58, 0
S127:
    .byte 62, 32, 0
S128:
    .byte 89, 111, 117, 32, 99, 97, 110, 110, 111, 116, 32, 103, 111, 32, 116, 104, 97, 116, 32, 119, 97, 121, 46, 0
S129:
    .byte 84, 104, 97, 116, 32, 119, 97, 121, 32, 108, 105, 101, 115, 32, 116, 104, 101, 32, 117, 110, 117, 115, 101, 100, 32, 101, 110, 100, 32, 111, 102, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 97, 114, 101, 97, 46, 32, 73, 116, 115, 32, 98, 121, 116, 101, 115, 32, 97, 114, 101, 32, 48, 44, 32, 97, 110, 100, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 48, 48, 32, 105, 115, 32, 72, 65, 76, 84, 46, 32, 84, 104, 101, 32, 67, 80, 85, 32, 119, 111, 117, 108, 100, 32, 115, 116, 111, 112, 32, 97, 110, 100, 32, 110, 101, 118, 101, 114, 32, 115, 116, 97, 114, 116, 32, 97, 103, 97, 105, 110, 46, 32, 84, 121, 112, 101, 32, 116, 104, 101, 32, 100, 105, 114, 101, 99, 116, 105, 111, 110, 32, 97, 103, 97, 105, 110, 32, 116, 111, 32, 103, 111, 32, 97, 110, 121, 119, 97, 121, 46, 0
S130:
    .byte 69, 97, 115, 116, 32, 111, 102, 32, 104, 101, 114, 101, 32, 105, 115, 32, 48, 120, 49, 48, 48, 48, 48, 48, 46, 32, 65, 110, 32, 97, 99, 99, 101, 115, 115, 32, 116, 104, 101, 114, 101, 32, 105, 115, 32, 102, 97, 117, 108, 116, 32, 51, 44, 32, 97, 110, 100, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 119, 111, 117, 108, 100, 32, 101, 110, 100, 32, 121, 111, 117, 46, 32, 84, 121, 112, 101, 32, 116, 104, 101, 32, 100, 105, 114, 101, 99, 116, 105, 111, 110, 32, 97, 103, 97, 105, 110, 32, 116, 111, 32, 114, 101, 97, 99, 104, 32, 111, 117, 116, 32, 97, 110, 121, 119, 97, 121, 46, 0
S131:
    .byte 79, 110, 108, 121, 32, 37, 100, 32, 109, 111, 118, 101, 115, 32, 97, 114, 101, 32, 108, 101, 102, 116, 46, 0
S132:
    .byte 84, 104, 101, 32, 119, 111, 114, 100, 115, 32, 97, 114, 101, 32, 111, 110, 32, 116, 104, 101, 32, 115, 116, 97, 99, 107, 46, 32, 79, 110, 108, 121, 32, 80, 79, 80, 32, 116, 97, 107, 101, 115, 32, 97, 32, 119, 111, 114, 100, 32, 111, 102, 102, 32, 116, 104, 101, 32, 115, 116, 97, 99, 107, 44, 32, 97, 110, 100, 32, 121, 111, 117, 32, 104, 111, 108, 100, 32, 110, 111, 32, 80, 79, 80, 46, 0
S133:
    .byte 37, 115, 32, 105, 115, 32, 110, 111, 116, 32, 116, 104, 101, 32, 116, 111, 112, 32, 119, 111, 114, 100, 46, 32, 80, 79, 80, 32, 103, 105, 118, 101, 115, 32, 111, 110, 108, 121, 32, 116, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 115, 112, 44, 32, 97, 110, 100, 32, 116, 104, 97, 116, 32, 105, 115, 32, 37, 115, 46, 0
S134:
    .byte 80, 79, 80, 32, 114, 101, 97, 100, 115, 32, 116, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 115, 112, 32, 97, 110, 100, 32, 114, 97, 105, 115, 101, 115, 32, 115, 112, 32, 98, 121, 32, 52, 46, 32, 89, 111, 117, 32, 104, 111, 108, 100, 32, 37, 115, 32, 110, 111, 119, 46, 0
S135:
    .byte 84, 97, 107, 101, 32, 119, 104, 97, 116, 63, 0
S136:
    .byte 89, 111, 117, 32, 99, 97, 110, 110, 111, 116, 32, 116, 97, 107, 101, 32, 116, 104, 97, 116, 46, 0
S137:
    .byte 89, 111, 117, 32, 97, 108, 114, 101, 97, 100, 121, 32, 104, 111, 108, 100, 32, 37, 115, 46, 0
S138:
    .byte 89, 111, 117, 32, 115, 101, 101, 32, 110, 111, 32, 37, 115, 32, 104, 101, 114, 101, 46, 0
S139:
    .byte 84, 104, 97, 116, 32, 83, 89, 83, 32, 105, 115, 32, 97, 32, 112, 97, 114, 116, 32, 111, 102, 32, 116, 104, 101, 32, 114, 101, 97, 100, 45, 111, 110, 108, 121, 32, 115, 116, 111, 114, 101, 46, 32, 84, 97, 107, 105, 110, 103, 32, 105, 116, 32, 97, 119, 97, 121, 32, 119, 111, 117, 108, 100, 32, 99, 104, 97, 110, 103, 101, 32, 116, 104, 101, 32, 115, 116, 111, 114, 101, 46, 32, 82, 101, 97, 100, 105, 110, 103, 32, 105, 115, 32, 97, 108, 108, 111, 119, 101, 100, 44, 32, 115, 111, 32, 105, 116, 32, 99, 97, 110, 32, 98, 101, 32, 99, 111, 112, 105, 101, 100, 46, 0
S140:
    .byte 80, 79, 80, 32, 100, 111, 101, 115, 32, 110, 111, 116, 32, 99, 111, 109, 101, 32, 102, 114, 101, 101, 46, 32, 75, 69, 89, 83, 32, 114, 101, 97, 100, 115, 32, 37, 100, 44, 32, 115, 111, 32, 98, 105, 116, 32, 48, 32, 105, 115, 32, 48, 46, 32, 72, 111, 108, 100, 32, 116, 104, 101, 32, 85, 112, 32, 97, 114, 114, 111, 119, 32, 100, 111, 119, 110, 32, 119, 104, 105, 108, 101, 32, 121, 111, 117, 32, 112, 114, 101, 115, 115, 32, 69, 110, 116, 101, 114, 46, 0
S141:
    .byte 75, 69, 89, 83, 32, 114, 101, 97, 100, 115, 32, 37, 100, 46, 32, 66, 105, 116, 32, 48, 32, 105, 115, 32, 49, 44, 32, 97, 110, 100, 32, 80, 79, 80, 32, 99, 111, 109, 101, 115, 32, 102, 114, 101, 101, 46, 32, 89, 111, 117, 32, 104, 111, 108, 100, 32, 80, 79, 80, 32, 110, 111, 119, 46, 0
S142:
    .byte 89, 111, 117, 32, 116, 97, 107, 101, 32, 37, 115, 46, 0
S143:
    .byte 68, 114, 111, 112, 32, 119, 104, 97, 116, 63, 0
S144:
    .byte 89, 111, 117, 32, 99, 97, 110, 110, 111, 116, 32, 100, 114, 111, 112, 32, 116, 104, 97, 116, 46, 0
S145:
    .byte 89, 111, 117, 32, 100, 111, 32, 110, 111, 116, 32, 104, 111, 108, 100, 32, 37, 115, 46, 0
S146:
    .byte 80, 117, 116, 116, 105, 110, 103, 32, 37, 115, 32, 100, 111, 119, 110, 32, 104, 101, 114, 101, 32, 119, 111, 117, 108, 100, 32, 98, 101, 32, 97, 32, 119, 114, 105, 116, 101, 32, 116, 111, 32, 116, 104, 101, 32, 115, 116, 111, 114, 101, 46, 32, 84, 104, 101, 32, 115, 116, 111, 114, 101, 32, 105, 115, 32, 114, 101, 97, 100, 45, 111, 110, 108, 121, 44, 32, 115, 111, 32, 121, 111, 117, 32, 107, 101, 101, 112, 32, 105, 116, 46, 0
S147:
    .byte 89, 111, 117, 32, 99, 97, 110, 32, 112, 117, 116, 32, 97, 110, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 32, 100, 111, 119, 110, 32, 111, 110, 108, 121, 32, 105, 110, 32, 82, 65, 77, 46, 32, 89, 111, 117, 32, 107, 101, 101, 112, 32, 37, 115, 46, 0
S148:
    .byte 73, 102, 32, 121, 111, 117, 32, 112, 117, 115, 104, 101, 100, 32, 80, 79, 80, 44, 32, 121, 111, 117, 32, 119, 111, 117, 108, 100, 32, 104, 97, 118, 101, 32, 110, 111, 32, 80, 79, 80, 32, 116, 111, 32, 103, 101, 116, 32, 105, 116, 32, 98, 97, 99, 107, 46, 32, 89, 111, 117, 32, 107, 101, 101, 112, 32, 105, 116, 46, 0
S149:
    .byte 80, 85, 83, 72, 32, 108, 111, 119, 101, 114, 115, 32, 115, 112, 32, 98, 121, 32, 52, 32, 97, 110, 100, 32, 115, 116, 111, 114, 101, 115, 32, 116, 104, 101, 32, 119, 111, 114, 100, 46, 32, 37, 115, 32, 105, 115, 32, 110, 111, 119, 32, 116, 104, 101, 32, 116, 111, 112, 32, 119, 111, 114, 100, 32, 111, 102, 32, 116, 104, 101, 32, 115, 116, 97, 99, 107, 46, 0
S150:
    .byte 89, 111, 117, 32, 112, 117, 116, 32, 37, 115, 32, 100, 111, 119, 110, 46, 0
S151:
    .byte 69, 120, 97, 109, 105, 110, 101, 32, 119, 104, 97, 116, 63, 0
S152:
    .byte 73, 82, 69, 84, 44, 32, 111, 112, 99, 111, 100, 101, 32, 48, 120, 49, 65, 46, 32, 73, 116, 32, 112, 111, 112, 115, 32, 116, 104, 101, 32, 102, 108, 97, 103, 115, 44, 32, 116, 104, 101, 110, 32, 112, 111, 112, 115, 32, 112, 99, 46, 32, 73, 116, 32, 105, 115, 32, 116, 104, 101, 32, 108, 97, 115, 116, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 32, 111, 102, 32, 116, 104, 101, 32, 104, 97, 110, 100, 108, 101, 114, 46, 32, 84, 121, 112, 101, 32, 73, 82, 69, 84, 32, 116, 111, 32, 117, 115, 101, 32, 105, 116, 46, 0
S153:
    .byte 89, 111, 117, 32, 115, 101, 101, 32, 110, 111, 32, 73, 82, 69, 84, 32, 104, 101, 114, 101, 46, 0
S154:
    .byte 76, 79, 79, 75, 32, 115, 104, 111, 119, 115, 32, 116, 104, 101, 32, 114, 111, 111, 109, 46, 32, 69, 88, 65, 77, 73, 78, 69, 32, 100, 101, 115, 99, 114, 105, 98, 101, 115, 32, 97, 110, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 46, 0
S155:
    .byte 89, 111, 117, 32, 115, 101, 101, 32, 110, 111, 32, 37, 115, 32, 104, 101, 114, 101, 46, 0
S156:
    .byte 89, 111, 117, 32, 104, 111, 108, 100, 58, 0
S157:
    .byte 89, 111, 117, 32, 104, 111, 108, 100, 32, 110, 111, 116, 104, 105, 110, 103, 46, 0
S158:
    .byte 84, 104, 101, 32, 119, 111, 114, 100, 115, 32, 121, 111, 117, 32, 112, 117, 115, 104, 101, 100, 32, 97, 114, 101, 32, 97, 116, 32, 116, 104, 101, 32, 115, 116, 97, 99, 107, 44, 32, 106, 117, 115, 116, 32, 98, 101, 108, 111, 119, 32, 48, 120, 69, 48, 48, 48, 48, 46, 32, 80, 79, 80, 32, 105, 115, 32, 111, 102, 32, 117, 115, 101, 32, 116, 104, 101, 114, 101, 46, 0
S159:
    .byte 79, 110, 108, 121, 32, 116, 104, 101, 32, 114, 101, 116, 117, 114, 110, 32, 97, 100, 100, 114, 101, 115, 115, 32, 105, 115, 32, 108, 101, 102, 116, 46, 32, 73, 102, 32, 121, 111, 117, 32, 112, 111, 112, 112, 101, 100, 32, 105, 116, 44, 32, 109, 97, 105, 110, 32, 99, 111, 117, 108, 100, 32, 110, 111, 116, 32, 114, 101, 116, 117, 114, 110, 32, 116, 111, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 46, 32, 89, 111, 117, 32, 108, 101, 97, 118, 101, 32, 105, 116, 46, 0
S160:
    .byte 84, 104, 101, 32, 115, 116, 111, 114, 101, 32, 105, 115, 32, 114, 101, 97, 100, 45, 111, 110, 108, 121, 46, 32, 65, 32, 119, 114, 105, 116, 101, 32, 104, 101, 114, 101, 32, 105, 115, 32, 102, 97, 117, 108, 116, 32, 52, 44, 32, 97, 110, 100, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 119, 111, 117, 108, 100, 32, 101, 110, 100, 32, 121, 111, 117, 46, 32, 84, 121, 112, 101, 32, 105, 116, 32, 97, 103, 97, 105, 110, 32, 116, 111, 32, 119, 114, 105, 116, 101, 32, 97, 110, 121, 119, 97, 121, 46, 0
S161:
    .byte 78, 111, 116, 104, 105, 110, 103, 32, 112, 114, 111, 116, 101, 99, 116, 115, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 102, 114, 111, 109, 32, 97, 32, 119, 114, 105, 116, 101, 46, 32, 89, 111, 117, 32, 119, 111, 117, 108, 100, 32, 100, 97, 109, 97, 103, 101, 32, 116, 104, 101, 32, 99, 111, 100, 101, 32, 116, 104, 97, 116, 32, 104, 97, 115, 32, 116, 111, 32, 116, 97, 107, 101, 32, 121, 111, 117, 32, 98, 97, 99, 107, 44, 32, 115, 111, 32, 121, 111, 117, 32, 100, 111, 32, 110, 111, 116, 32, 119, 114, 105, 116, 101, 46, 0
S162:
    .byte 89, 111, 117, 32, 115, 116, 111, 114, 101, 32, 116, 104, 101, 32, 98, 121, 116, 101, 32, 57, 32, 105, 110, 32, 116, 104, 101, 32, 108, 97, 115, 116, 32, 54, 32, 98, 121, 116, 101, 115, 32, 111, 102, 32, 118, 105, 100, 101, 111, 32, 109, 101, 109, 111, 114, 121, 44, 32, 48, 120, 69, 57, 53, 70, 65, 32, 116, 111, 32, 48, 120, 69, 57, 53, 70, 70, 46, 32, 67, 111, 108, 111, 114, 32, 57, 32, 105, 115, 32, 121, 101, 108, 108, 111, 119, 46, 32, 76, 111, 111, 107, 32, 97, 116, 32, 116, 104, 101, 32, 98, 111, 116, 116, 111, 109, 32, 114, 105, 103, 104, 116, 32, 99, 111, 114, 110, 101, 114, 32, 111, 102, 32, 116, 104, 101, 32, 115, 99, 114, 101, 101, 110, 46, 0
S163:
    .byte 89, 111, 117, 32, 119, 114, 105, 116, 101, 32, 52, 52, 48, 32, 116, 111, 32, 83, 78, 68, 95, 70, 82, 69, 81, 32, 97, 110, 100, 32, 116, 104, 101, 110, 32, 50, 48, 48, 32, 116, 111, 32, 83, 78, 68, 95, 68, 85, 82, 46, 32, 84, 104, 101, 32, 115, 101, 99, 111, 110, 100, 32, 119, 114, 105, 116, 101, 32, 115, 116, 97, 114, 116, 115, 32, 116, 104, 101, 32, 116, 111, 110, 101, 46, 0
S164:
    .byte 89, 111, 117, 32, 119, 114, 105, 116, 101, 32, 116, 104, 101, 32, 98, 121, 116, 101, 32, 51, 51, 32, 116, 111, 32, 83, 69, 82, 73, 65, 76, 46, 32, 73, 116, 32, 103, 111, 101, 115, 32, 116, 111, 32, 116, 104, 101, 32, 104, 111, 115, 116, 32, 99, 111, 110, 115, 111, 108, 101, 32, 97, 115, 32, 97, 110, 32, 101, 120, 99, 108, 97, 109, 97, 116, 105, 111, 110, 32, 109, 97, 114, 107, 46, 0
S165:
    .byte 65, 32, 119, 114, 105, 116, 101, 32, 111, 102, 32, 48, 32, 116, 111, 32, 84, 73, 77, 69, 82, 95, 67, 84, 76, 32, 119, 111, 117, 108, 100, 32, 115, 116, 111, 112, 32, 116, 104, 101, 32, 116, 105, 109, 101, 114, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 46, 32, 84, 104, 101, 110, 32, 102, 114, 97, 109, 101, 40, 41, 32, 119, 111, 117, 108, 100, 32, 119, 97, 105, 116, 32, 102, 111, 114, 101, 118, 101, 114, 46, 32, 89, 111, 117, 32, 100, 111, 32, 110, 111, 116, 32, 119, 114, 105, 116, 101, 46, 0
S166:
    .byte 89, 111, 117, 32, 119, 114, 105, 116, 101, 32, 97, 32, 119, 111, 114, 100, 46, 32, 84, 104, 105, 115, 32, 114, 101, 103, 105, 115, 116, 101, 114, 32, 100, 111, 101, 115, 32, 110, 111, 116, 32, 116, 97, 107, 101, 32, 119, 114, 105, 116, 101, 115, 44, 32, 115, 111, 32, 110, 111, 116, 104, 105, 110, 103, 32, 99, 104, 97, 110, 103, 101, 115, 46, 0
S167:
    .byte 89, 111, 117, 32, 97, 100, 100, 32, 49, 32, 116, 111, 32, 116, 104, 101, 32, 98, 121, 116, 101, 32, 97, 116, 32, 48, 120, 56, 48, 48, 48, 48, 32, 97, 110, 100, 32, 115, 116, 111, 114, 101, 32, 105, 116, 46, 32, 73, 116, 32, 114, 101, 97, 100, 115, 32, 37, 100, 32, 110, 111, 119, 46, 0
S168:
    .byte 84, 104, 101, 32, 67, 80, 85, 32, 99, 108, 101, 97, 114, 101, 100, 32, 73, 69, 32, 119, 104, 101, 110, 32, 105, 116, 32, 116, 111, 111, 107, 32, 116, 104, 101, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 46, 32, 87, 105, 116, 104, 32, 73, 69, 32, 97, 116, 32, 48, 32, 110, 111, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 32, 105, 115, 32, 116, 97, 107, 101, 110, 44, 32, 115, 111, 32, 87, 65, 73, 84, 32, 119, 111, 117, 108, 100, 32, 110, 101, 118, 101, 114, 32, 101, 110, 100, 46, 32, 89, 111, 117, 32, 100, 111, 32, 110, 111, 116, 32, 119, 97, 105, 116, 46, 0
S169:
    .byte 89, 111, 117, 32, 115, 116, 111, 112, 32, 97, 110, 100, 32, 119, 97, 105, 116, 46, 32, 87, 105, 116, 104, 105, 110, 32, 49, 47, 54, 48, 32, 115, 101, 99, 111, 110, 100, 32, 116, 104, 101, 32, 116, 105, 109, 101, 114, 32, 116, 105, 99, 107, 115, 46, 32, 84, 104, 101, 32, 67, 80, 85, 32, 112, 117, 115, 104, 101, 115, 32, 121, 111, 117, 114, 32, 112, 99, 32, 97, 110, 100, 32, 116, 104, 101, 32, 102, 108, 97, 103, 115, 44, 32, 99, 108, 101, 97, 114, 115, 32, 73, 69, 32, 97, 110, 100, 32, 108, 111, 97, 100, 115, 32, 112, 99, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 48, 120, 48, 56, 46, 0
S170:
    .byte 73, 82, 69, 84, 32, 112, 111, 112, 115, 32, 116, 104, 101, 32, 102, 108, 97, 103, 115, 32, 97, 110, 100, 32, 112, 99, 46, 32, 89, 111, 117, 32, 97, 114, 101, 32, 98, 97, 99, 107, 32, 119, 104, 101, 114, 101, 32, 116, 104, 101, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 32, 102, 111, 117, 110, 100, 32, 121, 111, 117, 46, 0
S171:
    .byte 84, 104, 101, 32, 73, 82, 69, 84, 32, 105, 115, 32, 116, 104, 101, 32, 108, 97, 115, 116, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 32, 111, 102, 32, 116, 104, 101, 32, 116, 105, 109, 101, 114, 32, 104, 97, 110, 100, 108, 101, 114, 46, 0
S172:
    .byte 89, 111, 117, 32, 115, 101, 101, 32, 110, 111, 32, 73, 82, 69, 84, 32, 104, 101, 114, 101, 46, 0
S173:
    .byte 67, 79, 80, 89, 32, 114, 101, 97, 100, 115, 32, 116, 104, 101, 32, 98, 121, 116, 101, 115, 32, 111, 102, 32, 111, 110, 101, 32, 83, 89, 83, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 115, 116, 111, 114, 101, 32, 97, 110, 100, 32, 119, 114, 105, 116, 101, 115, 32, 116, 104, 101, 109, 32, 116, 111, 32, 121, 111, 117, 114, 32, 111, 119, 110, 32, 82, 65, 77, 46, 32, 84, 104, 101, 32, 115, 116, 111, 114, 101, 32, 104, 97, 115, 32, 110, 111, 116, 32, 99, 104, 97, 110, 103, 101, 100, 46, 32, 89, 111, 117, 32, 104, 111, 108, 100, 32, 83, 89, 83, 32, 110, 111, 119, 46, 0
S174:
    .byte 67, 79, 80, 89, 32, 119, 111, 114, 107, 115, 44, 32, 98, 117, 116, 32, 110, 111, 116, 104, 105, 110, 103, 32, 104, 101, 114, 101, 32, 105, 115, 32, 119, 111, 114, 116, 104, 32, 99, 111, 112, 121, 105, 110, 103, 46, 0
S175:
    .byte 83, 89, 83, 32, 110, 101, 101, 100, 115, 32, 97, 32, 99, 97, 108, 108, 32, 110, 117, 109, 98, 101, 114, 44, 32, 97, 115, 32, 105, 110, 32, 83, 89, 83, 32, 55, 46, 0
S176:
    .byte 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 99, 111, 109, 112, 97, 114, 101, 115, 32, 37, 100, 32, 119, 105, 116, 104, 32, 50, 48, 32, 97, 115, 32, 117, 110, 115, 105, 103, 110, 101, 100, 32, 110, 117, 109, 98, 101, 114, 115, 46, 32, 73, 116, 32, 105, 115, 32, 110, 111, 116, 32, 108, 111, 119, 101, 114, 44, 32, 115, 111, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 114, 101, 116, 117, 114, 110, 115, 32, 37, 100, 32, 97, 110, 100, 32, 100, 111, 101, 115, 32, 110, 111, 116, 104, 105, 110, 103, 32, 101, 108, 115, 101, 46, 0
S177:
    .byte 67, 97, 108, 108, 32, 49, 51, 32, 105, 115, 32, 116, 111, 110, 101, 46, 32, 73, 116, 32, 112, 108, 97, 121, 115, 32, 54, 54, 48, 32, 104, 101, 114, 116, 122, 32, 102, 111, 114, 32, 49, 53, 48, 32, 109, 105, 108, 108, 105, 115, 101, 99, 111, 110, 100, 115, 32, 97, 110, 100, 32, 114, 101, 116, 117, 114, 110, 115, 46, 32, 89, 111, 117, 32, 97, 114, 101, 32, 115, 116, 105, 108, 108, 32, 108, 111, 115, 116, 46, 0
S178:
    .byte 67, 97, 108, 108, 32, 37, 100, 32, 105, 115, 32, 37, 115, 46, 32, 73, 116, 32, 119, 111, 117, 108, 100, 32, 100, 111, 32, 105, 116, 115, 32, 119, 111, 114, 107, 32, 97, 110, 100, 32, 114, 101, 116, 117, 114, 110, 32, 116, 111, 32, 121, 111, 117, 46, 32, 89, 111, 117, 32, 119, 111, 117, 108, 100, 32, 115, 116, 105, 108, 108, 32, 98, 101, 32, 108, 111, 115, 116, 44, 32, 115, 111, 32, 121, 111, 117, 32, 100, 111, 32, 110, 111, 116, 32, 109, 97, 107, 101, 32, 105, 116, 46, 0
S179:
    .byte 67, 97, 108, 108, 32, 37, 100, 32, 105, 115, 32, 37, 115, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 114, 117, 110, 115, 32, 105, 116, 32, 97, 110, 100, 32, 114, 101, 116, 117, 114, 110, 115, 32, 37, 100, 32, 105, 110, 32, 114, 48, 46, 32, 89, 111, 117, 32, 97, 114, 101, 32, 115, 116, 105, 108, 108, 32, 108, 111, 115, 116, 46, 0
S180:
    .byte 85, 115, 101, 32, 119, 104, 97, 116, 63, 0
S181:
    .byte 89, 111, 117, 32, 99, 97, 110, 110, 111, 116, 32, 117, 115, 101, 32, 116, 104, 97, 116, 46, 0
S182:
    .byte 89, 111, 117, 32, 104, 111, 108, 100, 32, 110, 111, 32, 37, 115, 46, 0
S183:
    .byte 87, 97, 108, 107, 32, 119, 105, 116, 104, 32, 78, 44, 32, 83, 44, 32, 69, 44, 32, 87, 44, 32, 85, 32, 97, 110, 100, 32, 68, 46, 32, 76, 79, 79, 75, 32, 111, 114, 32, 76, 32, 115, 104, 111, 119, 115, 32, 116, 104, 101, 32, 114, 111, 111, 109, 32, 97, 103, 97, 105, 110, 46, 32, 69, 88, 65, 77, 73, 78, 69, 32, 111, 114, 32, 88, 32, 100, 101, 115, 99, 114, 105, 98, 101, 115, 32, 97, 110, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 46, 32, 84, 65, 75, 69, 44, 32, 68, 82, 79, 80, 32, 97, 110, 100, 32, 73, 78, 86, 69, 78, 84, 79, 82, 89, 32, 111, 114, 32, 73, 32, 119, 111, 114, 107, 32, 111, 110, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 115, 46, 32, 85, 83, 69, 32, 114, 117, 110, 115, 32, 97, 110, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 32, 121, 111, 117, 32, 104, 111, 108, 100, 46, 32, 84, 104, 101, 32, 110, 97, 109, 101, 115, 32, 80, 79, 80, 44, 32, 87, 82, 73, 84, 69, 44, 32, 87, 65, 73, 84, 44, 32, 67, 79, 80, 89, 32, 97, 110, 100, 32, 73, 82, 69, 84, 32, 119, 111, 114, 107, 32, 97, 115, 32, 99, 111, 109, 109, 97, 110, 100, 115, 32, 116, 111, 111, 44, 32, 97, 110, 100, 32, 115, 111, 32, 100, 111, 101, 115, 32, 83, 89, 83, 32, 119, 105, 116, 104, 32, 97, 32, 110, 117, 109, 98, 101, 114, 46, 32, 72, 73, 78, 84, 32, 103, 105, 118, 101, 115, 32, 97, 32, 104, 105, 110, 116, 46, 32, 81, 85, 73, 84, 32, 103, 111, 101, 115, 32, 98, 97, 99, 107, 32, 116, 111, 32, 116, 104, 101, 32, 116, 105, 116, 108, 101, 46, 32, 69, 115, 99, 32, 114, 101, 116, 117, 114, 110, 115, 32, 116, 111, 32, 116, 104, 101, 32, 114, 101, 97, 108, 32, 115, 104, 101, 108, 108, 46, 0
S184:
    .byte 83, 89, 83, 32, 110, 32, 109, 97, 107, 101, 115, 32, 115, 121, 115, 116, 101, 109, 32, 99, 97, 108, 108, 32, 110, 46, 32, 84, 104, 101, 32, 115, 121, 115, 116, 101, 109, 32, 99, 97, 108, 108, 32, 116, 97, 98, 108, 101, 32, 105, 110, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 108, 105, 115, 116, 115, 32, 116, 104, 101, 32, 110, 117, 109, 98, 101, 114, 115, 46, 32, 67, 97, 108, 108, 32, 48, 32, 105, 115, 32, 101, 120, 105, 116, 46, 32, 84, 121, 112, 101, 32, 83, 89, 83, 32, 48, 46, 0
S185:
    .byte 73, 82, 69, 84, 32, 97, 116, 32, 116, 104, 101, 32, 101, 110, 100, 32, 111, 102, 32, 116, 104, 101, 32, 116, 105, 109, 101, 114, 32, 104, 97, 110, 100, 108, 101, 114, 32, 116, 97, 107, 101, 115, 32, 121, 111, 117, 32, 98, 97, 99, 107, 32, 111, 117, 116, 32, 111, 102, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 46, 0
S186:
    .byte 80, 114, 111, 103, 114, 97, 109, 115, 32, 99, 97, 108, 108, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 119, 105, 116, 104, 32, 83, 89, 83, 46, 32, 84, 104, 101, 32, 115, 116, 111, 114, 101, 100, 32, 112, 114, 111, 103, 114, 97, 109, 115, 32, 97, 114, 101, 32, 119, 101, 115, 116, 32, 111, 102, 32, 116, 104, 101, 32, 108, 111, 97, 100, 32, 97, 100, 100, 114, 101, 115, 115, 46, 32, 84, 104, 101, 32, 115, 116, 111, 114, 101, 32, 105, 115, 32, 114, 101, 97, 100, 45, 111, 110, 108, 121, 44, 32, 98, 117, 116, 32, 67, 79, 80, 89, 32, 111, 110, 108, 121, 32, 114, 101, 97, 100, 115, 32, 105, 116, 46, 0
S187:
    .byte 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 117, 115, 101, 115, 32, 67, 79, 80, 89, 32, 116, 111, 32, 115, 99, 114, 111, 108, 108, 32, 116, 104, 101, 32, 115, 99, 114, 101, 101, 110, 32, 97, 110, 100, 32, 116, 111, 32, 108, 111, 97, 100, 32, 112, 114, 111, 103, 114, 97, 109, 115, 46, 32, 73, 116, 32, 108, 105, 101, 115, 32, 105, 110, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 99, 111, 100, 101, 44, 32, 117, 112, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 116, 105, 109, 101, 114, 32, 104, 97, 110, 100, 108, 101, 114, 46, 0
S188:
    .byte 87, 65, 73, 84, 32, 115, 116, 111, 112, 115, 32, 97, 32, 112, 114, 111, 103, 114, 97, 109, 32, 117, 110, 116, 105, 108, 32, 97, 110, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 32, 105, 115, 32, 116, 97, 107, 101, 110, 46, 32, 84, 104, 101, 32, 116, 105, 109, 101, 114, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 32, 109, 97, 107, 101, 115, 32, 116, 104, 101, 32, 67, 80, 85, 32, 106, 117, 109, 112, 32, 105, 110, 116, 111, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 46, 32, 84, 121, 112, 101, 32, 87, 65, 73, 84, 46, 0
S189:
    .byte 84, 104, 101, 32, 119, 111, 114, 100, 115, 32, 121, 111, 117, 32, 111, 110, 99, 101, 32, 112, 117, 115, 104, 101, 100, 32, 97, 114, 101, 32, 111, 110, 32, 116, 104, 101, 32, 115, 116, 97, 99, 107, 44, 32, 119, 101, 115, 116, 32, 111, 102, 32, 118, 105, 100, 101, 111, 32, 109, 101, 109, 111, 114, 121, 46, 32, 80, 79, 80, 32, 116, 97, 107, 101, 115, 32, 116, 104, 101, 32, 116, 111, 112, 32, 119, 111, 114, 100, 32, 102, 105, 114, 115, 116, 46, 0
S190:
    .byte 80, 79, 80, 32, 105, 115, 32, 97, 116, 32, 116, 104, 101, 32, 107, 101, 121, 98, 111, 97, 114, 100, 32, 100, 101, 118, 105, 99, 101, 44, 32, 110, 111, 114, 116, 104, 32, 111, 102, 32, 116, 104, 101, 32, 100, 101, 118, 105, 99, 101, 32, 114, 101, 103, 105, 115, 116, 101, 114, 115, 32, 97, 116, 32, 48, 120, 70, 48, 48, 48, 48, 46, 32, 66, 105, 116, 32, 48, 32, 111, 102, 32, 75, 69, 89, 83, 32, 104, 97, 115, 32, 116, 111, 32, 98, 101, 32, 49, 44, 32, 115, 111, 32, 104, 111, 108, 100, 32, 116, 104, 101, 32, 85, 112, 32, 97, 114, 114, 111, 119, 32, 100, 111, 119, 110, 32, 119, 104, 105, 108, 101, 32, 121, 111, 117, 32, 112, 114, 101, 115, 115, 32, 69, 110, 116, 101, 114, 32, 111, 110, 32, 84, 65, 75, 69, 32, 80, 79, 80, 46, 0
S191:
    .byte 73, 32, 100, 111, 32, 110, 111, 116, 32, 107, 110, 111, 119, 32, 116, 104, 101, 32, 119, 111, 114, 100, 32, 34, 37, 115, 34, 46, 32, 84, 121, 112, 101, 32, 72, 69, 76, 80, 32, 102, 111, 114, 32, 116, 104, 101, 32, 119, 111, 114, 100, 115, 32, 73, 32, 107, 110, 111, 119, 46, 0
S192:
    .byte 84, 121, 112, 101, 32, 97, 32, 99, 111, 109, 109, 97, 110, 100, 32, 97, 110, 100, 32, 112, 114, 101, 115, 115, 32, 69, 110, 116, 101, 114, 46, 32, 72, 69, 76, 80, 32, 108, 105, 115, 116, 115, 32, 116, 104, 101, 32, 119, 111, 114, 100, 115, 46, 0
S193:
    .byte 65, 32, 110, 117, 109, 98, 101, 114, 32, 97, 108, 111, 110, 101, 32, 100, 111, 101, 115, 32, 110, 111, 116, 104, 105, 110, 103, 46, 32, 83, 89, 83, 32, 116, 97, 107, 101, 115, 32, 97, 32, 110, 117, 109, 98, 101, 114, 44, 32, 97, 115, 32, 105, 110, 32, 83, 89, 83, 32, 55, 46, 0
S194:
    .byte 71, 111, 32, 119, 104, 101, 114, 101, 63, 32, 84, 121, 112, 101, 32, 78, 44, 32, 83, 44, 32, 69, 44, 32, 87, 44, 32, 85, 32, 111, 114, 32, 68, 46, 0
S195:
    .byte 84, 104, 105, 115, 32, 101, 110, 100, 115, 32, 116, 104, 101, 32, 103, 97, 109, 101, 46, 32, 84, 121, 112, 101, 32, 81, 85, 73, 84, 32, 97, 103, 97, 105, 110, 32, 116, 111, 32, 103, 111, 32, 98, 97, 99, 107, 32, 116, 111, 32, 116, 104, 101, 32, 116, 105, 116, 108, 101, 46, 0
S196:
    .byte 76, 79, 83, 84, 32, 73, 78, 32, 77, 69, 77, 79, 82, 89, 0
S197:
    .byte 89, 111, 117, 32, 97, 114, 101, 32, 97, 32, 115, 109, 97, 108, 108, 32, 112, 114, 111, 103, 114, 97, 109, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 108, 111, 97, 100, 101, 100, 32, 121, 111, 117, 32, 97, 116, 32, 48, 120, 52, 48, 48, 48, 48, 32, 97, 110, 100, 32, 99, 97, 108, 108, 101, 100, 32, 121, 111, 117, 46, 32, 78, 111, 119, 32, 121, 111, 117, 32, 97, 114, 101, 32, 108, 111, 115, 116, 32, 105, 110, 32, 116, 104, 101, 32, 109, 101, 109, 111, 114, 121, 32, 111, 102, 32, 116, 104, 105, 115, 32, 109, 97, 99, 104, 105, 110, 101, 46, 0
S198:
    .byte 70, 105, 110, 100, 32, 97, 32, 119, 97, 121, 32, 116, 111, 32, 101, 110, 100, 32, 119, 105, 116, 104, 32, 101, 120, 105, 116, 32, 99, 111, 100, 101, 32, 48, 44, 32, 115, 111, 32, 116, 104, 97, 116, 32, 116, 104, 101, 32, 115, 104, 101, 108, 108, 32, 99, 111, 109, 101, 115, 32, 98, 97, 99, 107, 46, 32, 84, 104, 101, 32, 114, 111, 111, 109, 115, 32, 97, 114, 101, 32, 114, 101, 97, 108, 32, 112, 97, 114, 116, 115, 32, 111, 102, 32, 116, 104, 101, 32, 109, 97, 99, 104, 105, 110, 101, 44, 32, 97, 110, 100, 32, 116, 104, 101, 32, 110, 117, 109, 98, 101, 114, 115, 32, 97, 114, 101, 32, 114, 101, 97, 100, 32, 102, 114, 111, 109, 32, 105, 116, 32, 97, 115, 32, 121, 111, 117, 32, 108, 111, 111, 107, 46, 0
S199:
    .byte 89, 111, 117, 32, 104, 97, 118, 101, 32, 37, 100, 32, 109, 111, 118, 101, 115, 46, 32, 65, 32, 119, 97, 108, 107, 32, 105, 110, 116, 111, 32, 97, 110, 111, 116, 104, 101, 114, 32, 114, 111, 111, 109, 32, 99, 111, 115, 116, 115, 32, 49, 46, 32, 65, 116, 32, 48, 32, 109, 111, 118, 101, 115, 32, 116, 104, 101, 32, 117, 115, 101, 114, 32, 112, 114, 101, 115, 115, 101, 115, 32, 69, 115, 99, 32, 97, 110, 100, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 115, 116, 111, 112, 115, 32, 121, 111, 117, 46, 32, 65, 32, 67, 80, 85, 32, 102, 97, 117, 108, 116, 32, 111, 114, 32, 97, 32, 72, 65, 76, 84, 32, 97, 108, 115, 111, 32, 108, 111, 115, 101, 115, 32, 116, 104, 101, 32, 103, 97, 109, 101, 46, 0
S200:
    .byte 84, 121, 112, 101, 32, 97, 32, 99, 111, 109, 109, 97, 110, 100, 32, 97, 110, 100, 32, 112, 114, 101, 115, 115, 32, 69, 110, 116, 101, 114, 46, 32, 72, 69, 76, 80, 32, 108, 105, 115, 116, 115, 32, 116, 104, 101, 32, 119, 111, 114, 100, 115, 46, 0
S201:
    .byte 69, 110, 116, 101, 114, 32, 115, 116, 97, 114, 116, 115, 46, 32, 69, 115, 99, 32, 114, 101, 116, 117, 114, 110, 115, 32, 116, 111, 32, 116, 104, 101, 32, 115, 104, 101, 108, 108, 46, 0
S202:
    .byte 89, 111, 117, 32, 114, 117, 110, 32, 83, 89, 83, 32, 48, 46, 32, 84, 104, 101, 32, 67, 80, 85, 32, 112, 117, 115, 104, 101, 115, 32, 116, 104, 101, 32, 97, 100, 100, 114, 101, 115, 115, 32, 111, 102, 32, 121, 111, 117, 114, 32, 110, 101, 120, 116, 32, 105, 110, 115, 116, 114, 117, 99, 116, 105, 111, 110, 32, 97, 110, 100, 32, 116, 104, 101, 32, 102, 108, 97, 103, 115, 44, 32, 115, 101, 116, 115, 32, 114, 48, 32, 116, 111, 32, 48, 32, 97, 110, 100, 32, 108, 111, 97, 100, 115, 32, 112, 99, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 119, 111, 114, 100, 32, 97, 116, 32, 48, 120, 48, 67, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 102, 105, 110, 100, 115, 32, 101, 110, 116, 114, 121, 32, 48, 44, 32, 101, 120, 105, 116, 46, 32, 73, 116, 32, 114, 101, 115, 116, 111, 114, 101, 115, 32, 105, 116, 115, 32, 111, 119, 110, 32, 115, 116, 97, 99, 107, 32, 112, 111, 105, 110, 116, 101, 114, 46, 32, 84, 104, 97, 116, 32, 101, 110, 100, 115, 32, 116, 104, 101, 32, 112, 114, 111, 103, 114, 97, 109, 46, 0
S203:
    .byte 62, 32, 95, 0
S204:
    .byte 89, 79, 85, 32, 87, 73, 78, 46, 32, 89, 111, 117, 32, 101, 110, 100, 101, 100, 32, 119, 105, 116, 104, 32, 101, 120, 105, 116, 32, 99, 111, 100, 101, 32, 48, 32, 97, 110, 100, 32, 116, 104, 101, 32, 115, 104, 101, 108, 108, 32, 105, 115, 32, 98, 97, 99, 107, 46, 32, 89, 111, 117, 32, 117, 115, 101, 100, 32, 37, 100, 32, 111, 102, 32, 37, 100, 32, 109, 111, 118, 101, 115, 46, 0
S205:
    .byte 89, 111, 117, 114, 32, 109, 111, 118, 101, 115, 32, 97, 114, 101, 32, 117, 115, 101, 100, 32, 117, 112, 46, 32, 84, 104, 101, 32, 117, 115, 101, 114, 32, 104, 111, 108, 100, 115, 32, 69, 115, 99, 46, 32, 84, 104, 101, 32, 116, 105, 109, 101, 114, 32, 104, 97, 110, 100, 108, 101, 114, 32, 114, 101, 97, 100, 115, 32, 98, 105, 116, 32, 55, 32, 111, 102, 32, 75, 69, 89, 83, 32, 97, 110, 100, 32, 101, 110, 100, 115, 32, 121, 111, 117, 32, 119, 105, 116, 104, 32, 101, 120, 105, 116, 32, 99, 111, 100, 101, 32, 45, 49, 46, 32, 84, 104, 101, 32, 115, 104, 101, 108, 108, 32, 112, 114, 105, 110, 116, 115, 32, 34, 83, 116, 111, 112, 112, 101, 100, 32, 119, 105, 116, 104, 32, 69, 115, 99, 46, 34, 0
S206:
    .byte 89, 111, 117, 32, 119, 114, 105, 116, 101, 32, 97, 32, 119, 111, 114, 100, 32, 116, 111, 32, 116, 104, 101, 32, 115, 116, 111, 114, 101, 46, 32, 84, 104, 101, 32, 115, 116, 111, 114, 101, 32, 105, 115, 32, 114, 101, 97, 100, 45, 111, 110, 108, 121, 46, 32, 84, 104, 101, 32, 67, 80, 85, 32, 112, 117, 116, 115, 32, 52, 32, 105, 110, 32, 116, 104, 101, 32, 70, 65, 85, 76, 84, 32, 114, 101, 103, 105, 115, 116, 101, 114, 32, 97, 110, 100, 32, 106, 117, 109, 112, 115, 32, 116, 104, 114, 111, 117, 103, 104, 32, 116, 104, 101, 32, 102, 97, 117, 108, 116, 32, 118, 101, 99, 116, 111, 114, 32, 97, 116, 32, 48, 120, 48, 52, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 101, 110, 100, 115, 32, 121, 111, 117, 32, 119, 105, 116, 104, 32, 101, 120, 105, 116, 32, 99, 111, 100, 101, 32, 45, 50, 46, 32, 84, 104, 101, 32, 115, 104, 101, 108, 108, 32, 112, 114, 105, 110, 116, 115, 32, 34, 83, 116, 111, 112, 112, 101, 100, 32, 98, 121, 32, 67, 80, 85, 32, 102, 97, 117, 108, 116, 32, 52, 46, 34, 0
S207:
    .byte 89, 111, 117, 32, 114, 101, 97, 100, 32, 116, 104, 101, 32, 98, 121, 116, 101, 32, 97, 116, 32, 48, 120, 49, 48, 48, 48, 48, 48, 46, 32, 78, 111, 32, 109, 101, 109, 111, 114, 121, 32, 105, 115, 32, 116, 104, 101, 114, 101, 46, 32, 84, 104, 101, 32, 67, 80, 85, 32, 112, 117, 116, 115, 32, 51, 32, 105, 110, 32, 116, 104, 101, 32, 70, 65, 85, 76, 84, 32, 114, 101, 103, 105, 115, 116, 101, 114, 32, 97, 110, 100, 32, 106, 117, 109, 112, 115, 32, 116, 104, 114, 111, 117, 103, 104, 32, 116, 104, 101, 32, 102, 97, 117, 108, 116, 32, 118, 101, 99, 116, 111, 114, 32, 97, 116, 32, 48, 120, 48, 52, 46, 32, 84, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 101, 110, 100, 115, 32, 121, 111, 117, 32, 119, 105, 116, 104, 32, 101, 120, 105, 116, 32, 99, 111, 100, 101, 32, 45, 50, 46, 32, 84, 104, 101, 32, 115, 104, 101, 108, 108, 32, 112, 114, 105, 110, 116, 115, 32, 34, 83, 116, 111, 112, 112, 101, 100, 32, 98, 121, 32, 67, 80, 85, 32, 102, 97, 117, 108, 116, 32, 51, 46, 34, 0
S208:
    .byte 89, 111, 117, 32, 101, 110, 116, 101, 114, 32, 116, 104, 101, 32, 117, 110, 117, 115, 101, 100, 32, 101, 110, 100, 32, 111, 102, 32, 116, 104, 101, 32, 107, 101, 114, 110, 101, 108, 32, 97, 114, 101, 97, 44, 32, 97, 110, 100, 32, 116, 104, 101, 32, 67, 80, 85, 32, 114, 117, 110, 115, 32, 116, 104, 101, 32, 98, 121, 116, 101, 115, 32, 116, 104, 101, 114, 101, 46, 32, 84, 104, 101, 121, 32, 97, 114, 101, 32, 48, 46, 32, 79, 112, 99, 111, 100, 101, 32, 48, 120, 48, 48, 32, 105, 115, 32, 72, 65, 76, 84, 46, 32, 84, 104, 101, 32, 67, 80, 85, 32, 115, 116, 111, 112, 115, 44, 32, 97, 110, 100, 32, 110, 111, 32, 105, 110, 116, 101, 114, 114, 117, 112, 116, 32, 115, 116, 97, 114, 116, 115, 32, 105, 116, 32, 97, 103, 97, 105, 110, 46, 32, 84, 104, 101, 32, 115, 104, 101, 108, 108, 32, 110, 101, 118, 101, 114, 32, 99, 111, 109, 101, 115, 32, 98, 97, 99, 107, 46, 0
S209:
    .byte 89, 79, 85, 32, 76, 79, 83, 69, 46, 32, 89, 111, 117, 32, 100, 105, 100, 32, 110, 111, 116, 32, 101, 110, 100, 32, 119, 105, 116, 104, 32, 101, 120, 105, 116, 32, 99, 111, 100, 101, 32, 48, 46, 0
S210:
    .byte 80, 114, 101, 115, 115, 32, 69, 110, 116, 101, 114, 32, 102, 111, 114, 32, 116, 104, 101, 32, 116, 105, 116, 108, 101, 46, 32, 80, 114, 101, 115, 115, 32, 81, 32, 116, 111, 32, 108, 101, 97, 118, 101, 32, 116, 111, 32, 116, 104, 101, 32, 114, 101, 97, 108, 32, 115, 104, 101, 108, 108, 46, 0
