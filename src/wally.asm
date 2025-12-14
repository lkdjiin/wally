WALLY: {

lives: .byte 3

// 1,5 => 14*8+24,20*8+50 =>
x:
  .byte 0
  .byte 0 // 9th bit of x position
y: .byte 0
move_delay: .byte WALLY_MOVE_DELAY

column: .byte 0
row: .byte 0
offset_column: .byte 0
offset_row: .byte 0
vram_ptr: .word 0

// See constants UP/DOWN/LEFT/RIGHT
wanna_move: .byte 0

on_ladder: .byte 0

state: .byte WALLY_STATE_IDLE // idle, on ladder, left, right

idle_delay: .byte WALLY_IDLE_DELAY

//----------------------------------------------------------------------
update: {

  test_left:
    lda #LEFT
    cmp WALLY.wanna_move
    bne test_right
    jsr WALLY.move_left
    jmp update_sprite
  test_right:
    lda #RIGHT
    cmp WALLY.wanna_move
    bne test_up
    jsr WALLY.move_right
    jmp update_sprite
  test_up:
    lda #UP
    cmp WALLY.wanna_move
    bne test_down
    jsr WALLY.move_up
    jmp update_sprite
  test_down:
    lda #DOWN
    cmp WALLY.wanna_move
    bne update_sprite
    jsr WALLY.move_down

  update_sprite:
    lda WALLY.y
    sta SPRITE_0_Y

    lda WALLY.x
    sta SPRITE_0_X

    lda WALLY.x + 1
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

//----------------------------------------------------------------------
move_left: {
  // Nope if on ladder
  lda WALLY.on_ladder
  bne done

  check_left_border:
    // if x + 1 == 0 and x == 24 then exit
    lda WALLY.x + 1
    bne do_it
    lda WALLY.x
    cmp #WALLY_SCREEN_LIMIT_LEFT
    beq done

  do_it:
    dec WALLY.offset_column
    lda #255
    cmp WALLY.offset_column
    bne next
    lda #7
    sta WALLY.offset_column
    dec WALLY.column
    DecWord(WALLY.vram_ptr)
  next:
    lda WALLY.x
    sec
    sbc #1
    sta WALLY.x
    bcs done
    lda #0
    sta WALLY.x + 1
  done:
    lda #0
    sta WALLY.wanna_move
    rts
}

//----------------------------------------------------------------------
move_right: {
  // Nope if on ladder
  lda WALLY.on_ladder
  bne done

  check_right_border:
    // if x + 1 == 1 and x == 72 then exit
    lda WALLY.x + 1
    beq do_it
    lda WALLY.x
    cmp #WALLY_SCREEN_LIMIT_RIGHT
    beq done

  do_it:
    inc WALLY.offset_column
    lda #8
    cmp WALLY.offset_column
    bne next
    lda #0
    sta WALLY.offset_column
    inc WALLY.column
    IncWord(WALLY.vram_ptr)
  next:
    lda WALLY.x
    clc
    adc #1
    sta WALLY.x // Increment the x position
    bcc done    // And take care of the 9th bit if needed
    lda #1
    sta WALLY.x + 1
  done:
    lda #0
    sta WALLY.wanna_move
    rts
}

//----------------------------------------------------------------------
move_up: {
  // Is Wally on a ladder?
  //
  // If offset_row == 0 look at this target:
  // SS.
  // S?.
  // ...
  //
  // If offset_row != 0 look at this target:
  // SS.
  // SS.
  // .?.

  WallyUpdateLocationPointer()

  // Compute target location
  IncWord(LOCATION_PTR)
  AddWordLByte(LOCATION_PTR, CHAR_LINE_LENGTH)
  lda WALLY.offset_row
  beq verify_target
  AddWordLByte(LOCATION_PTR, CHAR_LINE_LENGTH)

  verify_target:
    MapCheckForAnyLadder()
    bcs ladder_found
    jmp done

  ladder_found:
    lda #1
    sta WALLY.on_ladder
    dec WALLY.offset_row
    lda #255
    cmp WALLY.offset_row
    bne next
    lda #7
    sta WALLY.offset_row
    dec WALLY.row
    SubWordLByte(WALLY.vram_ptr, CHAR_LINE_LENGTH)

  next:
    dec WALLY.y
    // If offset_row == 0 and
    // If the following target is not a ladder
    // SS.
    // S?.
    // Then Wally is now off the ladder
    lda WALLY.offset_row
    bne done
    WallyUpdateLocationPointer()
    IncWord(LOCATION_PTR)
    AddWordLByte(LOCATION_PTR, CHAR_LINE_LENGTH)

    // If it's row 14 then Wally it on the top of the half-ladder.
    lda #14
    cmp WALLY.row
    beq done
    MapCheckForAnyLadder()
    bcs done
    sty WALLY.on_ladder

  done:
    lda #0
    sta WALLY.wanna_move
    rts
}

//----------------------------------------------------------------------
move_down: {
  // Is Wally ready to climb down a ladder?
  //
  // SS.
  // SS.
  // .?.
  WallyUpdateLocationPointer()
  IncWord(LOCATION_PTR)
  AddWordLByte(LOCATION_PTR, CHAR_LINE_LENGTH*2)

  verify_target:
    MapCheckForAnyLadder()
    bcs ladder_found
    jmp done

  ladder_found:
    lda #1
    sta WALLY.on_ladder
    inc WALLY.offset_row
    lda #8
    cmp WALLY.offset_row
    bne next
    lda #0
    sta WALLY.offset_row
    inc WALLY.row
    AddWordLByte(WALLY.vram_ptr, CHAR_LINE_LENGTH)

  next:
    inc WALLY.y
    // If the following target is not a ladder
    // SS.
    // SS.
    // .?.
    // Then not on ladder anymore
    WallyUpdateLocationPointer()
    IncWord(LOCATION_PTR)
    AddWordLByte(LOCATION_PTR, CHAR_LINE_LENGTH*2)

    // If it's row 13 or 8 then Wally is at the bottom of a "in the ground"
    // ladder.
    lda #13
    cmp WALLY.row
    beq done
    lda #8
    cmp WALLY.row
    beq done
    MapCheckForAnyLadder()
    bcs done
    sty WALLY.on_ladder

  done:
    lda #0
    sta WALLY.wanna_move
  rts
}

//----------------------------------------------------------------------
reset_lives: {
  lda #3
  sta WALLY.lives
  rts
} // reset_lives

} // WALLY
