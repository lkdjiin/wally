update: {
  jsr WALLY.update
  jsr GAME.update
  jsr ROCKS.update
  jsr INTERCEPTOR.update

  // If fruit is taken, flash the border for a second or two and play a
  // new level immediatly.
  lda GAME.fruit + 2
  bne check_game_over
  jsr GAME.win_sequence
  jsr GAME.reset_game
  jmp game_loop

  check_game_over:
    lda WALLY.lives
    bne done
    jsr GAME.game_over_sequence
    jsr GAME.reset_intro
    jmp start

  done:
}
