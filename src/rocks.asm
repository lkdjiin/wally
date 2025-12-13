ROCKS: {

next_move_delay: .byte ROCK_INITIAL_MOVE_DELAY
move_delay_1: .byte ROCK_INITIAL_MOVE_DELAY
visible_1: .byte 0
move_delay_2: .byte ROCK_INITIAL_MOVE_DELAY
visible_2: .byte 0

update: {
  jsr update_rock_1
  jsr update_rock_2
  rts
} // update

update_rock_1: {
  // If a rock is visible, go move it
  lda ROCKS.visible_1
  beq done

  move_rock:
    // Don't move a rock at every iteration, it would be too fast
    dec ROCKS.move_delay_1
    bne done
    lda ROCKS.next_move_delay
    sta ROCKS.move_delay_1
    inc SPRITE_1_Y

    // Exit if the rock has not reach the bottom of the screen
    lda #224
    cmp SPRITE_1_Y
    bne done

    jsr SCORE.add_1
    // Else choose randomly a new x position for the next one
    jsr UTILS.random
    and #%00111110 // Make it 32, even, possibilities
    tax
    lda ROCKS.positions,x
    sta SPRITE_1_X
    lda ROCKS.positions+1,x // Read the 9th bit
    beq clear_9th_bit
    lda SPRITES_X_9TH_BIT
    ora #%00000010
    jmp done_9th_bit
  clear_9th_bit:
    lda SPRITES_X_9TH_BIT
    and #%11111101
  done_9th_bit:
    sta SPRITES_X_9TH_BIT
    // And don't display it anymore/make it invisible
    lda #0
    sta ROCKS.visible_1
    lda SPRITES_ENABLE
    and #%11111101
    sta SPRITES_ENABLE
  done:
    rts
} // update_rock_1

update_rock_2: {
  // If a rock is visible, go move it
  lda ROCKS.visible_2
  beq done

  move_rock:
    // Don't move a rock at every iteration, it would be too fast
    dec ROCKS.move_delay_2
    bne done
    lda ROCKS.next_move_delay
    sta ROCKS.move_delay_2
    inc SPRITE_2_Y

    // Exit if the rock has not reach the bottom of the screen
    lda #224
    cmp SPRITE_2_Y
    bne done

    jsr SCORE.add_1
    // Else choose randomly a new x position for the next one
    jsr UTILS.random
    and #%00111110 // Make it 32, even, possibilities
    tax
    lda ROCKS.positions,x
    sta SPRITE_2_X
    lda ROCKS.positions+1,x // Read the 9th bit
    beq clear_9th_bit
    lda SPRITES_X_9TH_BIT
    ora #%00000100
    jmp done_9th_bit
  clear_9th_bit:
    lda SPRITES_X_9TH_BIT
    and #%11111011
  done_9th_bit:
    sta SPRITES_X_9TH_BIT
    // And don't display it anymore/make it invisible
    lda #0
    sta ROCKS.visible_2
    lda SPRITES_ENABLE
    and #%11111011
    sta SPRITES_ENABLE
  done:
    rts
} // update_rock_2

//----------------------------------------------------------------------
speed_up: {
  sec
  lda ROCKS.next_move_delay
  sbc #3
  sta ROCKS.next_move_delay
  rts
}
positions:
  .word 40, 56, 64, 72, 80, 88, 96, 104
  .word 112,120,128,136,144,152,160,168
  .word 176,184,192,200,208,216,224,232
  .word 240,248,256,264,272,280,288,304

} // ROCKS
