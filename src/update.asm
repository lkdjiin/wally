update: {
  jsr WALLY.update
  jsr GAME.update
  jsr ROCKS.update
  jsr INTERCEPTOR.update

  // If fruit is taken, flash the border for a second or two and play a
  // new level immediatly.
  lda GAME.fruit + 2
  bne check_game_over
  dec BORDER
  lda JIFFY_LOW
  adc #100 // TODO The exact timing will depend of the winning music
  sta GAME.flash_memory
  loop:
    lda JIFFY_LOW
    cmp GAME.flash_memory
    bne loop
  inc BORDER
  jsr GAME.reset_game
  jmp game_loop

  check_game_over:
    lda WALLY.lives
    bne done
    jsr GAME.reset_intro
    jmp start

  done:
}
