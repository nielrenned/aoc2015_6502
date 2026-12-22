  .org $8000
  .include "bios.s"
  .include "util.s"
  .include "math.s"

P1_TOTAL = $E0  ; 4 bytes
P2_TOTAL = $E4  ; 4 bytes

L1 = $F0 ; side length 1
L2 = $F1 ; side length 2
L3 = $F2 ; side length 3

A1 = $F4
A2 = $F6
A3 = $F8
AREA = $FA
VOLUME = $FC
  
reset:
  jsr lcd_init

  lda #0
  sta P1_TOTAL
  sta P1_TOTAL + 1
  sta P1_TOTAL + 2
  sta P1_TOTAL + 3
  sta P2_TOTAL
  sta P2_TOTAL + 1
  sta P2_TOTAL + 2
  sta P2_TOTAL + 3

  loadaddr input, I16

loop:
  ; Loop through input
  lda (I16)
  bne process_present 
  jmp done ; If we hit the null-terminator, we're done

process_present:
  lda #0
  sta L1
  sta L2
  sta L3

  loadDec L1, #"x"
  loadDec L2, #"x"
  loadDec L3, #10 ; \n is ascii value 10

  ; sort L1, L2, L3
  sortPair L1, L2
  sortPair L2, L3
  sortPair L1, L2

  ; calculate total surface area
  mov L1, A8
  mov L2, B8
  jsr mul8
  mov16 R16, A1

  mov L1, A8
  mov L3, B8
  jsr mul8
  mov16 R16, A2

  mov L2, A8
  mov L3, B8
  jsr mul8
  mov16 R16, A3

  mov16 A1, A16
  mov16 A2, B16
  jsr add16
  mov16 R16, A16
  mov16 A3, B16
  jsr add16
  mov16 R16, AREA

  ; multiply by 2
  rol AREA
  rol AREA + 1

  ; add the extra
  mov16 A1, A16
  mov16 AREA, B16
  jsr add16
  mov16 R16, B16
  
  ; save to the total
  mov32 P1_TOTAL, A32
  lda #0
  sta B32 + 2
  sta B32 + 3
  jsr add32
  mov32 R32, P1_TOTAL

  ; calculate the volume
  mov16 A1, A16
  mov L3, B16
  lda #0
  sta B16 + 1
  jsr mul16
  mov32 R32, A32
  
  ; calculate the bow length
  lda L1
  clc
  adc L2
  asl
  sta B32
  lda #0
  sta B32 + 1
  sta B32 + 2
  sta B32 + 3
  jsr add32
  
  ; add to the total
  mov32 R32, A32
  mov32 P2_TOTAL, B32
  jsr add32
  mov32 R32, P2_TOTAL

  jmp loop


done:
  print_string part1
  ; TODO: implement lcd_print_u32 and change this
  mov32 P1_TOTAL, A32
  jsr lcd_print_u32

  lda #%11000000 ; Move cursor to start of second line
  jsr lcd_instruction
  
  print_string part2
  ; TODO: implement lcd_print_u32 and change this
  mov32 P2_TOTAL, A32
  jsr lcd_print_u32

  stp


input:
  .incbin "inputs/actual/day02.txt"
  .byte 0

part1: .string "P1: "
part2: .string "P2: "

  .org $fffc
  .word reset
  .word $0000
