  .org $8000
  .include "bios.s"
  .include "zp.s"


SANTA_X    = $E0
SANTA_Y    = $E1
ROBOT_X    = $E2
ROBOT_Y    = $E3
BYTE_INDEX = $E4
BIT_INDEX  = $E6

P1_TOTAL  = $F0
P2_TOTAL  = $F2

BITMAP = $200
BITMAP_LEN = 8192
BITMAP_END = BITMAP + BITMAP_LEN

  .macro move, x_coord, y_coord
    lda (I16)
.right\@:
    cmp #">"
    bne .left\@
    inc \x_coord
    jmp .donemoving\@
.left\@:
    cmp #"<"
    bne .up\@
    dec \x_coord
    jmp .donemoving\@
.up\@:
    cmp #"^"
    bne .down\@
    dec \y_coord
    jmp .donemoving\@
.down\@:
    cmp #"v"
    bne .donemoving\@
    inc \y_coord
    jmp .donemoving\@
.donemoving\@:
  .endm

  .macro get_byte_bit, x_coord, y_coord
    ; determine bit
    lda \y_coord
    and #7
    sta BIT_INDEX

    ; determine byte
    mov \x_coord, BYTE_INDEX + 1
    mov \y_coord, BYTE_INDEX

    .rept 3
      lsr BYTE_INDEX + 1
      ror BYTE_INDEX
    .endr

    ; determine address
    mov16 BYTE_INDEX, A16
    loadaddr BITMAP, B16
    jsr add16
    mov16 R16, BYTE_INDEX
  .endm

  .macro store_bit, counter
    ; A = 1 << bit
    ldx BIT_INDEX
    lda #1
    cpx #0
    beq .shift_done\@
.shift_loop\@:
    asl A
    dex
    bne .shift_loop\@
.shift_done\@:
    sta SCR1
    and (BYTE_INDEX)
    bne .seen\@
    lda SCR1
    ora (BYTE_INDEX)
    sta (BYTE_INDEX)
    inc16 \counter
.seen\@:
  .endm

clear_bitmap:
  ldx #0
.loop:
PAGE .set $02
  .rept $20
  stz PAGE*256, x
PAGE .set PAGE + 1
  .endr
  inx
  beq .done
  jmp .loop
.done:
  rts

reset:
  jsr lcd_init

part1_start:
  jsr clear_bitmap
  stz SANTA_X
  stz SANTA_Y
  stz P1_TOTAL
  stz P1_TOTAL + 1
  stz P2_TOTAL
  stz P2_TOTAL + 1

  loadaddr input, I16

  ; store initial position
  get_byte_bit SANTA_X, SANTA_Y
  store_bit P1_TOTAL

part1_loop:
  lda (I16)
  bne .not_done
  jmp part1_done

.not_done:
  move SANTA_X, SANTA_Y
  get_byte_bit SANTA_X, SANTA_Y
  store_bit P1_TOTAL

  inc16 I16
  jmp part1_loop

part1_done:
  print_string part1
  mov16 P1_TOTAL, A16
  jsr lcd_print_u16

part2_start:
  jsr clear_bitmap
  stz SANTA_X
  stz SANTA_Y
  stz ROBOT_X
  stz ROBOT_Y

  loadaddr input, I16

  ; store initial position
  get_byte_bit SANTA_X, SANTA_Y
  store_bit P2_TOTAL

part2_loop:
  lda (I16)
  bne .not_done
  jmp part2_done

.not_done:
  move SANTA_X, SANTA_Y
  get_byte_bit SANTA_X, SANTA_Y
  store_bit P2_TOTAL

  inc16 I16
  move ROBOT_X, ROBOT_Y
  get_byte_bit ROBOT_X, ROBOT_Y
  store_bit P2_TOTAL

  inc16 I16
  jmp part2_loop

part2_done:
  lda #%11000000 ; Move cursor to start of second line
  jsr lcd_instruction
  
  print_string part2
  mov16 P2_TOTAL, A16
  jsr lcd_print_u16

  stp


input:
  .incbin "inputs/actual/day03.txt"
  .byte 0
  .byte 0

part1: .string "P1: "
part2: .string "P2: "

  .org $fffc
  .word reset
  .word $0000
