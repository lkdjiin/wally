intro_inputs: {
  Joystick_1_Fire()
  bne quit

  jsr GAME.reset_game
  jmp game_loop

  quit:
}
