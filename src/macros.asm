.macro WallyMoveUp() {
  dec WALLY.move_delay
  bne done
  lda #WALLY_MOVE_DELAY
  sta WALLY.move_delay

  dec WALLY.y
  SubWordLByte(LOCATION_PTR, 40)

  /* dec WALLY.offset_row */
  /* bne done */
  /* lda #8 */
  /* sta WALL.offset_row */
  /* dec WALLY.row */

  // XXX Update LOCATION_PTR too?

  done:
}

.macro WallyMoveDown() {
  dec WALLY.move_delay
  bne done
  lda #WALLY_MOVE_DELAY
  sta WALLY.move_delay

  inc WALLY.y
  AddWordLByte(LOCATION_PTR, 40)
  done:
}

.macro WallyMoveLeft() {
  dec WALLY.move_delay
  bne done
  lda #WALLY_MOVE_DELAY
  sta WALLY.move_delay

  check_left_border:
    // if x + 1 == 0 and x == 24 then exit
    lda WALLY.x + 1
    bne do_it
    lda WALLY.x
    cmp #24
    beq done

  do_it:
    dec WALLY.offset_column
    lda #255
    cmp WALLY.offset_column
    bne next
    lda #7
    sta WALLY.offset_column
    dec WALLY.column
  next:
    lda WALLY.x
    sec
    sbc #1
    sta WALLY.x
    bcs done
    lda #0
    sta WALLY.x + 1
    DecWord(LOCATION_PTR)
  done:
}

.macro WallyMoveRight() {
  dec WALLY.move_delay
  bne done
  lda #WALLY_MOVE_DELAY
  sta WALLY.move_delay

  check_right_border:
    // if x + 1 == 1 and x == 64 then exit
    lda WALLY.x + 1
    beq do_it
    lda WALLY.x
    cmp #64
    beq done

  do_it:
    inc WALLY.offset_column
    lda #8
    cmp WALLY.offset_column
    bne next
    lda #0
    sta WALLY.offset_column
    inc WALLY.column
  next:
    lda WALLY.x
    clc
    adc #1
    sta WALLY.x
    bcc done
    lda #1
    sta WALLY.x + 1
    IncWord(LOCATION_PTR)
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
