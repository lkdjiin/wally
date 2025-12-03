// ---------------------------------------------------------------------
irq1: {
  PushAXY()
  dec INTERRUPT_STATUS // This is an illegible way to acknowledge the raster interrupt
  jsr gem_animation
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
