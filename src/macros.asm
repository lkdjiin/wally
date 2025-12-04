.macro WallyMoveUp() {
  dec WALLY.move_delay
  bne done
  lda WALLY_MOVE_DELAY
  sta WALLY.move_delay

  dec WALLY.y
  done:
}

.macro WallyMoveDown() {
  dec WALLY.move_delay
  bne done
  lda WALLY_MOVE_DELAY
  sta WALLY.move_delay

  inc WALLY.y
  done:
}

.macro WallyMoveLeft() {
  dec WALLY.move_delay
  bne done
  lda WALLY_MOVE_DELAY
  sta WALLY.move_delay

  lda WALLY.x
  sec
  sbc #1
  sta WALLY.x
  bcs done
  lda #0
  sta WALLY.x + 1
  done:
}

.macro WallyMoveRight() {
  dec WALLY.move_delay
  bne done
  lda WALLY_MOVE_DELAY
  sta WALLY.move_delay

  lda WALLY.x
  clc
  adc #1
  sta WALLY.x
  bcc done
  lda #1
  sta WALLY.x + 1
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
