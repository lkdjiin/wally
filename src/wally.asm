WALLY: {
// 1,5 => 14*8+24,20*8+50 =>
x:
  .byte 14*8+24 // FIXME À initialiser dans init
  .byte 0 // 9th bit of x position
y: .byte 20*8+50+3 // FIXME À initialiser dans init
move_delay: .byte WALLY_MOVE_DELAY

// Useful to keep track of the row, column coordinates of Wally "in real
// time". FIXME Kept because implemented, but not used yet.
column: .byte 14
row: .byte 20
offset_column: .byte 0
offset_row: .byte 3

//----------------------------------------------------------------------
update_position: {

  check_screen_borders:
    // Left first
    lda x + 1
    bne right
    lda x
    cmp #WALLY_SCREEN_LIMIT_LEFT
    bne draw_the_sprite
    WallyResetLeft()
  right:
    lda x
    cmp #WALLY_SCREEN_LIMIT_RIGHT
    bne draw_the_sprite
    WallyResetRight()

  draw_the_sprite:
    lda y
    sta SPRITE_0_Y

    lda x
    sta SPRITE_0_X

    lda x + 1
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
