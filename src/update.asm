update: {
  jsr WALLY.update
  jsr GAME.update
  jsr ROCKS.update
  jsr INTERCEPTOR.update

  // TODO If fruit is taken

  // If win, go back to intro
  lda GAME.fruit + 2
  bne done
  // TODO Some winning animation and music!
  jsr GAME.reset_intro
  jmp intro_loop

  done:
}
