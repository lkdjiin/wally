//----------------------------------------------------------------------
// FIXME There is too much confusion below between "init" and "reset".
init: {
  cld // Manual says it's not guaranted at power up.

  jsr WALLY.reset_lives
  jsr SCORE.reset
  jsr init_music
  jsr init_game
  jsr init_wally
  jsr init_character_set
  jsr init_intro_screen_map
  jsr init_sprite_set
  jsr init_irq

  rts
} // init

//----------------------------------------------------------------------
init_music: {
  lda #music.startSong // Intro song
  jsr music.init
  rts
} // init_music

//----------------------------------------------------------------------
init_game: {
  // Puts VRAM location of the first life symbol in zero page.
  .var first_life_on_screen = VRAM + 26 + 40 * 1
  lda #<first_life_on_screen
  sta LIVES_IN_VRAM
  lda #>first_life_on_screen
  sta LIVES_IN_VRAM + 1

  lda #1
  sta GAME.fruit + 2
  sta GAME.gold_key + 2
  sta GAME.purple_key + 2
  sta GAME.blue_key + 2
  sta GAME.cage_on

  lda #3
  sta GAME.keys_left

  rts
} // init_game

//----------------------------------------------------------------------
init_wally: {
  .var c = 19 // column
  .var r = 16 // row

  .var x = c*8+24 // column * (8 pixels wide) + (24 left of screen)
  .var y = r*8+50 // row * (8 pixels tall) + (50 top of screen)
  .var ptr = 1024 + c + 40 * r // $0400 + column + 40 * row

  lda #x
  sta WALLY.x

  lda #y
  sta WALLY.y

  lda #c
  sta WALLY.column

  lda #r
  sta WALLY.row

  lda #0
  sta WALLY.offset_column

  lda #0
  sta WALLY.offset_row

  lda #<ptr
  sta WALLY.vram_ptr
  lda #>ptr
  sta WALLY.vram_ptr + 1
  rts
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

  lda #BLACK
  sta BORDER

  lda #BLACK
  sta BACKGROUND

  lda #PURPLE
  sta COLOR

  rts
} // init_character_set

//----------------------------------------------------------------------
init_intro_screen_map: {
  // Code adapted from PETSCII Editor.

  /* lda #$00 // <=== game screen */
  lda #$d0 // <=== intro screen
  sta $fb  // LSB screen character data

  lda #$00
  sta $fd
  sta $f7

  lda #$47 // <=== intro screen
  /* lda #$40 // <=== game screen */
  sta $fc  // MSB screen character data

  lda #$04
  sta $fe

  lda #$b8 // <=== intro screen
  /* lda #$e8 // <=== game screen */
  sta $f9  // LSB screen color data
  lda #$4b // <=== intro screen
  /* lda #$43 // <=== game screen */
  sta $fa  // MSB screen color data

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
} // init_intro_screen_map

//----------------------------------------------------------------------
// TODO Factor init_game_screen_map & init_intro_screen_map
init_game_screen_map: {
  // Code adapted from PETSCII Editor.

  lda #$00 // <=== game screen
  sta $fb  // LSB screen character data

  lda #$00
  sta $fd
  sta $f7

  lda #$40 // <=== game screen
  sta $fc  // MSB screen character data

  lda #$04
  sta $fe

  lda #$e8 // <=== game screen
  sta $f9  // LSB screen color data
  lda #$43 // <=== game screen
  sta $fa  // MSB screen color data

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

  // Now we need to take into account the remaining number of lives of
  // Wally.
  // counter = 3
  // loop:
  // if counter == WALLY.lives then quit
  // remove a life from the screen
  // dec counter
  // goto loop
  ldy #0
  ldx #3
  loop:
    cpx WALLY.lives
    beq quit
    // Remove a life symbol from screen
    lda #32 // space char
    sta (LIVES_IN_VRAM),y
    inc LIVES_IN_VRAM // +2 to the location to
    inc LIVES_IN_VRAM // be ready for location
    dex
    jmp loop

  quit:
  rts
} // init_game_screen_map

// ---------------------------------------------------------------------
init_sprite_set: {
  // Sprite 0 : Wally
  // Sprite 1 : Rock
  // Sprite 2 : Rock
  // Sprite 7 : Cage
  // Sprite 4 : Interceptor

  lda #WHITE
  sta SPRITES_EXTRA_COLOR_1
  lda #LIGHT_GREEN
  sta SPRITES_EXTRA_COLOR_2
  lda #LIGHT_BLUE
  sta SPRITE_0_COLOR
  lda #ORANGE
  sta SPRITE_1_COLOR
  sta SPRITE_2_COLOR
  lda #BLUE
  sta SPRITE_4_COLOR
  lda #GRAY
  sta SPRITE_7_COLOR

  lda #32
  sta SPRITE_0_X
  lda #90
  sta SPRITE_0_Y

  lda #100
  sta SPRITE_1_X
  sta SPRITE_2_X
  lda #90
  sta SPRITE_1_Y
  sta SPRITE_2_Y

  lda #50
  sta SPRITE_4_X
  lda #216
  sta SPRITE_4_Y

  lda #100
  sta SPRITE_7_X
  lda #53
  sta SPRITE_7_Y

  // Init x coordinate high bits for all sprites
  lda #%00000000
  sta SPRITES_X_9TH_BIT

  lda #%00010111
  sta SPRITES_MULTICOLOR

  lda #$80
  sta SPRITE_0_POINTER

  lda #$90
  sta SPRITE_1_POINTER
  sta SPRITE_2_POINTER

  lda #$95
  sta SPRITE_4_POINTER

  lda #$94
  sta SPRITE_7_POINTER

  lda #%00000001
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
  lda #$fb
  sta RASTER_LINE // So now raster line $fb will generate an interrupt
  lda #<irq1
  sta INTERRUPT_SERVICE_ROUTINE_ADDRESS
  lda #>irq1
  sta INTERRUPT_SERVICE_ROUTINE_ADDRESS+1
  cli
  rts
} // init_irq
