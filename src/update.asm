update: {
  jsr WALLY.update
  jsr GAME.update
  jsr ROCKS.update
  jsr INTERCEPTOR.update

  // If win, go back to intro
  lda GAME.gem + 2
  bne done
  // TODO Some winning animation and music!
  jsr GAME.reset_intro
  jmp intro_loop

  done:
}
