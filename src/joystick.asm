JOYSTICK: {
//----------------------------------------------------------------------
read_direction: {
  WallyIdle()
  test_up:
    Joystick_1_Up()
    bne test_down
    WallyWannaGoUp()
  test_down:
    Joystick_1_Down()
    bne test_left
    WallyWannaGoDown()
  test_left:
    Joystick_1_Left()
    bne test_right
    WallyWannaGoLeft()
  test_right:
    Joystick_1_Right()
    bne done
    WallyWannaGoRight()
  done:
    rts
} // read_direction

} // JOYSTICK
