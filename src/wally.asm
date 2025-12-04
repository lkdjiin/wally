WALLY: {
x: .byte 180 // FIXME À initialiser dans init
y: .byte $b2 // FIXME À initialiser dans init
move_delay: .byte WALLY_MOVE_DELAY

//----------------------------------------------------------------------
update_position: {
  lda WALLY.y
  sta SPRITE_0_Y
  lda WALLY.x
  sta SPRITE_0_X
  rts
}

} // WALLY
