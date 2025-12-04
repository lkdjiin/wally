.macro WallyMoveUp() {
  dec WALLY.y
}

.macro WallyMoveDown() {
  inc WALLY.y
}

.macro WallyMoveLeft() {
  dec WALLY.x
}

.macro WallyMoveRight() {
  inc WALLY.x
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
