//----------------------------------------------------------------------
init: {
  jsr init_character_set
  jsr init_screen_map
  jsr init_sprite_set
  jsr init_irq

  rts
} // init

//----------------------------------------------------------------------
init_character_set: {
  // Character set at $3000 and VRAM at $0400.
  lda #%00011100
  sta MEMORY_SETUP

  // Multicolor character mode on.
  lda #%11011000
  sta SCREEN_CONTROL_2

  // Set multicolor 1
  lda #LIGHT_GRAY
  sta EXTRA_COLOR_1

  // Set multicolor 2
  lda #RED
  sta EXTRA_COLOR_2

  lda #LIGHT_RED
  sta BORDER

  lda #BLACK
  sta COLOR_BACKGROUND // FIXME just BACKGROUND

  lda #PURPLE
  sta COLOR_CURRENT // FIXME just COLOR

  rts
} // init_character_set

//----------------------------------------------------------------------
init_screen_map: {
  // Code imported as is from PETSCII Editor.

	lda #$00
	sta $fb
	sta $fd
	sta $f7

	lda #$28
	sta $fc

	lda #$04
	sta $fe

	lda #$e8
	sta $f9
	lda #$2b
	sta $fa

	lda #$d8
	sta $f8

	ldx #$00
	ldy #$00
	lda ($fb),y
	sta ($fd),y
	lda ($f9),y
	sta ($f7),y
	iny
	bne *-9

	inc $fc
	inc $fe
	inc $fa
	inc $f8

	inx
	cpx #$04
	bne *-24

  rts
} // init_screen_map

// ---------------------------------------------------------------------
init_sprite_set: {
  lda #WHITE
  sta SPRITES_EXTRA_COLOR_1
  lda #LIGHT_GREEN
  sta SPRITES_EXTRA_COLOR_2
  lda #LIGHT_BLUE
  sta SPRITE_0_COLOR

	lda #180
  sta SPRITE_0_X
	lda #$B2
  sta SPRITE_0_Y

	/* ; X coordinate high bits */
	lda #$00
	sta $d010

	lda #$01
  sta SPRITES_MULTICOLOR

	lda #$80
  sta SPRITE_0_POINTER

	lda #$01
  sta SPRITES_ENABLE

  rts
} // init_sprite_set

// ---------------------------------------------------------------------
init_irq: {
  sei
  lda #%01111111                   // ??? Not clear why we
  sta INTERRUPT_CONTROL_AND_STATUS // ??? need this
  lda INTERRUPT_CONTROL // Enable raster interrupt
  ora #%00000001
  sta INTERRUPT_CONTROL
  lda SCREEN_CONTROL // Clear bit#8 of raster line interrupt
  and #%01111111
  sta SCREEN_CONTROL
  lda #255
  sta RASTER_LINE
  // So now raster line #255 will generate an interrupt
  lda #<irq1
  sta INTERRUPT_SERVICE_ROUTINE_ADDRESS
  lda #>irq1
  sta INTERRUPT_SERVICE_ROUTINE_ADDRESS+1
  cli
  rts
  rts
} // init_irq
