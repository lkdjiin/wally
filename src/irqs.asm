// ---------------------------------------------------------------------
irq1: {
  PushAXY()
  dec INTERRUPT_STATUS // This is an illegible way to acknowledge the raster interrupt
  cld // Force binary mode

  // *******************************************************************
  // Uncomment for a visual hint of the IRQ timing
  // *******************************************************************
  /* lda #YELLOW */
  /* sta BORDER */

  jsr wally_animation
  jsr interceptor_animation
  jsr music.play
  lda GAME.intro_on
  bne quit
  jsr check_songs
  jsr check_collision
  jsr fruit_animation
  jsr rocks_animation
  jsr rock_1_visibility
  jsr rock_2_visibility
  jsr display_score

  // *******************************************************************
  // Uncomment for a visual hint of the IRQ timing
  // *******************************************************************
  /* lda #LIGHT_RED */
  /* sta BORDER */

  quit:
  PullYXA()
  jmp SYSTEM_IRQ_HANDLER
  rts
} // irq1

// ---------------------------------------------------------------------
fruit_animation: {
  lda GAME.fruit + 2 // visible?
  beq done
  dec animation_delay
  bne done
  lda #FRUIT_ANIMATION_DELAY
  sta animation_delay
  ldx animation_counter
  cpx #2
  bne continue
  ldx #0
  stx animation_counter
  continue:
    lda animation_chars,x
    sta VRAM + (11 + 1*40) // x,y = 11,1
    inc animation_counter
  done:
    rts

animation_chars: .byte 69, 70
animation_delay: .byte FRUIT_ANIMATION_DELAY
animation_counter: .byte 0
} // fruit_animation

// ---------------------------------------------------------------------
wally_animation: {
  dec animation_delay
  bne done
  lda #7
  sta animation_delay
  ldx animation_counter
  cpx #4
  bne continue
  ldx #0
  stx animation_counter
  continue:
    clc
    txa
    adc WALLY.state
    tax
    lda animation_frames,x
    sta SPRITE_0_POINTER
    inc animation_counter
  done:
    rts

animation_delay: .byte 7
animation_counter: .byte 0
animation_frames:
  .byte $80, $81, $82, $83 // Idle
  .byte $84, $85, $86, $87 // Ladder
  .byte $88, $89, $8a, $8b // Left
  .byte $8c, $8d, $8e, $8f // Right
} // wally_animation

// ---------------------------------------------------------------------
rocks_animation: {
  dec animation_delay
  bne done
  lda #10
  sta animation_delay
  ldx animation_counter
  cpx #4
  bne continue
  ldx #0
  stx animation_counter
  continue:
    lda animation_frames,x
    sta SPRITE_1_POINTER
    sta SPRITE_2_POINTER
    inc animation_counter
  done:
    rts

animation_delay: .byte 10
animation_counter: .byte 0
animation_frames: .byte $90, $91, $92, $93
} // rocks_animation

// ---------------------------------------------------------------------
interceptor_animation: {
  .var delay = 5

  dec animation_delay
  bne done
  lda #delay
  sta animation_delay
  ldx animation_counter
  cpx #3
  bne continue
  ldx #0
  stx animation_counter
  continue:
    lda animation_frames,x
    sta SPRITE_4_POINTER
    inc animation_counter
  done:
    rts

animation_delay: .byte delay
animation_counter: .byte 0
animation_frames: .byte $95, $96, $97
} // interceptor_animation

// ---------------------------------------------------------------------
// Give an invisible rock a chance to become visible.
rock_1_visibility: {
  lda ROCKS.visible_1
  bne done
  // Else 1/64 chance to enable a rock
  jsr UTILS.random
  lsr
  lsr
  bne done
  // Reset rock y position and enable the sprite/make it visible
  lda #40
  sta SPRITE_1_Y
  lda SPRITES_ENABLE
  ora #%00000010
  sta SPRITES_ENABLE
  lda #1
  sta ROCKS.visible_1
  done:
} // rock_1_visibility

// ---------------------------------------------------------------------
// Give an invisible rock a chance to become visible.
rock_2_visibility: {
  lda ROCKS.visible_2
  bne done
  // Else 1/256 chance to enable a rock
  jsr UTILS.random
  bne done
  // Reset rock y position and enable the sprite/make it visible
  lda #40
  sta SPRITE_2_Y
  lda SPRITES_ENABLE
  ora #%00000100
  sta SPRITES_ENABLE
  lda #1
  sta ROCKS.visible_2
  done:
} // rock_2_visibility

// ---------------------------------------------------------------------
check_collision: {
  lda SPRITE_SPRITE_COLLISION
  tax
  and #%00000001 // Is Wally involved in a collision?
  beq no_collision

  txa
  and #%00010110 // A rock or the interceptor?
  beq done

  // Makes rocks and interceptor invisible
  lda #0
  sta ROCKS.visible_1
  sta ROCKS.visible_2
  sta SPRITE_1_Y
  sta SPRITE_2_Y
  lda SPRITES_X_9TH_BIT
  ora #%00010000
  sta SPRITES_X_9TH_BIT
  lda #100 // "Hide" interceptor in right border
  sta SPRITE_4_X


  // Remove a life symbol from screen
  lda #32 // space char
  ldy #0
  sta (LIVES_IN_VRAM),y
  inc LIVES_IN_VRAM // +2 to the location to
  inc LIVES_IN_VRAM // be ready for location

  // and Wally is loosing a life
  dec WALLY.lives
  beq done // Don't play life song if there is no more lives (no lives == game over)
  GamePlayLifeSong()

  no_collision:
  done:
  rts
} // check_collision

// ---------------------------------------------------------------------
display_score: {
  lda SCORE.score
  tax // Copy score in X (the two first digits)
  lsr // Right shift 4 times so we'll work with the high nibble
  lsr
  lsr
  lsr
  ora #%00110000 // Add $30, the '0' character
  sta VRAM + 34 + 40 * 1

  txa            // Get back the score in A
  and #%00001111 // Keep only the low nibble
  ora #%00110000 // Add $30
  sta VRAM + 35 + 40 * 1

  // Then once again with the last two digits
  lda SCORE.score + 1
  tax // Copy score in X (the two first digits)
  lsr // Right shift 4 times so we'll work with the high nibble
  lsr
  lsr
  lsr
  ora #%00110000 // Add $30, the '0' character
  sta VRAM + 36 + 40 * 1

  txa            // Get back the score in A
  and #%00001111 // Keep only the low nibble
  ora #%00110000 // Add $30
  sta VRAM + 37 + 40 * 1
  rts
} // display_score

// ---------------------------------------------------------------------
check_songs: {
  lda GAME.key_song_on
  beq life_song
  dec GAME.key_song_timer
  bne life_song
  lda #0
  sta GAME.key_song_on
  lda #music.startSong - 1
  jsr music.init
  jmp done

  life_song:
  lda GAME.life_song_on
  beq done
  dec GAME.life_song_timer
  bne done
  lda #0
  sta GAME.life_song_on
  lda #music.startSong - 1
  jsr music.init

  done:
  rts
}
