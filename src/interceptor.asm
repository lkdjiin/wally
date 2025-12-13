INTERCEPTOR: {

next_move_delay: .byte INTERCEPTOR_INITIAL_MOVE_DELAY
move_delay: .byte INTERCEPTOR_INITIAL_MOVE_DELAY
y_pos: .byte 96, 136, 176, 216

//----------------------------------------------------------------------
update: {
  dec INTERCEPTOR.move_delay
  bne done
  lda INTERCEPTOR.next_move_delay
  sta INTERCEPTOR.move_delay

  // If 9th bit == 1 and x == 200 then disappear
  // Increasing x to 200 on the right side of the screen makes for some
  // delay before the reapparition. That is it looks more "natural".
  lda SPRITES_X_9TH_BIT
  and #%00010000
  beq move_right
  lda SPRITE_4_X
  cmp #200
  bne move_right

  respawn:
    // Respawn to the left of the screen
    lda SPRITES_X_9TH_BIT
    and #%11101111
    sta SPRITES_X_9TH_BIT
    // X at minimum
    lda #0
    sta SPRITE_4_X
    // Y at random
    lda UTILS.micrornd_state // No need to generate a new random number
    and #%00000011 // Need a number between 0 and 3
    tax
    lda INTERCEPTOR.y_pos,x
    sta SPRITE_4_Y

  move_right:
    clc
    lda SPRITE_4_X
    adc #1
    sta SPRITE_4_X
    bcc done
    lda SPRITES_X_9TH_BIT
    ora #%00010000 // Set sprite_4 9th bit
    sta SPRITES_X_9TH_BIT
  done:
    rts
} // update

//----------------------------------------------------------------------
speed_up: {
  sec
  lda INTERCEPTOR.next_move_delay
  sbc #5
  sta INTERCEPTOR.next_move_delay
  rts
}

} // INTERCEPTOR
