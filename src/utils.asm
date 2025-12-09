UTILS: {

micrornd_state:
  .byte 0
  .byte 0
  .byte 0
  .byte 0

// Returns an 8 bit random number in A.
// See also https://inglorion.net/software/micrornd/
random: {
  lda micrornd_state + 1
  eor micrornd_state + 3
  sta micrornd_state + 1
  inc micrornd_state + 3

  lda micrornd_state + 1
  asl
  eor #$d5
  adc micrornd_state + 2
  sta micrornd_state + 1
  lda micrornd_state + 2
  adc #1
  sta micrornd_state + 2
  lda micrornd_state
  adc micrornd_state + 1
  sta micrornd_state
  rts
}

} // UTILS
