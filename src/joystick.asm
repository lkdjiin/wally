JOYSTICK: {
//----------------------------------------------------------------------
read_direction: {
  test_up:
    Joystick_1_Up()
    bne test_down
    WallyWannaGo(UP)
  test_down:
    /* Joystick_1_Down() */
    /* bne test_left */
    /* WallyWannaGo(DOWN) */
  test_left:
    Joystick_1_Left()
    bne test_right
    WallyWannaGo(LEFT)
  test_right:
    Joystick_1_Right()
    bne done
    WallyWannaGo(RIGHT)
  done:
    rts
} // read_direction

} // JOYSTICK
