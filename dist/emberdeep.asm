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
f_rnd:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_rng]
    MUL r0, 1103515245
    ADD r0, 12345
    STW r0, [g_rng]
    LDW r0, [g_rng]
    SAR r0, 16
    AND r0, 32767
    LDW r1, [fp+8]
    MOD r0, r1
    JMP L35
    MOV r0, z
L35:
    MOV sp, fp
    POP fp
    RET
f_tunnel:
    PUSH fp
    MOV fp, sp
    SUB sp, 24
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_room_x]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_room_w]
    DIV r0, 2
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_room_y]
    PUSH r0
    LDW r0, [fp+12]
    SHL r0, 2
    LDW r0, [r0+g_room_h]
    DIV r0, 2
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-8]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_room_x]
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_room_w]
    DIV r0, 2
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-12]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_room_y]
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_room_h]
    DIV r0, 2
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-16]
    PUSH 2
    CALL f_rnd
    ADD sp, 4
    STW r0, [fp-20]
    STW z, [fp-24]
    MOV r0, z
    STW r0, [fp-24]
L37:
    LDW r0, [fp-24]
    CMP r0, 2
    JGE L39
    LDW r0, [fp-24]
    LDW r1, [fp-20]
    CMP r0, r1
    JNE L40
L41:
    LDW r0, [fp-4]
    LDW r1, [fp-12]
    CMP r0, r1
    JEQ L42
    LDW r0, [fp-4]
    LDW r1, [fp-12]
    CMP r0, r1
    JGE L43
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L44
L43:
    LDW r0, [fp-4]
    SUB r0, 1
    STW r0, [fp-4]
L44:
    MOV r0, g_map
    PUSH r0
    LDW r0, [fp-8]
    MUL r0, 30
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp-4]
    ADD r0, r1
    MOV r1, 1
    STB r1, [r0]
    JMP L41
L42:
    JMP L45
L40:
L46:
    LDW r0, [fp-8]
    LDW r1, [fp-16]
    CMP r0, r1
    JEQ L47
    LDW r0, [fp-8]
    LDW r1, [fp-16]
    CMP r0, r1
    JGE L48
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L49
L48:
    LDW r0, [fp-8]
    SUB r0, 1
    STW r0, [fp-8]
L49:
    MOV r0, g_map
    PUSH r0
    LDW r0, [fp-8]
    MUL r0, 30
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp-4]
    ADD r0, r1
    MOV r1, 1
    STB r1, [r0]
    JMP L46
L47:
L45:
L38:
    LDW r0, [fp-24]
    ADD r0, 1
    STW r0, [fp-24]
    JMP L37
L39:
    MOV r0, z
L36:
    MOV sp, fp
    POP fp
    RET
f_free_cell:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, z
    STW r0, [fp-4]
L51:
    LDW r0, [fp-4]
    CMP r0, 300
    JGE L53
    PUSH 510
    CALL f_rnd
    ADD sp, 4
    STW r0, [fp-8]
    MOV r0, g_map
    LDW r1, [fp-8]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 1
    JEQ L54
    JMP L52
L54:
    MOV r0, g_item
    LDW r1, [fp-8]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JNE L56
    MOV r0, g_occ
    LDW r1, [fp-8]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JEQ L55
L56:
    JMP L52
L55:
    LDW r0, [fp-8]
    MOD r0, 30
    LDW r1, [g_px]
    SUB r0, r1
    PUSH r0
    CALL f_abs
    ADD sp, 4
    PUSH r0
    LDW r0, [fp-8]
    DIV r0, 30
    LDW r1, [g_py]
    SUB r0, r1
    PUSH r0
    CALL f_abs
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp+8]
    CMP r0, r1
    JGE L57
    JMP L52
L57:
    LDW r0, [fp-8]
    JMP L50
L52:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L51
L53:
    MOV r0, -1
    JMP L50
    MOV r0, z
L50:
    MOV sp, fp
    POP fp
    RET
f_put_item:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    PUSH 1
    CALL f_free_cell
    ADD sp, 4
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, 0
    JLT L59
    MOV r0, g_item
    LDW r1, [fp-4]
    ADD r0, r1
    LDW r1, [fp+8]
    STB r1, [r0]
L59:
    MOV r0, z
L58:
    MOV sp, fp
    POP fp
    RET
f_gen_floor:
    PUSH fp
    MOV fp, sp
    SUB sp, 36
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    STW z, [fp-16]
    STW z, [fp-20]
    STW z, [fp-24]
    STW z, [fp-28]
    STW z, [fp-32]
    STW z, [fp-36]
    LDW r0, [fp+12]
    ADD r0, 1
    MUL r0, -1640531535
    PUSH r0
    LDW r0, [fp+8]
    MUL r0, -2048144789
    MOV r1, r0
    POP r0
    XOR r0, r1
    STW r0, [g_rng]
    PUSH 2
    CALL f_rnd
    ADD sp, 4
    PUSH 2
    CALL f_rnd
    ADD sp, 4
    PUSH 2
    CALL f_rnd
    ADD sp, 4
    MOV r0, g_map
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 510
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, g_item
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 510
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, g_occ
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 510
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, z
    STW r0, [g_ncr]
    PUSH 6
    CALL f_rnd
    ADD sp, 4
    STW r0, [fp-28]
    LDW r0, [fp-28]
    ADD r0, 2
    PUSH r0
    PUSH 3
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    MOD r0, 6
    STW r0, [fp-32]
    MOV r0, z
    STW r0, [fp-4]
L61:
    LDW r0, [fp-4]
    CMP r0, 6
    JGE L63
    LDW r0, [fp-4]
    LDW r1, [fp-28]
    CMP r0, r1
    JEQ L64
    LDW r0, [fp-4]
    LDW r1, [fp-32]
    CMP r0, r1
    JEQ L64
    PUSH 5
    CALL f_rnd
    ADD sp, 4
    CMP r0, 0
    JNE L64
    MOV r0, 1
    STW r0, [fp-20]
    MOV r0, 1
    STW r0, [fp-24]
    JMP L65
L64:
    MOV r0, 3
    PUSH r0
    PUSH 5
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-20]
    MOV r0, 3
    PUSH r0
    PUSH 3
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-24]
L65:
    LDW r0, [fp-4]
    MOD r0, 3
    MUL r0, 10
    ADD r0, 1
    PUSH r0
    MOV r0, 9
    LDW r1, [fp-20]
    SUB r0, r1
    PUSH r0
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-12]
    LDW r0, [fp-4]
    DIV r0, 3
    MUL r0, 8
    ADD r0, 1
    PUSH r0
    MOV r0, 7
    LDW r1, [fp-24]
    SUB r0, r1
    PUSH r0
    LDW r0, [fp-4]
    DIV r0, 3
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-16]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r2, [fp-12]
    STW r2, [r0+g_room_x]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r2, [fp-16]
    STW r2, [r0+g_room_y]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r2, [fp-20]
    STW r2, [r0+g_room_w]
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r2, [fp-24]
    STW r2, [r0+g_room_h]
    MOV r0, z
    STW r0, [fp-8]
L66:
    LDW r0, [fp-8]
    LDW r1, [fp-24]
    CMP r0, r1
    JGE L68
    MOV r0, g_map
    PUSH r0
    LDW r0, [fp-16]
    LDW r1, [fp-8]
    ADD r0, r1
    MUL r0, 30
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp-12]
    ADD r0, r1
    PUSH r0
    MOV r0, 1
    PUSH r0
    LDW r0, [fp-20]
    POP r2
    POP r1
    FILL r1, r2
L67:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L66
L68:
L62:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L61
L63:
    MOV r0, z
    STW r0, [fp-4]
L69:
    LDW r0, [fp-4]
    CMP r0, 5
    JGE L71
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_chain]
    PUSH r0
    LDW r0, [fp-4]
    ADD r0, 1
    SHL r0, 2
    LDW r0, [r0+g_chain]
    PUSH r0
    CALL f_tunnel
    ADD sp, 8
L70:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L69
L71:
    PUSH 2
    CALL f_rnd
    ADD sp, 4
    CMP r0, 0
    JEQ L72
    PUSH 0
    PUSH 3
    CALL f_tunnel
    ADD sp, 8
L72:
    PUSH 2
    CALL f_rnd
    ADD sp, 4
    CMP r0, 0
    JEQ L73
    PUSH 1
    PUSH 4
    CALL f_tunnel
    ADD sp, 8
L73:
    LDW r0, [fp-28]
    SHL r0, 2
    LDW r0, [r0+g_room_x]
    PUSH r0
    LDW r0, [fp-28]
    SHL r0, 2
    LDW r0, [r0+g_room_w]
    PUSH r0
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_px]
    LDW r0, [fp-28]
    SHL r0, 2
    LDW r0, [r0+g_room_y]
    PUSH r0
    LDW r0, [fp-28]
    SHL r0, 2
    LDW r0, [r0+g_room_h]
    PUSH r0
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_py]
    LDW r0, [fp-32]
    SHL r0, 2
    LDW r0, [r0+g_room_x]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-32]
    SHL r0, 2
    LDW r0, [r0+g_room_w]
    SUB r0, 2
    PUSH r0
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_stx]
    LDW r0, [fp-32]
    SHL r0, 2
    LDW r0, [r0+g_room_y]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-32]
    SHL r0, 2
    LDW r0, [r0+g_room_h]
    SUB r0, 2
    PUSH r0
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_sty]
    MOV r0, g_map
    PUSH r0
    LDW r0, [g_sty]
    MUL r0, 30
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [g_stx]
    ADD r0, r1
    MOV r1, 2
    STB r1, [r0]
    MOV r0, 3
    PUSH r0
    PUSH 3
    CALL f_rnd
    ADD sp, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-36]
    MOV r0, z
    STW r0, [fp-4]
L74:
    LDW r0, [fp-4]
    LDW r1, [fp-36]
    CMP r0, r1
    JGE L76
    PUSH 1
    CALL f_put_item
    ADD sp, 4
L75:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L74
L76:
    PUSH 2
    CALL f_put_item
    ADD sp, 4
    PUSH 2
    CALL f_rnd
    ADD sp, 4
    CMP r0, 0
    JEQ L77
    PUSH 2
    CALL f_put_item
    ADD sp, 4
L77:
    PUSH 3
    CALL f_rnd
    ADD sp, 4
    CMP r0, 0
    JNE L78
    PUSH 3
    CALL f_put_item
    ADD sp, 4
L78:
    PUSH 2
    CALL f_rnd
    ADD sp, 4
    CMP r0, 0
    JEQ L79
    PUSH 4
    CALL f_put_item
    ADD sp, 4
L79:
    MOV r0, 2
    LDW r1, [fp+8]
    ADD r0, r1
    PUSH r0
    PUSH 12
    CALL f_min
    ADD sp, 8
    STW r0, [fp-36]
    MOV r0, z
    STW r0, [fp-4]
L80:
    LDW r0, [fp-4]
    LDW r1, [fp-36]
    CMP r0, r1
    JGE L82
    PUSH 6
    CALL f_free_cell
    ADD sp, 4
    STW r0, [fp-8]
    LDW r0, [fp-8]
    CMP r0, 0
    JGE L83
    JMP L81
L83:
    PUSH 4
    CALL f_rnd
    ADD sp, 4
    STW r0, [fp-28]
    LDW r0, [g_ncr]
    SHL r0, 2
    LDW r2, [fp-28]
    STW r2, [r0+g_cr_kind]
    LDW r0, [fp-8]
    MOD r0, 30
    PUSH r0
    LDW r0, [g_ncr]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_cr_x]
    LDW r0, [fp-8]
    DIV r0, 30
    PUSH r0
    LDW r0, [g_ncr]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_cr_y]
    LDW r0, [fp-28]
    SHL r0, 2
    LDW r0, [r0+g_kind_hp]
    PUSH r0
    LDW r0, [g_ncr]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_cr_hp]
    LDW r0, [g_ncr]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_cr_awake]
    LDW r0, [g_ncr]
    ADD r0, 1
    STW r0, [g_ncr]
    MOV r0, g_occ
    LDW r1, [fp-8]
    ADD r0, r1
    LDW r1, [g_ncr]
    STB r1, [r0]
L81:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L80
L82:
    MOV r0, z
L60:
    MOV sp, fp
    POP fp
    RET
f_los:
    PUSH fp
    MOV fp, sp
    SUB sp, 32
    LDW r0, [g_px]
    STW r0, [fp-4]
    LDW r0, [g_py]
    STW r0, [fp-8]
    LDW r0, [fp+12]
    LDW r1, [fp-4]
    SUB r0, r1
    PUSH r0
    CALL f_abs
    ADD sp, 4
    STW r0, [fp-12]
    LDW r0, [fp+8]
    LDW r1, [fp-8]
    SUB r0, r1
    PUSH r0
    CALL f_abs
    ADD sp, 4
    STW r0, [fp-16]
    MOV r0, 1
    STW r0, [fp-20]
    MOV r0, 1
    STW r0, [fp-24]
    LDW r0, [fp-12]
    LDW r1, [fp-16]
    SUB r0, r1
    STW r0, [fp-28]
    STW z, [fp-32]
    LDW r0, [fp+12]
    LDW r1, [fp-4]
    CMP r0, r1
    JGE L85
    MOV r0, -1
    STW r0, [fp-20]
L85:
    LDW r0, [fp+8]
    LDW r1, [fp-8]
    CMP r0, r1
    JGE L86
    MOV r0, -1
    STW r0, [fp-24]
L86:
L87:
    MOV r0, 2
    LDW r1, [fp-28]
    MUL r0, r1
    STW r0, [fp-32]
    LDW r0, [fp-32]
    PUSH r0
    LDW r0, [fp-16]
    NEG r0, r0
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L89
    LDW r0, [fp-28]
    LDW r1, [fp-16]
    SUB r0, r1
    STW r0, [fp-28]
    LDW r0, [fp-4]
    LDW r1, [fp-20]
    ADD r0, r1
    STW r0, [fp-4]
L89:
    LDW r0, [fp-32]
    LDW r1, [fp-12]
    CMP r0, r1
    JGE L90
    LDW r0, [fp-28]
    LDW r1, [fp-12]
    ADD r0, r1
    STW r0, [fp-28]
    LDW r0, [fp-8]
    LDW r1, [fp-24]
    ADD r0, r1
    STW r0, [fp-8]
L90:
    LDW r0, [fp-4]
    LDW r1, [fp+12]
    CMP r0, r1
    JNE L91
    LDW r0, [fp-8]
    LDW r1, [fp+8]
    CMP r0, r1
    JNE L91
    MOV r0, 1
    JMP L84
L91:
    MOV r0, g_map
    PUSH r0
    LDW r0, [fp-8]
    MUL r0, 30
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JNE L92
    MOV r0, z
    JMP L84
L92:
    JMP L87
L88:
    MOV r0, z
L84:
    MOV sp, fp
    POP fp
    RET
f_look:
    PUSH fp
    MOV fp, sp
    SUB sp, 32
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    STW z, [fp-16]
    PUSH 1
    LDW r0, [g_px]
    SUB r0, 6
    PUSH r0
    CALL f_max
    ADD sp, 8
    STW r0, [fp-20]
    PUSH 28
    LDW r0, [g_px]
    ADD r0, 6
    PUSH r0
    CALL f_min
    ADD sp, 8
    STW r0, [fp-24]
    PUSH 1
    LDW r0, [g_py]
    SUB r0, 6
    PUSH r0
    CALL f_max
    ADD sp, 8
    STW r0, [fp-28]
    PUSH 15
    LDW r0, [g_py]
    ADD r0, 6
    PUSH r0
    CALL f_min
    ADD sp, 8
    STW r0, [fp-32]
    MOV r0, g_vis
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 510
    POP r2
    POP r1
    FILL r1, r2
    LDW r0, [fp-28]
    STW r0, [fp-8]
L94:
    LDW r0, [fp-8]
    LDW r1, [fp-32]
    CMP r0, r1
    JGT L96
    LDW r0, [fp-20]
    STW r0, [fp-4]
L97:
    LDW r0, [fp-4]
    LDW r1, [fp-24]
    CMP r0, r1
    JGT L99
    LDW r0, [fp-8]
    MUL r0, 30
    LDW r1, [fp-4]
    ADD r0, r1
    STW r0, [fp-12]
    MOV r0, g_map
    LDW r1, [fp-12]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JNE L100
    JMP L98
L100:
    LDW r0, [fp-4]
    LDW r1, [g_px]
    SUB r0, r1
    PUSH r0
    LDW r0, [fp-4]
    LDW r1, [g_px]
    SUB r0, r1
    MOV r1, r0
    POP r0
    MUL r0, r1
    PUSH r0
    LDW r0, [fp-8]
    LDW r1, [g_py]
    SUB r0, r1
    PUSH r0
    LDW r0, [fp-8]
    LDW r1, [g_py]
    SUB r0, r1
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    CMP r0, 40
    JLE L101
    JMP L98
L101:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_los
    ADD sp, 8
    CMP r0, 0
    JNE L102
    JMP L98
L102:
    MOV r0, g_vis
    LDW r1, [fp-12]
    ADD r0, r1
    MOV r1, 1
    STB r1, [r0]
    MOV r0, g_seen
    LDW r1, [fp-12]
    ADD r0, r1
    MOV r1, 1
    STB r1, [r0]
    MOV r0, z
    STW r0, [fp-16]
L103:
    LDW r0, [fp-16]
    CMP r0, 8
    JGE L105
    MOV r0, g_map
    LDW r1, [fp-12]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_near]
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JNE L106
    MOV r0, g_vis
    LDW r1, [fp-12]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_near]
    MOV r1, r0
    POP r0
    ADD r0, r1
    MOV r1, 1
    STB r1, [r0]
    MOV r0, g_seen
    LDW r1, [fp-12]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_near]
    MOV r1, r0
    POP r0
    ADD r0, r1
    MOV r1, 1
    STB r1, [r0]
L106:
L104:
    LDW r0, [fp-16]
    ADD r0, 1
    STW r0, [fp-16]
    JMP L103
L105:
L98:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L97
L99:
L95:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L94
L96:
    MOV r0, z
L93:
    MOV sp, fp
    POP fp
    RET
f_draw_top:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    CMP r0, 1
    JNE L108
    LDW r0, [fp+16]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 4
    PUSH r0
    PUSH 4
    PUSH 3
    PUSH 9
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 2
    PUSH 1
    PUSH 9
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 5
    PUSH r0
    PUSH 1
    PUSH 1
    PUSH 8
    CALL f_rect
    ADD sp, 20
    JMP L109
L108:
    LDW r0, [fp+8]
    CMP r0, 2
    JNE L110
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 6
    PUSH 3
    PUSH 14
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 2
    PUSH r0
    PUSH 4
    PUSH 1
    PUSH 14
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 5
    PUSH r0
    PUSH 6
    PUSH 1
    PUSH 4
    CALL f_rect
    ADD sp, 20
    JMP L111
L110:
    LDW r0, [fp+8]
    CMP r0, 3
    JNE L112
    LDW r0, [fp+16]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 2
    PUSH 4
    PUSH 15
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 1
    PUSH r0
    PUSH 2
    PUSH 2
    PUSH 7
    CALL f_rect
    ADD sp, 20
    JMP L113
L112:
    LDW r0, [fp+8]
    CMP r0, 4
    JNE L114
    LDW r0, [fp+16]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 2
    PUSH r0
    PUSH 4
    PUSH 3
    PUSH 11
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 5
    PUSH r0
    PUSH 6
    PUSH 1
    PUSH 11
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 6
    PUSH r0
    PUSH 2
    PUSH 1
    PUSH 15
    CALL f_rect
    ADD sp, 20
    JMP L115
L114:
    LDW r0, [fp+8]
    CMP r0, 5
    JNE L116
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 2
    PUSH r0
    PUSH 2
    PUSH 4
    PUSH 12
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 2
    PUSH r0
    PUSH 2
    PUSH 4
    PUSH 12
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 2
    PUSH 2
    PUSH 15
    CALL f_rect
    ADD sp, 20
    JMP L117
L116:
    LDW r0, [fp+8]
    CMP r0, 6
    JNE L118
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 4
    PUSH r0
    PUSH 5
    PUSH 3
    PUSH 13
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 2
    PUSH 2
    PUSH 13
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 6
    PUSH r0
    PUSH 1
    PUSH 1
    PUSH 13
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 6
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 1
    PUSH 1
    PUSH 0
    CALL f_rect
    ADD sp, 20
    JMP L119
L118:
    LDW r0, [fp+8]
    CMP r0, 7
    JNE L120
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 5
    PUSH r0
    PUSH 6
    PUSH 2
    PUSH 10
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 2
    PUSH 2
    PUSH 10
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 6
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 2
    PUSH r0
    PUSH 1
    PUSH 1
    PUSH 10
    CALL f_rect
    ADD sp, 20
    JMP L121
L120:
    LDW r0, [fp+8]
    CMP r0, 8
    JEQ L123
    LDW r0, [fp+8]
    CMP r0, 9
    JNE L122
L123:
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 2
    PUSH r0
    PUSH 6
    PUSH 5
    PUSH 2
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 1
    PUSH r0
    PUSH 4
    PUSH 1
    PUSH 2
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+8]
    CMP r0, 9
    JNE L124
    LDW r0, [fp+16]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 1
    PUSH 1
    PUSH 9
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 1
    PUSH 1
    PUSH 9
    CALL f_rect
    ADD sp, 20
L124:
    JMP L125
L122:
    LDW r0, [fp+8]
    CMP r0, 10
    JNE L126
    LDW r0, [fp+16]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 4
    PUSH 5
    PUSH 15
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 1
    PUSH r0
    PUSH 2
    PUSH 2
    PUSH 14
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 6
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 2
    PUSH r0
    PUSH 1
    PUSH 1
    PUSH 9
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 6
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 1
    PUSH 2
    PUSH 8
    CALL f_rect
    ADD sp, 20
L126:
L125:
L121:
L119:
L117:
L115:
L113:
L111:
L109:
    MOV r0, z
L107:
    MOV sp, fp
    POP fp
    RET
f_draw_stairs:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    MOV r0, 3
    STW r0, [fp-4]
    LDW r0, [g_depth]
    CMP r0, 8
    JNE L128
    MOV r0, 6
    STW r0, [fp-4]
    LDW r0, [fp+8]
    CMP r0, 0
    JEQ L129
    MOV r0, 9
    STW r0, [fp-4]
L129:
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 1
    PUSH r0
    PUSH 6
    PUSH 7
    LDW r0, [fp-4]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 4
    PUSH 5
    PUSH 0
    CALL f_rect
    ADD sp, 20
    MOV r0, z
    JMP L127
L128:
    LDW r0, [fp+8]
    CMP r0, 0
    JEQ L130
    MOV r0, 10
    STW r0, [fp-4]
L130:
    LDW r0, [fp+16]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 1
    PUSH r0
    PUSH 6
    PUSH 2
    LDW r0, [fp-4]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 3
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 3
    PUSH r0
    PUSH 4
    PUSH 2
    LDW r0, [fp-4]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp+16]
    ADD r0, 5
    PUSH r0
    LDW r0, [fp+12]
    ADD r0, 5
    PUSH r0
    PUSH 2
    PUSH 2
    LDW r0, [fp-4]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    MOV r0, z
L127:
    MOV sp, fp
    POP fp
    RET
f_cell_code:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    MOV r0, g_seen
    LDW r1, [fp+8]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JNE L132
    MOV r0, z
    JMP L131
L132:
    MOV r0, g_vis
    LDW r1, [fp+8]
    ADD r0, r1
    LDB r0, [r0]
    STW r0, [fp-4]
    MOV r0, g_item
    LDW r1, [fp+8]
    ADD r0, r1
    LDB r0, [r0]
    STW r0, [fp-8]
    MOV r0, g_occ
    LDW r1, [fp+8]
    ADD r0, r1
    LDB r0, [r0]
    STW r0, [fp-12]
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [g_py]
    MUL r0, 30
    LDW r1, [g_px]
    ADD r0, r1
    MOV r1, r0
    POP r0
    CMP r0, r1
    JNE L133
    MOV r0, 10
    STW r0, [fp-8]
    JMP L134
L133:
    LDW r0, [fp-4]
    CMP r0, 0
    JEQ L135
    LDW r0, [fp-12]
    CMP r0, 0
    JEQ L135
    MOV r0, 5
    PUSH r0
    LDW r0, [fp-12]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_cr_kind]
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-8]
    LDW r0, [fp-12]
    SUB r0, 1
    SHL r0, 2
    LDW r0, [r0+g_cr_awake]
    CMP r0, 0
    JEQ L136
    MOV r0, 9
    STW r0, [fp-8]
L136:
L135:
L134:
    MOV r0, 128
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 64
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-8]
    MUL r0, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    MOV r0, g_map
    LDW r1, [fp+8]
    ADD r0, r1
    LDB r0, [r0]
    MOV r1, r0
    POP r0
    ADD r0, r1
    JMP L131
    MOV r0, z
L131:
    MOV sp, fp
    POP fp
    RET
f_draw_cell:
    PUSH fp
    MOV fp, sp
    SUB sp, 16
    LDW r0, [fp+12]
    MOD r0, 30
    MUL r0, 8
    STW r0, [fp-4]
    MOV r0, 8
    PUSH r0
    LDW r0, [fp+12]
    DIV r0, 30
    MUL r0, 8
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-8]
    LDW r0, [fp+8]
    AND r0, 3
    STW r0, [fp-12]
    LDW r0, [fp+8]
    AND r0, 64
    STW r0, [fp-16]
    LDW r0, [fp-12]
    CMP r0, 0
    JNE L138
    LDW r0, [fp-16]
    CMP r0, 0
    JEQ L139
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 8
    PUSH 8
    PUSH 6
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    ADD r0, 7
    PUSH r0
    PUSH 8
    PUSH 1
    PUSH 5
    CALL f_rect
    ADD sp, 20
    JMP L140
L139:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 8
    PUSH 8
    PUSH 5
    CALL f_rect
    ADD sp, 20
L140:
    JMP L141
L138:
    LDW r0, [fp-16]
    CMP r0, 0
    JEQ L142
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 8
    PUSH 8
    PUSH 4
    CALL f_rect
    ADD sp, 20
    JMP L143
L142:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 8
    PUSH 8
    PUSH 1
    CALL f_rect
    ADD sp, 20
L143:
    LDW r0, [fp-12]
    CMP r0, 2
    JNE L144
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp-16]
    PUSH r0
    CALL f_draw_stairs
    ADD sp, 12
L144:
L141:
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    LDW r0, [fp+8]
    SAR r0, 2
    AND r0, 15
    PUSH r0
    CALL f_draw_top
    ADD sp, 12
    MOV r0, z
L137:
    MOV sp, fp
    POP fp
    RET
f_refresh:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    MOV r0, z
    STW r0, [fp-4]
L146:
    LDW r0, [fp-4]
    CMP r0, 510
    JGE L148
    LDW r0, [fp-4]
    PUSH r0
    CALL f_cell_code
    ADD sp, 4
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    MOV r0, g_shown
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JEQ L149
    MOV r0, g_shown
    LDW r1, [fp-4]
    ADD r0, r1
    LDW r1, [fp-8]
    STB r1, [r0]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_draw_cell
    ADD sp, 8
L149:
L147:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L146
L148:
    MOV r0, z
L145:
    MOV sp, fp
    POP fp
    RET
f_hud:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    MOV r0, 15
    STW r0, [fp-4]
    STW z, [fp-8]
    LDW r0, [g_depth]
    LDW r1, [g_gold]
    ADD r0, r1
    STW r0, [g_score]
    LDW r0, [g_hp]
    CMP r0, 4
    JGT L151
    MOV r0, 7
    STW r0, [fp-4]
L151:
    PUSH 150
    PUSH 0
    PUSH 90
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 150
    PUSH 0
    LDW r0, [g_hp]
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    CALL f_num
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    PUSH 0
    MOV r0, S4
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    LDW r0, [g_stun]
    CMP r0, 0
    JLE L152
    PUSH 198
    PUSH 0
    MOV r0, S5
    PUSH r0
    PUSH 11
    CALL f_text
    ADD sp, 16
    STW r0, [fp-8]
    LDW r0, [fp-8]
    PUSH r0
    PUSH 0
    LDW r0, [g_stun]
    PUSH r0
    PUSH 11
    CALL f_num
    ADD sp, 16
L152:
    PUSH 30
    PUSH 144
    PUSH 30
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 30
    PUSH 144
    LDW r0, [g_gold]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    PUSH 102
    PUSH 144
    PUSH 24
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 102
    PUSH 144
    LDW r0, [g_bells]
    PUSH r0
    PUSH 11
    CALL f_num
    ADD sp, 16
    PUSH 168
    PUSH 144
    PUSH 72
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 168
    PUSH 144
    LDW r0, [g_score]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    MOV r0, z
L150:
    MOV sp, fp
    POP fp
    RET
f_draw_msg:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 0
    PUSH 152
    PUSH 240
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 0
    PUSH 152
    LDW r0, [g_msg_a]
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [g_msg_b]
    CMP r0, 0
    JEQ L154
    LDW r0, [fp-4]
    PUSH r0
    PUSH 152
    LDW r0, [g_msg_b]
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
L154:
    LDW r0, [g_msg_n]
    CMP r0, 0
    JEQ L155
    LDW r0, [fp-4]
    PUSH r0
    PUSH 152
    LDW r0, [g_msg_n]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
L155:
    MOV r0, 1
    STW r0, [g_msg_on]
    MOV r0, z
L153:
    MOV sp, fp
    POP fp
    RET
f_draw_hint:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 0
    PUSH 152
    PUSH 240
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 0
    PUSH 152
    MOV r0, S6
    PUSH r0
    PUSH 5
    CALL f_text
    ADD sp, 16
    MOV r0, z
    STW r0, [g_msg_on]
    MOV r0, z
L156:
    MOV sp, fp
    POP fp
    RET
f_say:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+16]
    STW r0, [g_msg_a]
    LDW r0, [fp+12]
    STW r0, [g_msg_b]
    LDW r0, [fp+8]
    STW r0, [g_msg_n]
    MOV r0, 1
    STW r0, [g_said]
    MOV r0, z
L157:
    MOV sp, fp
    POP fp
    RET
f_show_floor:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, g_seen
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 510
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, g_shown
    PUSH r0
    MOV r0, z
    PUSH r0
    MOV r0, 510
    POP r2
    POP r1
    FILL r1, r2
    PUSH 0
    CALL f_cls
    ADD sp, 4
    PUSH 0
    PUSH 0
    MOV r0, S7
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 0
    LDW r0, [g_seed]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 60
    PUSH 0
    MOV r0, S8
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 0
    LDW r0, [g_depth]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 0
    MOV r0, S9
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 132
    PUSH 0
    MOV r0, S10
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 0
    PUSH 144
    MOV r0, S11
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 66
    PUSH 144
    MOV r0, S12
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 132
    PUSH 144
    MOV r0, S13
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    CALL f_look
    CALL f_hud
    CALL f_refresh
    MOV r0, z
L158:
    MOV sp, fp
    POP fp
    RET
f_end_screen:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    CALL f_hud
    PUSH 0
    PUSH 152
    PUSH 240
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    MOV r0, z
    STW r0, [g_msg_on]
    PUSH 18
    PUSH 38
    PUSH 204
    PUSH 84
    PUSH 6
    CALL f_rect
    ADD sp, 20
    PUSH 20
    PUSH 40
    PUSH 200
    PUSH 80
    PUSH 1
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_state]
    CMP r0, 3
    JNE L160
    PUSH 51
    PUSH 46
    MOV r0, S14
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 48
    PUSH 60
    MOV r0, S15
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 1047
    PUSH 500
    CALL f_tone
    ADD sp, 8
    JMP L161
L160:
    PUSH 63
    PUSH 46
    MOV r0, S16
    PUSH r0
    PUSH 7
    CALL f_text
    ADD sp, 16
    PUSH 42
    PUSH 60
    MOV r0, S17
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 80
    PUSH 600
    CALL f_tone
    ADD sp, 8
L161:
    PUSH 30
    PUSH 76
    MOV r0, S18
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 76
    LDW r0, [g_depth]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 76
    MOV r0, S19
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 76
    LDW r0, [g_gold]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 76
    MOV r0, S20
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 76
    LDW r0, [g_score]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    PUSH 30
    PUSH 88
    MOV r0, S21
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 88
    LDW r0, [g_seed]
    PUSH r0
    PUSH 9
    CALL f_num
    ADD sp, 16
    PUSH 24
    PUSH 106
    MOV r0, S22
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
L159:
    MOV sp, fp
    POP fp
    RET
f_draw_seed:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 0
    PUSH 108
    PUSH 60
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 6
    PUSH 108
    MOV r0, S23
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    STW r0, [fp-4]
    LDW r0, [fp-4]
    PUSH r0
    PUSH 108
    LDW r0, [g_seed]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    MOV r0, z
L162:
    MOV sp, fp
    POP fp
    RET
f_draw_title:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    PUSH 0
    CALL f_cls
    ADD sp, 4
    PUSH 93
    PUSH 2
    MOV r0, S24
    PUSH r0
    PUSH 8
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 14
    MOV r0, S25
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 23
    MOV r0, S26
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 32
    MOV r0, S27
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 41
    MOV r0, S28
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 50
    MOV r0, S29
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    MOV r0, z
    STW r0, [fp-4]
L164:
    LDW r0, [fp-4]
    CMP r0, 4
    JGE L166
    MOV r0, 6
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 58
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 61
    PUSH 8
    PUSH 8
    PUSH 4
    CALL f_rect
    ADD sp, 20
    MOV r0, 6
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 58
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 61
    MOV r0, 5
    LDW r1, [fp-4]
    ADD r0, r1
    PUSH r0
    CALL f_draw_top
    ADD sp, 12
    MOV r0, 6
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 58
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 81
    PUSH 8
    PUSH 8
    PUSH 4
    CALL f_rect
    ADD sp, 20
    MOV r0, 6
    PUSH r0
    LDW r0, [fp-4]
    MUL r0, 58
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 81
    MOV r0, 1
    LDW r1, [fp-4]
    ADD r0, r1
    PUSH r0
    CALL f_draw_top
    ADD sp, 12
L165:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L164
L166:
    PUSH 18
    PUSH 61
    MOV r0, S30
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
    PUSH 76
    PUSH 61
    MOV r0, S31
    PUSH r0
    PUSH 13
    CALL f_text
    ADD sp, 16
    PUSH 134
    PUSH 61
    MOV r0, S32
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    PUSH 192
    PUSH 61
    MOV r0, S33
    PUSH r0
    PUSH 2
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 71
    MOV r0, S34
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 18
    PUSH 81
    MOV r0, S35
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 76
    PUSH 81
    MOV r0, S36
    PUSH r0
    PUSH 14
    CALL f_text
    ADD sp, 16
    PUSH 134
    PUSH 81
    MOV r0, S37
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 192
    PUSH 81
    MOV r0, S38
    PUSH r0
    PUSH 11
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 91
    MOV r0, S39
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    CALL f_draw_seed
    PUSH 66
    PUSH 108
    MOV r0, S40
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 118
    MOV r0, S41
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 130
    MOV r0, S42
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 139
    MOV r0, S43
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 151
    MOV r0, S44
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
L163:
    MOV sp, fp
    POP fp
    RET
f_pickup:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    MOV r0, g_item
    LDW r1, [fp+8]
    ADD r0, r1
    LDB r0, [r0]
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, 0
    JNE L168
    MOV r0, z
    JMP L167
L168:
    LDW r0, [fp-4]
    CMP r0, 2
    JNE L169
    LDW r0, [g_hp]
    CMP r0, 12
    JLT L169
    MOV r0, S45
    PUSH r0
    PUSH 0
    PUSH 0
    CALL f_say
    ADD sp, 12
    MOV r0, z
    JMP L167
L169:
    MOV r0, g_item
    LDW r1, [fp+8]
    ADD r0, r1
    MOV r1, 0
    STB r1, [r0]
    PUSH 880
    PUSH 40
    CALL f_tone
    ADD sp, 8
    LDW r0, [fp-4]
    CMP r0, 1
    JNE L170
    LDW r0, [g_gold]
    LDW r1, [g_depth]
    ADD r0, r1
    STW r0, [g_gold]
    MOV r0, S46
    PUSH r0
    PUSH 0
    LDW r0, [g_depth]
    PUSH r0
    CALL f_say
    ADD sp, 12
    JMP L171
L170:
    LDW r0, [fp-4]
    CMP r0, 2
    JNE L172
    PUSH 12
    LDW r0, [g_hp]
    ADD r0, 4
    PUSH r0
    CALL f_min
    ADD sp, 8
    STW r0, [g_hp]
    MOV r0, S47
    PUSH r0
    PUSH 0
    LDW r0, [g_hp]
    PUSH r0
    CALL f_say
    ADD sp, 12
    JMP L173
L172:
    LDW r0, [fp-4]
    CMP r0, 3
    JNE L174
    MOV r0, g_seen
    PUSH r0
    MOV r0, 1
    PUSH r0
    MOV r0, 510
    POP r2
    POP r1
    FILL r1, r2
    MOV r0, S48
    PUSH r0
    PUSH 0
    PUSH 0
    CALL f_say
    ADD sp, 12
    JMP L175
L174:
    LDW r0, [g_bells]
    ADD r0, 1
    STW r0, [g_bells]
    MOV r0, S49
    PUSH r0
    PUSH 0
    PUSH 0
    CALL f_say
    ADD sp, 12
L175:
L173:
L171:
    MOV r0, z
L167:
    MOV sp, fp
    POP fp
    RET
f_strike:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_cr_hp]
    SUB r0, 2
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_cr_hp]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_cr_kind]
    CMP r0, 3
    SEQ r0
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    POP r2
    STW r2, [r0+g_cr_awake]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_cr_hp]
    CMP r0, 0
    JGT L177
    MOV r0, g_occ
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_cr_y]
    MUL r0, 30
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_cr_x]
    MOV r1, r0
    POP r0
    ADD r0, r1
    MOV r1, 0
    STB r1, [r0]
    MOV r0, S50
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_cr_kind]
    SHL r0, 2
    LDW r0, [r0+g_kind_name]
    PUSH r0
    PUSH 0
    CALL f_say
    ADD sp, 12
    PUSH 330
    PUSH 60
    CALL f_tone
    ADD sp, 8
    JMP L178
L177:
    MOV r0, S51
    PUSH r0
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_cr_kind]
    SHL r0, 2
    LDW r0, [r0+g_kind_name]
    PUSH r0
    PUSH 0
    CALL f_say
    ADD sp, 12
    PUSH 220
    PUSH 40
    CALL f_tone
    ADD sp, 8
L178:
    MOV r0, z
L176:
    MOV sp, fp
    POP fp
    RET
f_step:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    LDW r0, [g_py]
    LDW r1, [fp+8]
    ADD r0, r1
    MUL r0, 30
    LDW r1, [g_px]
    ADD r0, r1
    LDW r1, [fp+12]
    ADD r0, r1
    STW r0, [fp-4]
    STW z, [fp-8]
    MOV r0, g_map
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JNE L180
    MOV r0, z
    JMP L179
L180:
    MOV r0, g_occ
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    STW r0, [fp-8]
    LDW r0, [fp-8]
    CMP r0, 0
    JEQ L181
    LDW r0, [fp-8]
    SUB r0, 1
    PUSH r0
    CALL f_strike
    ADD sp, 4
    MOV r0, 1
    JMP L179
L181:
    LDW r0, [g_px]
    LDW r1, [fp+12]
    ADD r0, r1
    STW r0, [g_px]
    LDW r0, [g_py]
    LDW r1, [fp+8]
    ADD r0, r1
    STW r0, [g_py]
    LDW r0, [fp-4]
    PUSH r0
    CALL f_pickup
    ADD sp, 4
    MOV r0, g_map
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 2
    JNE L182
    LDW r0, [g_depth]
    CMP r0, 8
    JNE L183
    LDW r0, [g_gold]
    ADD r0, 20
    STW r0, [g_gold]
    MOV r0, 3
    STW r0, [g_state]
    JMP L184
L183:
    LDW r0, [g_depth]
    ADD r0, 1
    STW r0, [g_depth]
    LDW r0, [g_seed]
    PUSH r0
    LDW r0, [g_depth]
    PUSH r0
    CALL f_gen_floor
    ADD sp, 8
    MOV r0, z
    STW r0, [g_held]
    MOV r0, S52
    PUSH r0
    PUSH 0
    LDW r0, [g_depth]
    PUSH r0
    CALL f_say
    ADD sp, 12
    LDW r0, [g_depth]
    CMP r0, 8
    JNE L185
    MOV r0, S53
    PUSH r0
    PUSH 0
    PUSH 0
    CALL f_say
    ADD sp, 12
L185:
    PUSH 660
    PUSH 100
    CALL f_tone
    ADD sp, 8
L184:
L182:
    MOV r0, 1
    JMP L179
    MOV r0, z
L179:
    MOV sp, fp
    POP fp
    RET
f_ring:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_bells]
    CMP r0, 0
    JNE L187
    MOV r0, S54
    PUSH r0
    PUSH 0
    PUSH 0
    CALL f_say
    ADD sp, 12
    MOV r0, z
    JMP L186
L187:
    LDW r0, [g_bells]
    SUB r0, 1
    STW r0, [g_bells]
    MOV r0, 5
    STW r0, [g_stun]
    MOV r0, S55
    PUSH r0
    PUSH 0
    PUSH 0
    CALL f_say
    ADD sp, 12
    PUSH 1320
    PUSH 300
    CALL f_tone
    ADD sp, 8
    MOV r0, 1
    JMP L186
    MOV r0, z
L186:
    MOV sp, fp
    POP fp
    RET
f_cr_go:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    LDW r0, [fp+8]
    MUL r0, 30
    LDW r1, [fp+12]
    ADD r0, r1
    STW r0, [fp-4]
    LDW r0, [fp+12]
    LDW r1, [g_px]
    CMP r0, r1
    JNE L189
    LDW r0, [fp+8]
    LDW r1, [g_py]
    CMP r0, r1
    JNE L189
    LDW r0, [g_hp]
    PUSH r0
    LDW r0, [fp+16]
    SHL r0, 2
    LDW r0, [r0+g_cr_kind]
    SHL r0, 2
    LDW r0, [r0+g_kind_dmg]
    MOV r1, r0
    POP r0
    SUB r0, r1
    STW r0, [g_hp]
    MOV r0, S56
    PUSH r0
    LDW r0, [fp+16]
    SHL r0, 2
    LDW r0, [r0+g_cr_kind]
    SHL r0, 2
    LDW r0, [r0+g_kind_name]
    PUSH r0
    PUSH 0
    CALL f_say
    ADD sp, 12
    PUSH 110
    PUSH 80
    CALL f_tone
    ADD sp, 8
    MOV r0, 1
    JMP L188
L189:
    MOV r0, g_map
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 1
    JNE L191
    MOV r0, g_occ
    LDW r1, [fp-4]
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JEQ L190
L191:
    MOV r0, z
    JMP L188
L190:
    MOV r0, g_occ
    PUSH r0
    LDW r0, [fp+16]
    SHL r0, 2
    LDW r0, [r0+g_cr_y]
    MUL r0, 30
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp+16]
    SHL r0, 2
    LDW r0, [r0+g_cr_x]
    MOV r1, r0
    POP r0
    ADD r0, r1
    MOV r1, 0
    STB r1, [r0]
    LDW r0, [fp+16]
    SHL r0, 2
    LDW r2, [fp+12]
    STW r2, [r0+g_cr_x]
    LDW r0, [fp+16]
    SHL r0, 2
    LDW r2, [fp+8]
    STW r2, [r0+g_cr_y]
    MOV r0, g_occ
    LDW r1, [fp-4]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp+16]
    ADD r0, 1
    MOV r1, r0
    POP r0
    STB r1, [r0]
    MOV r0, 1
    JMP L188
    MOV r0, z
L188:
    MOV sp, fp
    POP fp
    RET
f_chase:
    PUSH fp
    MOV fp, sp
    SUB sp, 16
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_cr_x]
    STW r0, [fp-4]
    LDW r0, [fp+8]
    SHL r0, 2
    LDW r0, [r0+g_cr_y]
    STW r0, [fp-8]
    MOV r0, z
    STW r0, [fp-12]
    MOV r0, z
    STW r0, [fp-16]
    LDW r0, [g_px]
    LDW r1, [fp-4]
    CMP r0, r1
    JLE L193
    MOV r0, 1
    STW r0, [fp-12]
L193:
    LDW r0, [g_px]
    LDW r1, [fp-4]
    CMP r0, r1
    JGE L194
    MOV r0, -1
    STW r0, [fp-12]
L194:
    LDW r0, [g_py]
    LDW r1, [fp-8]
    CMP r0, r1
    JLE L195
    MOV r0, 1
    STW r0, [fp-16]
L195:
    LDW r0, [g_py]
    LDW r1, [fp-8]
    CMP r0, r1
    JGE L196
    MOV r0, -1
    STW r0, [fp-16]
L196:
    LDW r0, [g_px]
    LDW r1, [fp-4]
    SUB r0, r1
    PUSH r0
    CALL f_abs
    ADD sp, 4
    PUSH r0
    LDW r0, [g_py]
    LDW r1, [fp-8]
    SUB r0, r1
    PUSH r0
    CALL f_abs
    ADD sp, 4
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLT L197
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp-4]
    LDW r1, [fp-12]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_cr_go
    ADD sp, 12
    CMP r0, 0
    JNE L198
    LDW r0, [fp-16]
    CMP r0, 0
    JEQ L198
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    LDW r1, [fp-16]
    ADD r0, r1
    PUSH r0
    CALL f_cr_go
    ADD sp, 12
L198:
    JMP L199
L197:
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    LDW r1, [fp-16]
    ADD r0, r1
    PUSH r0
    CALL f_cr_go
    ADD sp, 12
    CMP r0, 0
    JNE L200
    LDW r0, [fp-12]
    CMP r0, 0
    JEQ L200
    LDW r0, [fp+8]
    PUSH r0
    LDW r0, [fp-4]
    LDW r1, [fp-12]
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    CALL f_cr_go
    ADD sp, 12
L200:
L199:
    MOV r0, z
L192:
    MOV sp, fp
    POP fp
    RET
f_creatures:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    LDW r0, [g_stun]
    CMP r0, 0
    JLE L202
    LDW r0, [g_stun]
    SUB r0, 1
    STW r0, [g_stun]
    MOV r0, z
    JMP L201
L202:
    MOV r0, z
    STW r0, [fp-4]
L203:
    LDW r0, [fp-4]
    LDW r1, [g_ncr]
    CMP r0, r1
    JGE L205
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_cr_hp]
    CMP r0, 0
    JGT L206
    JMP L204
L206:
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_cr_kind]
    STW r0, [fp-8]
    LDW r0, [fp-8]
    CMP r0, 0
    JNE L207
    PUSH 4
    CALL f_rnd
    ADD sp, 4
    STW r0, [fp-12]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_cr_x]
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_dir_x]
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_cr_y]
    PUSH r0
    LDW r0, [fp-12]
    SHL r0, 2
    LDW r0, [r0+g_dir_y]
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    CALL f_cr_go
    ADD sp, 12
    JMP L204
L207:
    LDW r0, [fp-8]
    CMP r0, 1
    JNE L208
    MOV r0, g_vis
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_cr_y]
    MUL r0, 30
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_cr_x]
    MOV r1, r0
    POP r0
    ADD r0, r1
    LDB r0, [r0]
    CMP r0, 0
    JNE L209
    JMP L204
L209:
    JMP L210
L208:
    LDW r0, [fp-8]
    CMP r0, 2
    JNE L211
    LDW r0, [g_turn]
    AND r0, 1
    CMP r0, 0
    JEQ L212
    JMP L204
L212:
    JMP L213
L211:
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_cr_awake]
    CMP r0, 0
    JNE L214
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_cr_x]
    LDW r1, [g_px]
    SUB r0, r1
    PUSH r0
    CALL f_abs
    ADD sp, 4
    CMP r0, 1
    JGT L215
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_cr_y]
    LDW r1, [g_py]
    SUB r0, r1
    PUSH r0
    CALL f_abs
    ADD sp, 4
    CMP r0, 1
    JGT L215
    LDW r0, [fp-4]
    SHL r0, 2
    MOV r2, 1
    STW r2, [r0+g_cr_awake]
    MOV r0, S57
    PUSH r0
    PUSH 0
    PUSH 0
    CALL f_say
    ADD sp, 12
L215:
    JMP L204
L214:
L213:
L210:
    LDW r0, [fp-4]
    PUSH r0
    CALL f_chase
    ADD sp, 4
L204:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L203
L205:
    MOV r0, z
L201:
    MOV sp, fp
    POP fp
    RET
f_new_game:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 1
    STW r0, [g_depth]
    MOV r0, 12
    STW r0, [g_hp]
    MOV r0, z
    STW r0, [g_gold]
    MOV r0, z
    STW r0, [g_bells]
    MOV r0, z
    STW r0, [g_turn]
    MOV r0, z
    STW r0, [g_stun]
    MOV r0, 1
    STW r0, [g_state]
    LDW r0, [g_seed]
    PUSH r0
    LDW r0, [g_depth]
    PUSH r0
    CALL f_gen_floor
    ADD sp, 8
    CALL f_show_floor
    MOV r0, S58
    PUSH r0
    PUSH 0
    PUSH 0
    CALL f_say
    ADD sp, 12
    CALL f_draw_msg
    MOV r0, z
L216:
    MOV sp, fp
    POP fp
    RET
f_title_keys:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    LDW r0, [g_seed]
    STW r0, [fp-4]
    LDW r0, [fp+8]
    AND r0, 32
    CMP r0, 0
    JEQ L218
    MOV r0, 1
    JMP L217
L218:
    LDW r0, [fp+8]
    AND r0, 8
    CMP r0, 0
    JEQ L219
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
L219:
    LDW r0, [fp+8]
    AND r0, 4
    CMP r0, 0
    JEQ L220
    LDW r0, [fp-4]
    SUB r0, 1
    STW r0, [fp-4]
L220:
    LDW r0, [fp+8]
    AND r0, 1
    CMP r0, 0
    JEQ L221
    LDW r0, [fp-4]
    ADD r0, 10
    STW r0, [fp-4]
L221:
    LDW r0, [fp+8]
    AND r0, 2
    CMP r0, 0
    JEQ L222
    LDW r0, [fp-4]
    SUB r0, 10
    STW r0, [fp-4]
L222:
    LDW r0, [fp+8]
    AND r0, 64
    CMP r0, 0
    JEQ L223
    CALL f_ticks
    MUL r0, 37
    LDW r1, [g_seed]
    ADD r0, r1
    STW r0, [fp-4]
L223:
    LDW r0, [fp-4]
    MOD r0, 1000
    ADD r0, 1000
    MOD r0, 1000
    STW r0, [fp-4]
    LDW r0, [fp-4]
    LDW r1, [g_seed]
    CMP r0, r1
    JEQ L224
    LDW r0, [fp-4]
    STW r0, [g_seed]
    CALL f_draw_seed
L224:
    LDW r0, [fp+8]
    AND r0, 16
    CMP r0, 0
    JEQ L225
    CALL f_new_game
L225:
    MOV r0, z
    JMP L217
    MOV r0, z
L217:
    MOV sp, fp
    POP fp
    RET
f_play_keys:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    MOV r0, z
    STW r0, [fp-4]
    LDW r0, [g_depth]
    STW r0, [fp-8]
    MOV r0, z
    STW r0, [g_said]
    LDW r0, [fp+8]
    AND r0, 1
    CMP r0, 0
    JEQ L227
    PUSH 0
    PUSH -1
    CALL f_step
    ADD sp, 8
    STW r0, [fp-4]
    JMP L228
L227:
    LDW r0, [fp+8]
    AND r0, 2
    CMP r0, 0
    JEQ L229
    PUSH 0
    PUSH 1
    CALL f_step
    ADD sp, 8
    STW r0, [fp-4]
    JMP L230
L229:
    LDW r0, [fp+8]
    AND r0, 4
    CMP r0, 0
    JEQ L231
    PUSH -1
    PUSH 0
    CALL f_step
    ADD sp, 8
    STW r0, [fp-4]
    JMP L232
L231:
    LDW r0, [fp+8]
    AND r0, 8
    CMP r0, 0
    JEQ L233
    PUSH 1
    PUSH 0
    CALL f_step
    ADD sp, 8
    STW r0, [fp-4]
    JMP L234
L233:
    LDW r0, [fp+8]
    AND r0, 32
    CMP r0, 0
    JEQ L235
    MOV r0, 1
    STW r0, [fp-4]
    JMP L236
L235:
    LDW r0, [fp+8]
    AND r0, 16
    CMP r0, 0
    JEQ L237
    CALL f_ring
    STW r0, [fp-4]
L237:
L236:
L234:
L232:
L230:
L228:
    LDW r0, [fp-4]
    CMP r0, 0
    JEQ L238
    LDW r0, [g_turn]
    ADD r0, 1
    STW r0, [g_turn]
    LDW r0, [g_state]
    CMP r0, 3
    JNE L239
    CALL f_end_screen
    MOV r0, z
    JMP L226
L239:
    LDW r0, [g_depth]
    LDW r1, [fp-8]
    CMP r0, r1
    JEQ L240
    CALL f_show_floor
    JMP L241
L240:
    CALL f_look
    CALL f_creatures
    CALL f_refresh
    LDW r0, [g_hp]
    CMP r0, 0
    JLE L242
    CALL f_hud
L242:
    LDW r0, [g_hp]
    CMP r0, 0
    JGT L243
    MOV r0, z
    STW r0, [g_hp]
    MOV r0, 2
    STW r0, [g_state]
    CALL f_end_screen
    MOV r0, z
    JMP L226
L243:
L241:
L238:
    LDW r0, [g_said]
    CMP r0, 0
    JEQ L244
    CALL f_draw_msg
    JMP L245
L244:
    LDW r0, [fp-4]
    CMP r0, 0
    JEQ L246
    LDW r0, [g_msg_on]
    CMP r0, 0
    JEQ L246
    CALL f_draw_hint
L246:
L245:
    MOV r0, z
L226:
    MOV sp, fp
    POP fp
    RET
f_main:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    CALL f_draw_title
    CALL f_keys
    STW r0, [g_prev_keys]
L248:
    CALL f_frame
L250:
    CALL f_getc
    CMP r0, 0
    JEQ L251
    JMP L250
L251:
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
    LDW r1, [g_prev_keys]
    CMP r0, r1
    JNE L252
    LDW r0, [fp-4]
    AND r0, 15
    CMP r0, 0
    JEQ L252
    LDW r0, [g_held]
    ADD r0, 1
    STW r0, [g_held]
    LDW r0, [g_held]
    CMP r0, 16
    JLT L253
    LDW r0, [g_held]
    AND r0, 3
    CMP r0, 0
    JNE L253
    LDW r0, [fp-4]
    AND r0, 15
    STW r0, [fp-8]
L253:
    JMP L254
L252:
    MOV r0, z
    STW r0, [g_held]
L254:
    LDW r0, [fp-4]
    STW r0, [g_prev_keys]
    LDW r0, [g_state]
    CMP r0, 0
    JNE L255
    LDW r0, [fp-8]
    PUSH r0
    CALL f_title_keys
    ADD sp, 4
    CMP r0, 0
    JEQ L256
    MOV r0, z
    JMP L247
L256:
    JMP L257
L255:
    LDW r0, [g_state]
    CMP r0, 1
    JNE L258
    LDW r0, [fp-8]
    CMP r0, 0
    JEQ L259
    LDW r0, [fp-8]
    PUSH r0
    CALL f_play_keys
    ADD sp, 4
L259:
    JMP L260
L258:
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L261
    MOV r0, z
    STW r0, [g_state]
    CALL f_draw_title
L261:
L260:
L257:
    JMP L248
L249:
    MOV r0, z
L247:
    MOV sp, fp
    POP fp
    RET
.align 4
g_state:
    .zero 4
g_seed:
    .word 1
g_depth:
    .zero 4
g_hp:
    .zero 4
g_gold:
    .zero 4
g_bells:
    .zero 4
g_score:
    .zero 4
g_turn:
    .zero 4
g_stun:
    .zero 4
g_px:
    .zero 4
g_py:
    .zero 4
g_stx:
    .zero 4
g_sty:
    .zero 4
g_ncr:
    .zero 4
g_cr_kind:
    .zero 48
g_cr_x:
    .zero 48
g_cr_y:
    .zero 48
g_cr_hp:
    .zero 48
g_cr_awake:
    .zero 48
g_map:
    .zero 512
g_item:
    .zero 512
g_occ:
    .zero 512
g_seen:
    .zero 512
g_vis:
    .zero 512
g_shown:
    .zero 512
g_rng:
    .zero 4
g_room_x:
    .zero 24
g_room_y:
    .zero 24
g_room_w:
    .zero 24
g_room_h:
    .zero 24
g_chain:
    .word 0, 1, 2, 5, 4, 3
g_dir_x:
    .word 0, 0, -1, 1
g_dir_y:
    .word -1, 1, 0, 0
g_near:
    .word -31, -30, -29, -1, 1, 29, 30, 31
g_kind_hp:
    .word 2, 4, 6, 4
g_kind_dmg:
    .word 1, 2, 3, 2
g_kind_name:
    .word S0, S1, S2, S3
g_msg_a:
    .zero 4
g_msg_b:
    .zero 4
g_msg_n:
    .zero 4
g_said:
    .zero 4
g_msg_on:
    .zero 4
g_prev_keys:
    .zero 4
g_held:
    .zero 4
S0:
    .byte 109, 111, 116, 104, 46, 0
S1:
    .byte 114, 97, 116, 46, 0
S2:
    .byte 115, 108, 117, 103, 46, 0
S3:
    .byte 104, 117, 115, 107, 46, 0
S4:
    .byte 47, 49, 50, 0
S5:
    .byte 83, 84, 85, 78, 32, 0
S6:
    .byte 65, 114, 114, 111, 119, 115, 32, 109, 111, 118, 101, 32, 32, 88, 32, 119, 97, 105, 116, 115, 32, 32, 90, 47, 83, 112, 97, 99, 101, 32, 98, 101, 108, 108, 0
S7:
    .byte 83, 69, 69, 68, 32, 0
S8:
    .byte 70, 76, 79, 79, 82, 32, 0
S9:
    .byte 47, 56, 0
S10:
    .byte 72, 80, 0
S11:
    .byte 71, 79, 76, 68, 0
S12:
    .byte 66, 69, 76, 76, 83, 0
S13:
    .byte 83, 67, 79, 82, 69, 0
S14:
    .byte 89, 79, 85, 32, 76, 73, 84, 32, 84, 72, 69, 32, 68, 69, 69, 80, 32, 72, 69, 65, 82, 84, 72, 0
S15:
    .byte 84, 104, 101, 32, 104, 101, 97, 114, 116, 104, 32, 104, 101, 108, 100, 32, 50, 48, 32, 103, 111, 108, 100, 46, 0
S16:
    .byte 89, 79, 85, 82, 32, 69, 77, 66, 69, 82, 32, 87, 69, 78, 84, 32, 79, 85, 84, 0
S17:
    .byte 65, 32, 99, 114, 101, 97, 116, 117, 114, 101, 32, 116, 111, 111, 107, 32, 121, 111, 117, 114, 32, 108, 97, 115, 116, 32, 72, 80, 46, 0
S18:
    .byte 70, 108, 111, 111, 114, 32, 0
S19:
    .byte 32, 32, 71, 111, 108, 100, 32, 0
S20:
    .byte 32, 32, 83, 99, 111, 114, 101, 32, 0
S21:
    .byte 83, 101, 101, 100, 32, 0
S22:
    .byte 90, 32, 111, 114, 32, 83, 112, 97, 99, 101, 32, 114, 101, 116, 117, 114, 110, 115, 32, 116, 111, 32, 116, 104, 101, 32, 116, 105, 116, 108, 101, 46, 0
S23:
    .byte 83, 69, 69, 68, 32, 0
S24:
    .byte 69, 77, 66, 69, 82, 68, 69, 69, 80, 0
S25:
    .byte 67, 97, 114, 114, 121, 32, 121, 111, 117, 114, 32, 101, 109, 98, 101, 114, 32, 100, 111, 119, 110, 32, 56, 32, 99, 111, 108, 100, 32, 102, 108, 111, 111, 114, 115, 46, 0
S26:
    .byte 76, 105, 103, 104, 116, 32, 116, 104, 101, 32, 104, 101, 97, 114, 116, 104, 32, 111, 110, 32, 102, 108, 111, 111, 114, 32, 56, 32, 116, 111, 32, 119, 105, 110, 46, 0
S27:
    .byte 69, 97, 99, 104, 32, 115, 116, 101, 112, 32, 105, 115, 32, 111, 110, 101, 32, 116, 117, 114, 110, 32, 102, 111, 114, 32, 101, 118, 101, 114, 121, 116, 104, 105, 110, 103, 46, 0
S28:
    .byte 87, 97, 108, 107, 32, 105, 110, 116, 111, 32, 97, 32, 99, 114, 101, 97, 116, 117, 114, 101, 32, 116, 111, 32, 115, 116, 114, 105, 107, 101, 32, 105, 116, 46, 0
S29:
    .byte 83, 99, 111, 114, 101, 32, 105, 115, 32, 102, 108, 111, 111, 114, 32, 112, 108, 117, 115, 32, 103, 111, 108, 100, 46, 32, 79, 110, 101, 32, 108, 105, 102, 101, 46, 0
S30:
    .byte 77, 111, 116, 104, 0
S31:
    .byte 82, 97, 116, 0
S32:
    .byte 83, 108, 117, 103, 0
S33:
    .byte 72, 117, 115, 107, 0
S34:
    .byte 114, 97, 110, 100, 111, 109, 32, 32, 32, 104, 117, 110, 116, 115, 32, 32, 32, 32, 115, 108, 111, 119, 32, 32, 32, 32, 32, 115, 108, 101, 101, 112, 115, 0
S35:
    .byte 71, 111, 108, 100, 0
S36:
    .byte 66, 114, 101, 97, 100, 0
S37:
    .byte 70, 108, 97, 114, 101, 0
S38:
    .byte 66, 101, 108, 108, 0
S39:
    .byte 115, 99, 111, 114, 101, 32, 32, 32, 32, 104, 101, 97, 108, 115, 32, 32, 32, 32, 115, 104, 111, 119, 115, 32, 32, 32, 32, 115, 116, 117, 110, 115, 0
S40:
    .byte 76, 101, 102, 116, 47, 82, 105, 103, 104, 116, 32, 49, 32, 32, 32, 85, 112, 47, 68, 111, 119, 110, 32, 49, 48, 0
S41:
    .byte 69, 110, 116, 101, 114, 32, 112, 105, 99, 107, 115, 32, 97, 32, 115, 101, 101, 100, 32, 102, 114, 111, 109, 32, 116, 104, 101, 32, 99, 108, 111, 99, 107, 46, 0
S42:
    .byte 65, 114, 114, 111, 119, 115, 32, 109, 111, 118, 101, 46, 32, 88, 32, 119, 97, 105, 116, 115, 32, 111, 110, 101, 32, 116, 117, 114, 110, 46, 0
S43:
    .byte 90, 32, 111, 114, 32, 83, 112, 97, 99, 101, 32, 114, 105, 110, 103, 115, 32, 97, 32, 98, 101, 108, 108, 46, 0
S44:
    .byte 90, 32, 111, 114, 32, 83, 112, 97, 99, 101, 32, 115, 116, 97, 114, 116, 115, 46, 32, 32, 88, 32, 113, 117, 105, 116, 115, 46, 0
S45:
    .byte 89, 111, 117, 32, 97, 114, 101, 32, 110, 111, 116, 32, 104, 117, 114, 116, 46, 32, 84, 104, 101, 32, 98, 114, 101, 97, 100, 32, 115, 116, 97, 121, 115, 46, 0
S46:
    .byte 89, 111, 117, 32, 116, 97, 107, 101, 32, 103, 111, 108, 100, 46, 32, 71, 79, 76, 68, 32, 43, 0
S47:
    .byte 89, 111, 117, 32, 101, 97, 116, 32, 98, 114, 101, 97, 100, 46, 32, 72, 80, 32, 105, 115, 32, 110, 111, 119, 32, 0
S48:
    .byte 84, 104, 101, 32, 102, 108, 97, 114, 101, 32, 115, 104, 111, 119, 115, 32, 116, 104, 101, 32, 119, 104, 111, 108, 101, 32, 102, 108, 111, 111, 114, 46, 0
S49:
    .byte 89, 111, 117, 32, 116, 97, 107, 101, 32, 97, 32, 98, 101, 108, 108, 46, 32, 90, 47, 83, 112, 97, 99, 101, 32, 114, 105, 110, 103, 115, 32, 105, 116, 46, 0
S50:
    .byte 89, 111, 117, 32, 100, 101, 115, 116, 114, 111, 121, 32, 116, 104, 101, 32, 0
S51:
    .byte 89, 111, 117, 32, 115, 116, 114, 105, 107, 101, 32, 116, 104, 101, 32, 0
S52:
    .byte 89, 111, 117, 32, 103, 111, 32, 100, 111, 119, 110, 32, 116, 111, 32, 102, 108, 111, 111, 114, 32, 0
S53:
    .byte 76, 97, 115, 116, 32, 102, 108, 111, 111, 114, 46, 32, 70, 105, 110, 100, 32, 116, 104, 101, 32, 121, 101, 108, 108, 111, 119, 32, 104, 101, 97, 114, 116, 104, 46, 0
S54:
    .byte 89, 111, 117, 32, 104, 97, 118, 101, 32, 110, 111, 32, 98, 101, 108, 108, 46, 0
S55:
    .byte 84, 104, 101, 32, 98, 101, 108, 108, 32, 114, 105, 110, 103, 115, 46, 32, 67, 114, 101, 97, 116, 117, 114, 101, 115, 32, 115, 116, 111, 112, 32, 53, 32, 116, 117, 114, 110, 115, 46, 0
S56:
    .byte 89, 111, 117, 32, 108, 111, 115, 101, 32, 72, 80, 32, 116, 111, 32, 116, 104, 101, 32, 0
S57:
    .byte 65, 32, 104, 117, 115, 107, 32, 119, 97, 107, 101, 115, 32, 117, 112, 46, 0
S58:
    .byte 70, 105, 110, 100, 32, 116, 104, 101, 32, 103, 114, 101, 101, 110, 32, 115, 116, 97, 105, 114, 115, 32, 100, 111, 119, 110, 46, 0
