JOYSTICK: {
//----------------------------------------------------------------------
read_direction: {
  // return if raster_line != 0
  lda RASTER_LINE
  bne done

  test_up:
    Joystick_1_Up()
    bne test_down
    WallyMoveUp()
  test_down:
    Joystick_1_Down()
    bne test_left
    WallyMoveDown()
  test_left:
    Joystick_1_Left()
    bne test_right
    WallyMoveLeft()
  test_right:
    Joystick_1_Right()
    bne done
    WallyMoveRight()
  done:
    rts
} // read_direction

} // JOYSTICK
