  .include "util.s"

  ; Multiplies A by 10
  .macro mulA10
    sta A8
    asl
    asl
    clc
    adc A8
    asl
  .endm

  ; increments a 16-bit "register"
  .macro inc16, reg
    clc
    lda \reg
    adc #1      ; add 1 (2s complement conversion)
    sta \reg
    bcc .doneinc\@
    lda \reg + 1
    adc #0      ; Carry flag is already set, so we can just add 0 to save one instruction
    sta \reg + 1
.doneinc\@:
  .endm

  .macro dec16, reg
    sec
    lda \reg
    sbc #1
    sta \reg
    bcs .donedec\@
    sec
    lda \reg + 1
    sbc #1
    sta \reg + 1
.donedec\@:
  .endm


SQ_TAB_LSB:
  .byte $00, $01, $04, $09, $10, $19, $24, $31, $40, $51, $64, $79, $90, $A9, $C4, $E1
  .byte $00, $21, $44, $69, $90, $B9, $E4, $11, $40, $71, $A4, $D9, $10, $49, $84, $C1
  .byte $00, $41, $84, $C9, $10, $59, $A4, $F1, $40, $91, $E4, $39, $90, $E9, $44, $A1
  .byte $00, $61, $C4, $29, $90, $F9, $64, $D1, $40, $B1, $24, $99, $10, $89, $04, $81
  .byte $00, $81, $04, $89, $10, $99, $24, $B1, $40, $D1, $64, $F9, $90, $29, $C4, $61
  .byte $00, $A1, $44, $E9, $90, $39, $E4, $91, $40, $F1, $A4, $59, $10, $C9, $84, $41
  .byte $00, $C1, $84, $49, $10, $D9, $A4, $71, $40, $11, $E4, $B9, $90, $69, $44, $21
  .byte $00, $E1, $C4, $A9, $90, $79, $64, $51, $40, $31, $24, $19, $10, $09, $04, $01
  .byte $00, $01, $04, $09, $10, $19, $24, $31, $40, $51, $64, $79, $90, $A9, $C4, $E1
  .byte $00, $21, $44, $69, $90, $B9, $E4, $11, $40, $71, $A4, $D9, $10, $49, $84, $C1
  .byte $00, $41, $84, $C9, $10, $59, $A4, $F1, $40, $91, $E4, $39, $90, $E9, $44, $A1
  .byte $00, $61, $C4, $29, $90, $F9, $64, $D1, $40, $B1, $24, $99, $10, $89, $04, $81
  .byte $00, $81, $04, $89, $10, $99, $24, $B1, $40, $D1, $64, $F9, $90, $29, $C4, $61
  .byte $00, $A1, $44, $E9, $90, $39, $E4, $91, $40, $F1, $A4, $59, $10, $C9, $84, $41
  .byte $00, $C1, $84, $49, $10, $D9, $A4, $71, $40, $11, $E4, $B9, $90, $69, $44, $21
  .byte $00, $E1, $C4, $A9, $90, $79, $64, $51, $40, $31, $24, $19, $10, $09, $04, $01

SQ_TAB_MSB:
  .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
  .byte $01, $01, $01, $01, $01, $01, $01, $02, $02, $02, $02, $02, $03, $03, $03, $03
  .byte $04, $04, $04, $04, $05, $05, $05, $05, $06, $06, $06, $07, $07, $07, $08, $08
  .byte $09, $09, $09, $0A, $0A, $0A, $0B, $0B, $0C, $0C, $0D, $0D, $0E, $0E, $0F, $0F
  .byte $10, $10, $11, $11, $12, $12, $13, $13, $14, $14, $15, $15, $16, $17, $17, $18
  .byte $19, $19, $1A, $1A, $1B, $1C, $1C, $1D, $1E, $1E, $1F, $20, $21, $21, $22, $23
  .byte $24, $24, $25, $26, $27, $27, $28, $29, $2A, $2B, $2B, $2C, $2D, $2E, $2F, $30
  .byte $31, $31, $32, $33, $34, $35, $36, $37, $38, $39, $3A, $3B, $3C, $3D, $3E, $3F
  .byte $40, $41, $42, $43, $44, $45, $46, $47, $48, $49, $4A, $4B, $4C, $4D, $4E, $4F
  .byte $51, $52, $53, $54, $55, $56, $57, $59, $5A, $5B, $5C, $5D, $5F, $60, $61, $62
  .byte $64, $65, $66, $67, $69, $6A, $6B, $6C, $6E, $6F, $70, $72, $73, $74, $76, $77
  .byte $79, $7A, $7B, $7D, $7E, $7F, $81, $82, $84, $85, $87, $88, $8A, $8B, $8D, $8E
  .byte $90, $91, $93, $94, $96, $97, $99, $9A, $9C, $9D, $9F, $A0, $A2, $A4, $A5, $A7
  .byte $A9, $AA, $AC, $AD, $AF, $B1, $B2, $B4, $B6, $B7, $B9, $BB, $BD, $BE, $C0, $C2
  .byte $C4, $C5, $C7, $C9, $CB, $CC, $CE, $D0, $D2, $D4, $D5, $D7, $D9, $DB, $DD, $DF
  .byte $E1, $E2, $E4, $E6, $E8, $EA, $EC, $EE, $F0, $F2, $F4, $F6, $F8, $FA, $FC, $FE


; R16 = A8 * B8
mul8: 
  sortPair A8, B8
  ; A8^2
  ldx A8
  lda SQ_TAB_LSB, X
  sta R16
  lda SQ_TAB_MSB, X
  sta R16 + 1

  ; + B8^2
  ldx B8
  lda SQ_TAB_LSB, X
  clc
  adc R16
  sta R16
  lda SQ_TAB_MSB, X
  adc R16 + 1
  sta R16 + 1

  ; - (B8 - A8)^2
  lda B8
  sec
  sbc A8
  tax
  sec
  lda R16
  sbc SQ_TAB_LSB, X
  sta R16
  lda R16 + 1
  sbc SQ_TAB_MSB, X
  sta R16 + 1

  ; / 2
  lsr R16 + 1
  ror R16
  rts


; R16 = A16 + B16
add16:
  clc
  lda A16
  adc B16
  sta R16
  lda A16 + 1
  adc B16 + 1
  sta R16 + 1
  rts


; R16 = A16 - B16
sub16:
  sec
  lda A16
  sbc B16
  sta R16

  lda A16 + 1
  bcs .no_borrow ; If carry is still set, we did not need to borrow from the high byte
  sec
  sbc #1
.no_borrow:
  sec
  sbc B16 + 1
  sta R16 + 1
  rts

; Divides A8 by B8
; Q8 = quotient
; R8 = remainder
divmod8:
  ; Init remainder to be zero
  stz R8

  ; Init quotient with A16
  mov A8, Q8
  clc

  ldx #8
.divloop:
  ; rotate quotient and remainder
  rol Q8
  rol R8

  ; a,y = dividend - divisor
  lda R8
  bcs .subtract
  cmp B8
  bcc .next  ; branch if dividend < divisor
  sta R8

.subtract:
  sbc B8
  sta R8
  sec

.next:
  dex
  bne .divloop

  rol Q8
  rts

; Divides A16 by B16
; Q16 = quotient
; R16 = remainder
divmod16:
  ; Init remainder to be zero
  stz R16
  stz R16 + 1

  ; Init quotient with A16
  mov16 A16, Q16
  clc

  ldx #16
.divloop:
  ; rotate quotient and remainder
  rol Q16
  rol Q16 + 1
  rol R16
  rol R16 + 1

  ; a,y = dividend - divisor
  sec
  lda R16
  sbc B16
  tay ; save low byte of subtraction in Y register
  lda R16 + 1
  sbc B16 + 1
  bcc .ignore_result  ; branch if dividend < divisor
  sty R16
  sta R16 + 1

.ignore_result:
  dex
  bne .divloop
  
  rol Q16 ; Shift in last bit of the quotient
  rol Q16 + 1
  rts


; Divides A32 by B32
; Q32 = quotient
; R32 = remainder
divmod32:
  ; Init remainder to be zero
  stz R32
  stz R32 + 1
  stz R32 + 2
  stz R32 + 3

  ; Init quotient with A32
  mov32 A32, Q32
  clc

  ldx #32
.divloop:
  ; rotate quotient and remainder
  rol Q32
  rol Q32 + 1
  rol Q32 + 2
  rol Q32 + 3
  rol R32
  rol R32 + 1
  rol R32 + 2
  rol R32 + 3
  lda #0
  rol
  tay

  ; a,y = dividend - divisor
  sec
  lda R32
  sbc B32
  sta SCR1
  lda R32 + 1
  sbc B32 + 1
  sta SCR1 + 1
  lda R32 + 2
  sbc B32 + 2
  sta SCR1 + 2
  lda R32 + 3
  sbc B32 + 3
  sta SCR1 + 3

  tya ; restore bit 32 of the remainder
  sbc #0
  bcc .ignore_result  ; branch if dividend < divisor
  mov32 SCR1, R32

.ignore_result:
  dex
  bne .divloop
  
  rol Q32 ; Shift in last bit of the quotient
  rol Q32 + 1
  rol Q32 + 2
  rol Q32 + 3
  rts


; R32 = A32 + B32
add32:
  clc
  lda A32
  adc B32
  sta R32

  lda A32 + 1
  adc B32 + 1
  sta R32 + 1

  lda A32 + 2
  adc B32 + 2
  sta R32 + 2

  lda A32 + 3
  adc B32 + 3
  sta R32 + 3
  rts


; R32 = A16 * B16
mul16:
  lda #0
  sta R32 + 2
  sta R32 + 3
  ldx #16
.shift_r:
  lsr B16 + 1
  ror B16
  bcc .rotate_r
  lda R32 + 2
  clc
  adc A16
  sta R32 + 2
  lda R32 + 3
  adc A16 + 1
  sta R32 + 3
.rotate_r:
  ror A
  sta R32 + 3
  ror R32 + 2
  ror R32 + 1
  ror R32
  dex
  bne .shift_r
  rts