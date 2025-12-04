SPRITE: {

// FIXME get_column, get_row & convert_coord_px_to_char are kept because
// they are implemented. But they are not used yet.

// A - Sprite x position.
//
// Returns column corresponding to sprite top-left corner in A.
get_column: {
  // Normalise because the top left corner of the visible screen is 24,50.
  sec
  sbc #24
  jsr convert_coord_px_to_char
  rts
}

// A - Sprite y position.
//
// Returns row corresponding to sprite top-left corner in A.
get_row: {
  // Normalise because the top left corner of the visible screen is 24,50.
  sec
  sbc #50
  jsr convert_coord_px_to_char
  rts
}

// ---------------------------------------------------------------------
// Converts pixel coord into character coords.
//
// A - A pixel coordinate, either x or y.
//
// Returns A, the character coord.
convert_coord_px_to_char: {
  sta temp
  lda #%11111000 // Floor multiple of 8
  and temp
  lsr
  lsr
  lsr
  rts

  temp: .byte 0 // TODO Make a zero page location for that usage
}

} // SPRITE
