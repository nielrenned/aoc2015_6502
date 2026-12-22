  .include "math.s"

  .macro mov, source, dest
    lda \source
    sta \dest
  .endm

  .macro mov16, source, dest
    lda \source
    sta \dest
    lda \source+1
    sta \dest+1
  .endm

  .macro mov32, source, dest
    lda \source
    sta \dest
    lda \source+1
    sta \dest+1
    lda \source+2
    sta \dest+2
    lda \source+3
    sta \dest+3
  .endm

  .macro loadaddr, addr, dest
    lda #<\addr
    sta \dest
    lda #>\addr
    sta \dest + 1
  .endm

  .macro sortPair, m, n
    lda \m
    cmp \n
    bmi .sortdone\@
    tax
    lda \n
    sta \m
    txa
    sta \n
.sortdone\@:
  .endm

  .macro loadDec, dest, delim
    ; first digit
    lda (I16)
    sec
    sbc #"0"
    sta \dest
    inc16 I16

.nextdigit\@:
    lda (I16)
    cmp \delim
    beq .doneload\@

    ; mul by 10
    lda \dest
    mulA10
    sta \dest

    ; add the new digit
    lda (I16)
    sec
    sbc #"0"
    clc
    adc \dest
    sta \dest
    
    ; loop
    inc16 I16
    jmp .nextdigit\@
.doneload\@:
    inc16 I16
  .endm