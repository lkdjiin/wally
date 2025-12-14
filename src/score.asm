SCORE: {

score: .byte $00, $00 // In BCD, so not the same order that usual.

reset: {
  lda #0
  sta score
  sta score + 1
  rts
}

add_1: {
  sed                 // Score must be computed in decimal mode
  lda SCORE.score + 1 // Two last digits first
  clc
  adc #$01            // Perform addition in BCD
  sta SCORE.score + 1
  lda SCORE.score     // Then two first digits
  adc #0              // Add the carry if any
  sta SCORE.score
  cld                 // Return to binary mode
  rts
} // add_1

add_15: {
  sed                 // Score must be computed in decimal mode
  lda SCORE.score + 1 // Two last digits first
  clc
  adc #$15            // Perform addition in BCD
  sta SCORE.score + 1
  lda SCORE.score     // Then two first digits
  adc #0              // Add the carry if any
  sta SCORE.score
  cld                 // Return to binary mode
  rts
} // add_15

add_50: {
  sed                 // Score must be computed in decimal mode
  lda SCORE.score + 1 // Two last digits first
  clc
  adc #$50            // Perform addition in BCD
  sta SCORE.score + 1
  lda SCORE.score     // Then two first digits
  adc #0              // Add the carry if any
  sta SCORE.score
  cld                 // Return to binary mode
  rts
} // add_50

} // SCORE
