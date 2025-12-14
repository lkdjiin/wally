GAME: {

intro_on: .byte 1
cage_on: .byte 1
keys_left: .byte 3 // 3 keys to grab

// Keys: column, row, visible
gold_key: .byte 2, 21, 1
purple_key: .byte 37, 11, 1
blue_key: .byte 1, 6, 1

fruit: .byte 10, 1, 1 // column, row, visible

flash_memory: .byte 0
key_song_on: .byte 0
key_song_timer: .byte 0
life_song_on: .byte 0
life_song_timer: .byte 0

update: {
  jsr check_keys
  jsr check_cage
  jsr check_win
  done:
    rts
} // update

//----------------------------------------------------------------------
// Puts the program in a state ready for a new game.
reset_game: {
  lda #music.startSong - 1
  jsr music.init
  lda #LIGHT_RED
  sta BORDER

  // Initialize the random generator with a different seed each time
  lda JIFFY_LOW
  sta UTILS.micrornd_state

  jsr init_game
  jsr init_wally
  jsr init_game_screen_map
  jsr init_sprite_set

  lda #%10010001
  sta SPRITES_ENABLE

  lda #0
  sta GAME.intro_on

  rts
} // reset_game

//----------------------------------------------------------------------
// Puts the program in a state ready for a new intro.
reset_intro: {
  lda #1
  sta GAME.intro_on

  lda #music.startSong
  jsr music.init
  lda #BLACK
  sta BORDER

  lda #WALLY_STATE_IDLE
  sta WALLY.state

  jsr init_intro_screen_map
  lda #%10000001
  sta SPRITES_ENABLE

  rts
} // reset_intro

//----------------------------------------------------------------------
check_cage: {
  lda GAME.cage_on
  beq done

  // If keys_left == 0 then remove the cage
  lda GAME.keys_left
  bne done

  lda SPRITES_ENABLE
  and #%01111111
  sta SPRITES_ENABLE
  lda #0
  sta GAME.cage_on

  done:
    rts
} // check_cage

//----------------------------------------------------------------------
check_keys: {
  // If wally is on gold key then take it
  lda GAME.gold_key + 2 // visible?
  beq check_blue_key
  lda GAME.gold_key // column
  cmp WALLY.column
  bne check_blue_key
  lda GAME.gold_key + 1 // row
  cmp WALLY.row
  bne check_blue_key

  // Take the gold key
  lda #0
  sta GAME.gold_key + 2
  lda #32 // Space char
  sta VRAM + 2 + 40 * 21
  sta VRAM + 2 + 40 * 20
  dec keys_left
  GamePlayKeySong()
  jsr SCORE.add_15
  jmp done

  check_blue_key:
    // If wally is on blue key then take it
    lda GAME.blue_key + 2 // visible?
    beq check_purple_key
    lda GAME.blue_key // column
    cmp WALLY.column
    bne check_purple_key
    lda GAME.blue_key + 1 // row
    cmp WALLY.row
    bne check_purple_key

    // Take the blue key
    lda #0
    sta GAME.blue_key + 2
    lda #32 // Space char
    sta VRAM + 1 + 40 * 6
    sta VRAM + 1 + 40 * 5
    dec keys_left
    GamePlayKeySong()
    jsr SCORE.add_15
    jmp done

  check_purple_key:
    // If wally is on purple key then take it
    lda GAME.purple_key + 2 // visible?
    beq done
    lda GAME.purple_key // column
    cmp WALLY.column
    bne done
    lda GAME.purple_key + 1 // row
    cmp WALLY.row
    bne done

    // Take the purple key
    lda #0
    sta GAME.purple_key + 2
    lda #32 // Space char
    sta VRAM + 38 + 40 * 11
    sta VRAM + 38 + 40 * 10
    dec keys_left
    GamePlayKeySong()
    jsr SCORE.add_15

  done:
  rts
} // check_keys

//----------------------------------------------------------------------
check_win: {
  // Exit if cage is visible
  lda GAME.cage_on
  bne done
  // Exit if fruit is already taken
  lda GAME.fruit + 2
  beq done

  lda GAME.fruit // column
  cmp WALLY.column
  bne done
  lda GAME.fruit + 1 // row
  cmp WALLY.row
  bne done

  // Got the fruit!
  jsr SCORE.add_50
  lda #32 // Space char
  sta VRAM + 10 + 40 * 2
  sta VRAM + 10 + 40 * 1
  sta VRAM + 11 + 40 * 2
  sta VRAM + 11 + 40 * 1
  lda #0
  sta GAME.fruit + 2
  jsr INTERCEPTOR.speed_up
  jsr ROCKS.speed_up

  done:
    rts
} // check_win

//----------------------------------------------------------------------
win_sequence: {
  dec BORDER
  lda JIFFY_LOW
  adc #190 // The exact timing depends of the music
  sta GAME.flash_memory
  lda #music.startSong + 1
  jsr music.init
  loop_win:
    lda JIFFY_LOW
    cmp GAME.flash_memory
    bne loop_win
  inc BORDER
  rts
} // win_sequence

//----------------------------------------------------------------------
game_over_sequence: {
  inc BORDER
  lda JIFFY_LOW
  adc #240 // The exact timing depends of the music
  sta GAME.flash_memory
  lda #music.startSong + 4
  jsr music.init
  loop:
    lda JIFFY_LOW
    cmp GAME.flash_memory
    bne loop
  dec BORDER
  rts
} // game_over_sequence

} // GAME
