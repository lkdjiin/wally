.macro WallyMoveUp() {
  dec WALLY.move_delay
  bne done
  dec WALLY.y
  lda WALLY_MOVE_DELAY
  sta WALLY.move_delay
  done:
}

.macro WallyMoveDown() {
  dec WALLY.move_delay
  bne done
  inc WALLY.y
  lda WALLY_MOVE_DELAY
  sta WALLY.move_delay
  done:
}

.macro WallyMoveLeft() {
  dec WALLY.move_delay
  bne done
  dec WALLY.x
  lda WALLY_MOVE_DELAY
  sta WALLY.move_delay
  done:
}

.macro WallyMoveRight() {
  dec WALLY.move_delay
  bne done
  inc WALLY.x
  lda WALLY_MOVE_DELAY
  sta WALLY.move_delay
  done:
}

.macro Joystick_1_Up() {
  lda JOYSTICK_1
  and #%00000001
}

.macro Joystick_1_Down() {
  lda JOYSTICK_1
  and #%00000010
}

.macro Joystick_1_Left() {
  lda JOYSTICK_1
  and #%00000100
}

.macro Joystick_1_Right() {
  lda JOYSTICK_1
  and #%00001000
}
