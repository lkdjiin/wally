WALLY: {
x: .byte 180 // FIXME À initialiser dans init
y: .byte $b2 // FIXME À initialiser dans init

//----------------------------------------------------------------------
update_position: {
  lda WALLY.y
  sta SPRITE_0_Y
  lda WALLY.x
  sta SPRITE_0_X
  rts
}

} // WALLY
