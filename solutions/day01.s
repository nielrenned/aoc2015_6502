  .org $8000
  .include "bios.s"

P2_ANSWER = $200
P2_DONE = $202

reset:
  jsr lcd_init

  lda #0
  sta A16
  sta A16 + 1
  sta P2_DONE

  loadaddr input, I16

loop:
  ; Loop through input
  lda (I16)
  beq done ; If we hit the null-terminator, we're done

  cmp #"("
  beq up_one_floor
down_one_floor:
  dec16 A16
  bra done_moving
up_one_floor:
  inc16 A16

done_moving:
  ; Check for Part 2 answer
  lda P2_DONE
  bne next_input ; If P2_DONE != 0, then we already found the answer and we can move on
  
  ; Does A16 == -1?
  lda A16
  cmp #$ff
  bne next_input
  lda A16 + 1
  cmp #$ff
  bne next_input

  ; If we get here, we're on floor -1
  mov16 I16, P2_ANSWER
  lda #1
  sta P2_DONE

next_input:
  inc16 I16
  bra loop


done:
  print_string part1
  jsr lcd_print_s16

  lda #%11000000 ; Move cursor to start of second line
  jsr lcd_instruction
  
  print_string part2
  mov16 P2_ANSWER, A16
  
  ; part 2's answer is the absolute index into the input, but we need the offset
  loadaddr input, B16
  jsr sub16
  mov16 R16, A16
  inc16 A16 ; Convert to 1-indexed
  jsr lcd_print_u16

  stp

input:
  .incbin "inputs/actual/day01.txt"
  .byte 0

part1: .string "P1: "
part2: .string "P2: "

  .org $fffc
  .word reset
  .word $0000