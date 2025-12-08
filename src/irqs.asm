// ---------------------------------------------------------------------
irq1: {
  PushAXY()
  dec INTERRUPT_STATUS // This is an illegible way to acknowledge the raster interrupt

  // *******************************************************************
  // Uncomment for a visual hint of the IRQ timing
  // *******************************************************************
  /* lda #YELLOW */
  /* sta BORDER */

  jsr gem_animation
  jsr wally_animation

  // *******************************************************************
  // Uncomment for a visual hint of the IRQ timing
  // *******************************************************************
  /* lda #LIGHT_RED */
  /* sta BORDER */

  PullYXA()
  jmp SYSTEM_IRQ_HANDLER
  rts
} // irq1

// ---------------------------------------------------------------------
gem_animation: {
  dec animation_delay
  bne done
  lda #GEM_ANIMATION_DELAY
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
animation_delay: .byte GEM_ANIMATION_DELAY
animation_counter: .byte 0
} // gem_animation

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
