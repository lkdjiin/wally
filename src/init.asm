//----------------------------------------------------------------------
init: {
  jsr init_wally
  jsr init_character_set
  jsr init_screen_map
  jsr init_sprite_set
  jsr init_irq

  rts
} // init

//----------------------------------------------------------------------
init_wally: {
  // (column 14) * (8 pixels wide) + (24 left of screen)
  .var x = 14*8+24
  lda #x
  sta WALLY.x

  // (row 20) * (8 pixels tall) + (50 top of screen) + (3 offset because sprites
  // are only 21 pixels tall, not 24, that is, not really 3 chars)
  .var y = 20*8+50+3
  lda #y
  sta WALLY.y

  lda #14
  sta WALLY.column

  lda #20
  sta WALLY.column

  lda #0
  sta WALLY.offset_column

  lda #3
  sta WALLY.offset_row

  // $0400 + column + 40 * row
  .var ptr = 1024 + 14 + 40 * 20
  lda #<ptr
  sta WALLY.vram_ptr
  lda #>ptr
  sta WALLY.vram_ptr + 1
} // init_wally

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
  sta BACKGROUND

  lda #PURPLE
  sta COLOR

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

  lda #32
  sta SPRITE_0_X
  lda #90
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
