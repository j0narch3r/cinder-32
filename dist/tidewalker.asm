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
f_ground_y:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [fp+8]
    CMP r0, 40
    JGE L36
    MOV r0, 88
    JMP L35
L36:
    MOV r0, 88
    PUSH r0
    LDW r0, [fp+8]
    SUB r0, 40
    DIV r0, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    JMP L35
    MOV r0, z
L35:
    MOV sp, fp
    POP fp
    RET
f_water_row:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    MOV r0, 40
    PUSH r0
    LDW r0, [fp+12]
    SUB r0, 87
    MUL r0, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
    LDW r0, [fp-4]
    CMP r0, 240
    JGE L38
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp+12]
    PUSH r0
    MOV r0, 240
    LDW r1, [fp-4]
    SUB r0, r1
    PUSH r0
    PUSH 1
    LDW r0, [fp+8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
L38:
    MOV r0, z
L37:
    MOV sp, fp
    POP fp
    RET
f_draw_water:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    MOV r0, 87
    PUSH r0
    LDW r0, [g_water_x]
    SUB r0, 40
    DIV r0, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-4]
L40:
    LDW r0, [g_drawn_lvl]
    LDW r1, [fp-4]
    CMP r0, r1
    JLE L41
    LDW r0, [g_drawn_lvl]
    PUSH r0
    PUSH 11
    CALL f_water_row
    ADD sp, 8
    LDW r0, [g_drawn_lvl]
    SUB r0, 1
    STW r0, [g_drawn_lvl]
    LDW r0, [g_drawn_lvl]
    PUSH r0
    PUSH 15
    CALL f_water_row
    ADD sp, 8
    JMP L40
L41:
L42:
    LDW r0, [g_drawn_lvl]
    LDW r1, [fp-4]
    CMP r0, r1
    JGE L43
    LDW r0, [g_drawn_lvl]
    PUSH r0
    PUSH 1
    CALL f_water_row
    ADD sp, 8
    LDW r0, [g_drawn_lvl]
    ADD r0, 1
    STW r0, [g_drawn_lvl]
    LDW r0, [g_drawn_lvl]
    PUSH r0
    PUSH 15
    CALL f_water_row
    ADD sp, 8
    JMP L42
L43:
    MOV r0, z
L39:
    MOV sp, fp
    POP fp
    RET
f_draw_gauge:
    PUSH fp
    MOV fp, sp
; no locals
    PUSH 0
    PUSH 10
    PUSH 240
    PUSH 6
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 0
    PUSH 11
    PUSH 240
    PUSH 4
    PUSH 5
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_reach]
    PUSH r0
    PUSH 11
    MOV r0, 240
    LDW r1, [g_reach]
    SUB r0, r1
    PUSH r0
    PUSH 4
    PUSH 11
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_reach]
    PUSH r0
    PUSH 10
    PUSH 2
    PUSH 6
    PUSH 15
    CALL f_rect
    ADD sp, 20
    PUSH 220
    PUSH 18
    PUSH 20
    PUSH 8
    PUSH 1
    CALL f_rect
    ADD sp, 20
    PUSH 220
    PUSH 18
    LDW r0, [g_wave]
    ADD r0, 1
    PUSH r0
    PUSH 12
    CALL f_num
    ADD sp, 16
    MOV r0, z
L44:
    MOV sp, fp
    POP fp
    RET
f_draw_hud:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    PUSH 38
    PUSH 1
    PUSH 36
    PUSH 8
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 38
    PUSH 1
    LDW r0, [g_score]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    MOV r0, z
    STW r0, [fp-4]
L46:
    LDW r0, [fp-4]
    CMP r0, 3
    JGE L48
    MOV r0, 5
    STW r0, [fp-8]
    LDW r0, [fp-4]
    LDW r1, [g_carry]
    CMP r0, r1
    JGE L49
    MOV r0, 9
    STW r0, [fp-8]
L49:
    MOV r0, 100
    PUSH r0
    MOV r0, 8
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 2
    PUSH 6
    PUSH 6
    LDW r0, [fp-8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    MOV r0, 5
    STW r0, [fp-8]
    LDW r0, [fp-4]
    LDW r1, [g_lives]
    CMP r0, r1
    JGE L50
    MOV r0, 7
    STW r0, [fp-8]
L50:
    MOV r0, 160
    PUSH r0
    MOV r0, 8
    LDW r1, [fp-4]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    PUSH 2
    PUSH 6
    PUSH 6
    LDW r0, [fp-8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
L47:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L46
L48:
    MOV r0, z
L45:
    MOV sp, fp
    POP fp
    RET
f_draw_stamina:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    MOV r0, 10
    STW r0, [fp-4]
    LDW r0, [g_tired]
    CMP r0, 0
    JEQ L52
    MOV r0, 7
    STW r0, [fp-4]
L52:
    PUSH 212
    PUSH 2
    PUSH 26
    PUSH 6
    PUSH 5
    CALL f_rect
    ADD sp, 20
    PUSH 212
    PUSH 2
    LDW r0, [g_stamina]
    MUL r0, 26
    DIV r0, 120
    PUSH r0
    PUSH 6
    LDW r0, [fp-4]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    MOV r0, z
L51:
    MOV sp, fp
    POP fp
    RET
f_draw_scene:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    PUSH 0
    PUSH 0
    PUSH 240
    PUSH 16
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 0
    PUSH 16
    PUSH 240
    PUSH 144
    PUSH 1
    CALL f_rect
    ADD sp, 20
    PUSH 0
    PUSH 88
    PUSH 40
    PUSH 72
    PUSH 14
    CALL f_rect
    ADD sp, 20
    MOV r0, 40
    STW r0, [fp-4]
L54:
    LDW r0, [fp-4]
    CMP r0, 240
    JGE L56
    LDW r0, [fp-4]
    PUSH r0
    CALL f_ground_y
    ADD sp, 4
    STW r0, [fp-8]
    LDW r0, [fp-4]
    PUSH r0
    LDW r0, [fp-8]
    PUSH r0
    PUSH 4
    MOV r0, 160
    LDW r1, [fp-8]
    SUB r0, r1
    PUSH r0
    PUSH 14
    CALL f_rect
    ADD sp, 20
L55:
    LDW r0, [fp-4]
    ADD r0, 4
    STW r0, [fp-4]
    JMP L54
L56:
    PUSH 0
    PUSH 83
    PUSH 1
    PUSH 5
    PUSH 10
    CALL f_rect
    ADD sp, 20
    PUSH 2
    PUSH 85
    PUSH 1
    PUSH 3
    PUSH 10
    CALL f_rect
    ADD sp, 20
    PUSH 6
    PUSH 80
    PUSH 12
    PUSH 8
    PUSH 4
    CALL f_rect
    ADD sp, 20
    PUSH 5
    PUSH 79
    PUSH 14
    PUSH 2
    PUSH 8
    CALL f_rect
    ADD sp, 20
    MOV r0, 87
    PUSH r0
    LDW r0, [g_water_x]
    SUB r0, 40
    DIV r0, 4
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_drawn_lvl]
    LDW r0, [g_drawn_lvl]
    PUSH r0
    PUSH 15
    CALL f_water_row
    ADD sp, 8
    LDW r0, [g_drawn_lvl]
    ADD r0, 1
    STW r0, [fp-8]
L57:
    LDW r0, [fp-8]
    CMP r0, 136
    JGT L59
    LDW r0, [fp-8]
    PUSH r0
    PUSH 11
    CALL f_water_row
    ADD sp, 8
L58:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L57
L59:
    PUSH 2
    PUSH 1
    MOV r0, S0
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 78
    PUSH 1
    MOV r0, S1
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 132
    PUSH 1
    MOV r0, S2
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 190
    PUSH 1
    MOV r0, S3
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 2
    PUSH 18
    MOV r0, S4
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
    PUSH 190
    PUSH 18
    MOV r0, S5
    PUSH r0
    PUSH 12
    CALL f_text
    ADD sp, 16
    CALL f_draw_gauge
    CALL f_draw_hud
    CALL f_draw_stamina
    MOV r0, z
L53:
    MOV sp, fp
    POP fp
    RET
f_draw_player:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    LDW r0, [g_player_x]
    PUSH r0
    CALL f_ground_y
    ADD sp, 4
    STW r0, [fp-4]
    STW z, [fp-8]
    MOV r0, z
    STW r0, [fp-8]
L61:
    LDW r0, [fp-8]
    LDW r1, [g_carry]
    CMP r0, r1
    JGE L63
    LDW r0, [g_player_x]
    PUSH r0
    MOV r0, 2
    LDW r1, [fp-8]
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    LDW r0, [fp-4]
    SUB r0, 16
    PUSH r0
    PUSH 1
    PUSH 2
    PUSH 15
    CALL f_rect
    ADD sp, 20
L62:
    LDW r0, [fp-8]
    ADD r0, 1
    STW r0, [fp-8]
    JMP L61
L63:
    LDW r0, [g_player_x]
    PUSH r0
    LDW r0, [fp-4]
    SUB r0, 13
    PUSH r0
    PUSH 6
    PUSH 1
    PUSH 9
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_player_x]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-4]
    SUB r0, 12
    PUSH r0
    PUSH 4
    PUSH 4
    PUSH 14
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_player_x]
    PUSH r0
    LDW r0, [fp-4]
    SUB r0, 8
    PUSH r0
    PUSH 6
    PUSH 5
    LDW r0, [fp+8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_player_x]
    SAR r0, 2
    AND r0, 1
    CMP r0, 0
    JEQ L64
    LDW r0, [g_player_x]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-4]
    SUB r0, 3
    PUSH r0
    PUSH 1
    PUSH 3
    PUSH 14
    CALL f_rect
    ADD sp, 20
    LDW r0, [g_player_x]
    ADD r0, 4
    PUSH r0
    LDW r0, [fp-4]
    SUB r0, 3
    PUSH r0
    PUSH 1
    PUSH 3
    PUSH 14
    CALL f_rect
    ADD sp, 20
    JMP L65
L64:
    LDW r0, [g_player_x]
    ADD r0, 2
    PUSH r0
    LDW r0, [fp-4]
    SUB r0, 3
    PUSH r0
    PUSH 2
    PUSH 3
    PUSH 14
    CALL f_rect
    ADD sp, 20
L65:
    MOV r0, z
L60:
    MOV sp, fp
    POP fp
    RET
f_draw_shells:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    STW z, [fp-8]
    STW z, [fp-12]
    MOV r0, z
    STW r0, [fp-4]
L67:
    LDW r0, [fp-4]
    CMP r0, 6
    JGE L69
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_shell_on]
    CMP r0, 0
    JEQ L70
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    PUSH r0
    CALL f_ground_y
    ADD sp, 4
    SUB r0, 3
    STW r0, [fp-12]
    MOV r0, 12
    STW r0, [fp-8]
    LDW r0, [g_water_x]
    PUSH r0
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    ADD r0, 5
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L71
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    SUB r0, 64
    DIV r0, 32
    SHL r0, 2
    LDW r0, [r0+g_tier_color]
    STW r0, [fp-8]
L71:
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    ADD r0, 1
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    PUSH 3
    PUSH 1
    LDW r0, [fp-8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    PUSH r0
    LDW r0, [fp-12]
    ADD r0, 1
    PUSH r0
    PUSH 5
    PUSH 2
    LDW r0, [fp-8]
    PUSH r0
    CALL f_rect
    ADD sp, 20
L70:
L68:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L67
L69:
    MOV r0, z
L66:
    MOV sp, fp
    POP fp
    RET
f_spawn_shell:
    PUSH fp
    MOV fp, sp
    SUB sp, 12
    STW z, [fp-4]
    MOV r0, -1
    STW r0, [fp-8]
    MOV r0, 64
    PUSH r0
    MOV r0, 4
    PUSH r0
    PUSH 40
    CALL f_rand
    ADD sp, 4
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [fp-12]
    MOV r0, z
    STW r0, [fp-4]
L73:
    LDW r0, [fp-4]
    CMP r0, 6
    JGE L75
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_shell_on]
    CMP r0, 0
    JEQ L76
    LDW r0, [fp-4]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    LDW r1, [fp-12]
    SUB r0, r1
    PUSH r0
    CALL f_abs
    ADD sp, 4
    CMP r0, 10
    JGE L77
    MOV r0, z
    JMP L72
L77:
    JMP L78
L76:
    LDW r0, [fp-4]
    STW r0, [fp-8]
L78:
L74:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L73
L75:
    LDW r0, [fp-8]
    CMP r0, 0
    JGE L79
    MOV r0, z
    JMP L72
L79:
    LDW r0, [fp-8]
    SHL r0, 2
    LDW r2, [fp-12]
    STW r2, [r0+g_shell_x]
    LDW r0, [fp-8]
    SHL r0, 2
    MOV r2, 1
    STW r2, [r0+g_shell_on]
    MOV r0, 1
    JMP L72
    MOV r0, z
L72:
    MOV sp, fp
    POP fp
    RET
f_new_wave:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, 200
    PUSH r0
    MOV r0, 3
    PUSH r0
    LDW r0, [g_wave]
    PUSH r0
    PUSH 20
    CALL f_min
    ADD sp, 8
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    SUB r0, r1
    PUSH r0
    MOV r0, 30
    PUSH r0
    MOV r0, 6
    PUSH r0
    LDW r0, [g_wave]
    PUSH r0
    PUSH 12
    CALL f_min
    ADD sp, 8
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    PUSH r0
    CALL f_rand
    ADD sp, 4
    MOV r1, r0
    POP r0
    SUB r0, r1
    STW r0, [g_reach]
    LDW r0, [g_reach]
    CMP r0, 60
    JGE L81
    MOV r0, 60
    STW r0, [g_reach]
L81:
    MOV r0, 12
    LDW r1, [g_wave]
    ADD r0, r1
    PUSH r0
    PUSH 32
    CALL f_min
    ADD sp, 8
    STW r0, [g_spd]
    PUSH 20
    MOV r0, 60
    PUSH r0
    MOV r0, 2
    LDW r1, [g_wave]
    MUL r0, r1
    MOV r1, r0
    POP r0
    SUB r0, r1
    PUSH r0
    CALL f_max
    ADD sp, 8
    STW r0, [g_tide_timer]
    MOV r0, z
    STW r0, [g_phase]
    CALL f_draw_gauge
    MOV r0, z
L80:
    MOV sp, fp
    POP fp
    RET
f_tide_step:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_phase]
    CMP r0, 0
    JNE L83
    LDW r0, [g_tide_timer]
    SUB r0, 1
    STW r0, [g_tide_timer]
    LDW r0, [g_tide_timer]
    CMP r0, 0
    JGT L84
    MOV r0, 1
    STW r0, [g_phase]
L84:
    JMP L85
L83:
    LDW r0, [g_phase]
    CMP r0, 1
    JNE L86
    LDW r0, [g_wx16]
    LDW r1, [g_spd]
    SUB r0, r1
    STW r0, [g_wx16]
    LDW r0, [g_wx16]
    PUSH r0
    LDW r0, [g_reach]
    MUL r0, 16
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGT L87
    LDW r0, [g_reach]
    MUL r0, 16
    STW r0, [g_wx16]
    MOV r0, 2
    STW r0, [g_phase]
    MOV r0, 20
    STW r0, [g_tide_timer]
L87:
    JMP L88
L86:
    LDW r0, [g_phase]
    CMP r0, 2
    JNE L89
    LDW r0, [g_tide_timer]
    SUB r0, 1
    STW r0, [g_tide_timer]
    LDW r0, [g_tide_timer]
    CMP r0, 0
    JGT L90
    MOV r0, 3
    STW r0, [g_phase]
L90:
    JMP L91
L89:
    LDW r0, [g_wx16]
    LDW r1, [g_spd]
    ADD r0, r1
    STW r0, [g_wx16]
    LDW r0, [g_wx16]
    CMP r0, 3776
    JLT L92
    MOV r0, 3776
    STW r0, [g_wx16]
    LDW r0, [g_wave]
    ADD r0, 1
    STW r0, [g_wave]
    CALL f_new_wave
L92:
L91:
L88:
L85:
    LDW r0, [g_wx16]
    SAR r0, 4
    STW r0, [g_water_x]
    MOV r0, z
L82:
    MOV sp, fp
    POP fp
    RET
f_new_game:
    PUSH fp
    MOV fp, sp
    SUB sp, 4
    STW z, [fp-4]
    MOV r0, z
    STW r0, [g_score]
    MOV r0, 3
    STW r0, [g_lives]
    MOV r0, z
    STW r0, [g_banks]
    MOV r0, z
    STW r0, [g_carry]
    MOV r0, z
    STW r0, [g_carry_pts]
    MOV r0, z
    STW r0, [g_wave]
    MOV r0, 28
    STW r0, [g_player_x]
    MOV r0, 120
    STW r0, [g_stamina]
    MOV r0, z
    STW r0, [g_tired]
    MOV r0, 3776
    STW r0, [g_wx16]
    MOV r0, 236
    STW r0, [g_water_x]
    MOV r0, z
    STW r0, [fp-4]
L94:
    LDW r0, [fp-4]
    CMP r0, 6
    JGE L96
    LDW r0, [fp-4]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_shell_on]
L95:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L94
L96:
    MOV r0, z
    STW r0, [fp-4]
L97:
    LDW r0, [fp-4]
    CMP r0, 8
    JGE L99
    CALL f_spawn_shell
L98:
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
    JMP L97
L99:
    MOV r0, 90
    STW r0, [g_spawn_timer]
    MOV r0, 1
    STW r0, [g_state]
    CALL f_new_wave
    CALL f_draw_scene
    CALL f_draw_shells
    PUSH 7
    CALL f_draw_player
    ADD sp, 4
    MOV r0, z
L93:
    MOV sp, fp
    POP fp
    RET
f_game_over:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_score]
    LDW r1, [g_best]
    CMP r0, r1
    JLE L101
    LDW r0, [g_score]
    STW r0, [g_best]
L101:
    MOV r0, 2
    STW r0, [g_state]
    PUSH 98
    PUSH 800
    CALL f_tone
    ADD sp, 8
    PUSH 38
    PUSH 44
    PUSH 164
    PUSH 72
    PUSH 15
    CALL f_rect
    ADD sp, 20
    PUSH 40
    PUSH 46
    PUSH 160
    PUSH 68
    PUSH 0
    CALL f_rect
    ADD sp, 20
    PUSH 75
    PUSH 52
    MOV r0, S6
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    PUSH 84
    PUSH 68
    MOV r0, S7
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 126
    PUSH 68
    LDW r0, [g_score]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 84
    PUSH 80
    MOV r0, S8
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 126
    PUSH 80
    LDW r0, [g_best]
    PUSH r0
    PUSH 15
    CALL f_num
    ADD sp, 16
    PUSH 57
    PUSH 98
    MOV r0, S9
    PUSH r0
    PUSH 10
    CALL f_text
    ADD sp, 16
    MOV r0, z
L100:
    MOV sp, fp
    POP fp
    RET
f_swept:
    PUSH fp
    MOV fp, sp
; no locals
    LDW r0, [g_lives]
    SUB r0, 1
    STW r0, [g_lives]
    MOV r0, z
    STW r0, [g_carry]
    MOV r0, z
    STW r0, [g_carry_pts]
    PUSH 140
    PUSH 350
    CALL f_tone
    ADD sp, 8
    PUSH 15
    CALL f_draw_player
    ADD sp, 4
    CALL f_draw_hud
    PUSH 45
    CALL f_pause
    ADD sp, 4
    LDW r0, [g_lives]
    CMP r0, 0
    JGT L103
    CALL f_game_over
    MOV r0, z
    JMP L102
L103:
    MOV r0, 28
    STW r0, [g_player_x]
    MOV r0, 120
    STW r0, [g_stamina]
    MOV r0, z
    STW r0, [g_tired]
    CALL f_draw_scene
    MOV r0, z
    JMP L102
    MOV r0, z
L102:
    MOV sp, fp
    POP fp
    RET
f_play_frame:
    PUSH fp
    MOV fp, sp
    SUB sp, 16
    MOV r0, z
    STW r0, [fp-4]
    MOV r0, z
    STW r0, [fp-8]
    LDW r0, [g_player_x]
    STW r0, [fp-12]
    STW z, [fp-16]
    CALL f_tide_step
    CALL f_draw_water
    LDW r0, [fp+8]
    AND r0, 4
    CMP r0, 0
    JEQ L105
    MOV r0, -1
    STW r0, [fp-4]
L105:
    LDW r0, [fp+8]
    AND r0, 8
    CMP r0, 0
    JEQ L106
    LDW r0, [fp-4]
    ADD r0, 1
    STW r0, [fp-4]
L106:
    LDW r0, [fp-4]
    CMP r0, 0
    JEQ L107
    LDW r0, [fp+8]
    AND r0, 16
    CMP r0, 0
    JEQ L107
    LDW r0, [g_tired]
    CMP r0, 0
    JNE L107
    MOV r0, 1
    STW r0, [fp-8]
L107:
    LDW r0, [fp-8]
    CMP r0, 0
    JEQ L108
    LDW r0, [g_stamina]
    SUB r0, 2
    STW r0, [g_stamina]
    LDW r0, [g_stamina]
    CMP r0, 0
    JGT L109
    MOV r0, z
    STW r0, [g_stamina]
    MOV r0, 1
    STW r0, [g_tired]
L109:
    JMP L110
L108:
    LDW r0, [g_stamina]
    CMP r0, 120
    JGE L111
    LDW r0, [g_stamina]
    ADD r0, 1
    STW r0, [g_stamina]
L111:
    LDW r0, [g_stamina]
    CMP r0, 40
    JLT L112
    MOV r0, z
    STW r0, [g_tired]
L112:
L110:
    LDW r0, [g_player_x]
    PUSH r0
    LDW r0, [fp-4]
    PUSH r0
    MOV r0, 1
    LDW r1, [fp-8]
    ADD r0, r1
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_player_x]
    LDW r0, [g_player_x]
    CMP r0, 22
    JGE L113
    MOV r0, 22
    STW r0, [g_player_x]
L113:
    LDW r0, [g_player_x]
    CMP r0, 230
    JLE L114
    MOV r0, 230
    STW r0, [g_player_x]
L114:
    LDW r0, [fp-12]
    PUSH r0
    LDW r0, [fp-12]
    PUSH r0
    CALL f_ground_y
    ADD sp, 4
    SUB r0, 16
    PUSH r0
    PUSH 6
    PUSH 16
    PUSH 1
    CALL f_rect
    ADD sp, 20
    MOV r0, z
    STW r0, [fp-16]
L115:
    LDW r0, [fp-16]
    CMP r0, 6
    JGE L117
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_shell_on]
    CMP r0, 0
    JEQ L118
    LDW r0, [g_carry]
    CMP r0, 3
    JGE L118
    LDW r0, [g_water_x]
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    ADD r0, 5
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L118
    LDW r0, [g_player_x]
    ADD r0, 6
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    MOV r1, r0
    POP r0
    CMP r0, r1
    JLE L118
    LDW r0, [g_player_x]
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    ADD r0, 5
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGE L118
    LDW r0, [fp-16]
    SHL r0, 2
    MOV r2, z
    STW r2, [r0+g_shell_on]
    LDW r0, [g_carry]
    ADD r0, 1
    STW r0, [g_carry]
    LDW r0, [g_carry_pts]
    PUSH r0
    MOV r0, 10
    PUSH r0
    MOV r0, 1
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    SUB r0, 64
    DIV r0, 32
    MOV r1, r0
    POP r0
    ADD r0, r1
    MOV r1, r0
    POP r0
    MUL r0, r1
    MOV r1, r0
    POP r0
    ADD r0, r1
    STW r0, [g_carry_pts]
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    PUSH r0
    LDW r0, [fp-16]
    SHL r0, 2
    LDW r0, [r0+g_shell_x]
    PUSH r0
    CALL f_ground_y
    ADD sp, 4
    SUB r0, 3
    PUSH r0
    PUSH 5
    PUSH 3
    PUSH 1
    CALL f_rect
    ADD sp, 20
    PUSH 660
    PUSH 60
    CALL f_tone
    ADD sp, 8
    CALL f_draw_hud
L118:
L116:
    LDW r0, [fp-16]
    ADD r0, 1
    STW r0, [fp-16]
    JMP L115
L117:
    LDW r0, [g_carry]
    CMP r0, 0
    JLE L119
    LDW r0, [g_player_x]
    CMP r0, 24
    JGT L119
    LDW r0, [g_score]
    LDW r1, [g_carry_pts]
    ADD r0, r1
    STW r0, [g_score]
    LDW r0, [g_banks]
    ADD r0, 1
    STW r0, [g_banks]
    MOV r0, z
    STW r0, [g_carry]
    MOV r0, z
    STW r0, [g_carry_pts]
    PUSH 988
    PUSH 200
    CALL f_tone
    ADD sp, 8
    CALL f_draw_hud
L119:
    LDW r0, [g_spawn_timer]
    SUB r0, 1
    STW r0, [g_spawn_timer]
    LDW r0, [g_spawn_timer]
    CMP r0, 0
    JGT L120
    CALL f_spawn_shell
    MOV r0, 70
    STW r0, [g_spawn_timer]
L120:
    CALL f_draw_shells
    PUSH 7
    CALL f_draw_player
    ADD sp, 4
    CALL f_draw_stamina
    LDW r0, [g_water_x]
    PUSH r0
    LDW r0, [g_player_x]
    ADD r0, 6
    MOV r1, r0
    POP r0
    CMP r0, r1
    JGT L121
    CALL f_swept
L121:
    MOV r0, z
L104:
    MOV sp, fp
    POP fp
    RET
f_title:
    PUSH fp
    MOV fp, sp
; no locals
    MOV r0, z
    STW r0, [g_state]
    PUSH 1
    CALL f_cls
    ADD sp, 4
    PUSH 0
    PUSH 146
    PUSH 240
    PUSH 14
    PUSH 14
    CALL f_rect
    ADD sp, 20
    PUSH 150
    PUSH 140
    PUSH 90
    PUSH 6
    PUSH 11
    CALL f_rect
    ADD sp, 20
    PUSH 150
    PUSH 139
    PUSH 90
    PUSH 1
    PUSH 15
    CALL f_rect
    ADD sp, 20
    PUSH 90
    PUSH 10
    MOV r0, S10
    PUSH r0
    PUSH 15
    CALL f_text
    ADD sp, 16
    PUSH 90
    PUSH 20
    PUSH 60
    PUSH 1
    PUSH 11
    CALL f_rect
    ADD sp, 20
    PUSH 6
    PUSH 34
    MOV r0, S11
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 46
    MOV r0, S12
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 58
    MOV r0, S13
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 70
    MOV r0, S14
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 82
    MOV r0, S15
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 6
    PUSH 94
    MOV r0, S16
    PUSH r0
    PUSH 6
    CALL f_text
    ADD sp, 16
    PUSH 42
    PUSH 116
    MOV r0, S17
    PUSH r0
    PUSH 9
    CALL f_text
    ADD sp, 16
    MOV r0, z
L122:
    MOV sp, fp
    POP fp
    RET
f_main:
    PUSH fp
    MOV fp, sp
    SUB sp, 8
    STW z, [fp-4]
    STW z, [fp-8]
    CALL f_title
L124:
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
    LDW r0, [g_state]
    CMP r0, 0
    JNE L126
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L127
    CALL f_new_game
L127:
    JMP L128
L126:
    LDW r0, [g_state]
    CMP r0, 1
    JNE L129
    LDW r0, [fp-4]
    PUSH r0
    CALL f_play_frame
    ADD sp, 4
    JMP L130
L129:
    LDW r0, [fp-8]
    AND r0, 16
    CMP r0, 0
    JEQ L131
    CALL f_new_game
L131:
    LDW r0, [fp-8]
    AND r0, 32
    CMP r0, 0
    JEQ L132
    MOV r0, z
    JMP L123
L132:
L130:
L128:
    CALL f_frame
    JMP L124
L125:
    MOV r0, z
    JMP L123
    MOV r0, z
L123:
    MOV sp, fp
    POP fp
    RET
.align 4
g_score:
    .zero 4
g_lives:
    .zero 4
g_state:
    .zero 4
g_banks:
    .zero 4
g_player_x:
    .zero 4
g_water_x:
    .zero 4
g_best:
    .zero 4
g_carry:
    .zero 4
g_carry_pts:
    .zero 4
g_reach:
    .zero 4
g_wave:
    .zero 4
g_phase:
    .zero 4
g_tide_timer:
    .zero 4
g_wx16:
    .zero 4
g_spd:
    .zero 4
g_drawn_lvl:
    .zero 4
g_stamina:
    .zero 4
g_tired:
    .zero 4
g_spawn_timer:
    .zero 4
g_prev_keys:
    .zero 4
g_shell_x:
    .zero 24
g_shell_on:
    .zero 24
g_tier_color:
    .word 15, 9, 13, 8, 7
S0:
    .byte 83, 67, 79, 82, 69, 0
S1:
    .byte 66, 65, 71, 0
S2:
    .byte 76, 73, 70, 69, 0
S3:
    .byte 82, 85, 78, 0
S4:
    .byte 84, 73, 68, 69, 32, 71, 65, 85, 71, 69, 0
S5:
    .byte 87, 65, 86, 69, 0
S6:
    .byte 84, 72, 69, 32, 68, 65, 89, 32, 73, 83, 32, 79, 86, 69, 82, 0
S7:
    .byte 83, 67, 79, 82, 69, 0
S8:
    .byte 66, 69, 83, 84, 0
S9:
    .byte 90, 32, 80, 76, 65, 89, 32, 65, 71, 65, 73, 78, 32, 32, 32, 88, 32, 81, 85, 73, 84, 0
S10:
    .byte 84, 73, 68, 69, 87, 65, 76, 75, 69, 82, 0
S11:
    .byte 87, 97, 108, 107, 32, 119, 105, 116, 104, 32, 76, 101, 102, 116, 32, 97, 110, 100, 32, 82, 105, 103, 104, 116, 46, 32, 90, 32, 114, 117, 110, 115, 46, 0
S12:
    .byte 87, 97, 108, 107, 32, 111, 118, 101, 114, 32, 115, 104, 101, 108, 108, 115, 46, 32, 89, 111, 117, 32, 99, 97, 110, 32, 99, 97, 114, 114, 121, 32, 51, 46, 0
S13:
    .byte 66, 114, 105, 110, 103, 32, 116, 104, 101, 109, 32, 116, 111, 32, 116, 104, 101, 32, 98, 97, 115, 107, 101, 116, 32, 116, 111, 32, 115, 99, 111, 114, 101, 46, 0
S14:
    .byte 83, 104, 101, 108, 108, 115, 32, 110, 101, 97, 114, 32, 116, 104, 101, 32, 115, 101, 97, 32, 97, 114, 101, 32, 119, 111, 114, 116, 104, 32, 109, 111, 114, 101, 46, 0
S15:
    .byte 89, 111, 117, 32, 108, 111, 115, 101, 32, 97, 32, 108, 105, 102, 101, 32, 105, 102, 32, 116, 104, 101, 32, 115, 101, 97, 32, 104, 105, 116, 115, 32, 121, 111, 117, 46, 0
S16:
    .byte 84, 104, 101, 32, 116, 111, 112, 32, 98, 97, 114, 32, 115, 104, 111, 119, 115, 32, 116, 104, 101, 32, 110, 101, 120, 116, 32, 119, 97, 118, 101, 32, 114, 101, 97, 99, 104, 46, 0
S17:
    .byte 80, 114, 101, 115, 115, 32, 90, 32, 111, 114, 32, 83, 112, 97, 99, 101, 32, 116, 111, 32, 115, 116, 97, 114, 116, 46, 0
