WALLY: {
x:
  .byte 180 // FIXME À initialiser dans init
  .byte 0 // 9th bit of x position
y: .byte $b2 // FIXME À initialiser dans init
move_delay: .byte WALLY_MOVE_DELAY

//----------------------------------------------------------------------
update_position: {
  lda WALLY.y
  sta SPRITE_0_Y

  lda WALLY.x
  sta SPRITE_0_X

  lda WALLY.x + 1
  lsr
  lda SPRITES_X_9TH_BIT
  bcc on_the_left_side
  ora #1 // Set sprite_0 9th bit
  jmp done
  on_the_left_side:
  and #%11111110 // Clear sprite_0 9th bit

  done:
    sta SPRITES_X_9TH_BIT
    rts
}

} // WALLY
