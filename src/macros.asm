// Branch if Less Than
.pseudocommand blt arg {
  bcc arg
}

// Branch if Greater or Equal
.pseudocommand bge arg {
  bcs arg
}

.macro GamePlayKeySong() {
  lda #music.startSong + 3
  jsr music.init
  lda #KEY_SONG_TIME
  sta GAME.key_song_timer
  sta GAME.key_song_on
}

.macro GamePlayLifeSong() {
  lda #music.startSong + 2
  jsr music.init
  lda #LIFE_SONG_TIME
  sta GAME.life_song_timer
  sta GAME.life_song_on
}

// Check if there is a ladder (any kind) at position LOCATION_PTR.
// Set the C flag if there is one, else clear the C flag.
.macro MapCheckForAnyLadder() {
  ldy #0
  // if char >= 73 and char < 79 then it's a ladder
  lda (LOCATION_PTR),y
  cmp #FIRST_LADDER_CHAR
  blt quit
  lda (LOCATION_PTR),y
  cmp #LAST_LADDER_CHAR + 1
  bge quit
  sec
  quit:
}

// Copy Wally vram_ptr to zero page.
.macro WallyUpdateLocationPointer() {
  lda WALLY.vram_ptr
  sta LOCATION_PTR
  lda WALLY.vram_ptr + 1
  sta LOCATION_PTR + 1
}

.macro WallyIdle() {
  lda WALLY.on_ladder
  bne done
  dec WALLY.idle_delay
  bne done
  lda #WALLY_IDLE_DELAY
  sta WALLY.idle_delay
  lda #WALLY_STATE_IDLE
  sta WALLY.state
  done:
}

.macro WallyWannaGoUp() {
  WallyWannaGo(UP)
  lda #WALLY_STATE_LADDER
  sta WALLY.state
}

.macro WallyWannaGoDown() {
  WallyWannaGo(DOWN)
  lda #WALLY_STATE_LADDER
  sta WALLY.state
}

.macro WallyWannaGoLeft() {
  WallyWannaGo(LEFT)
  lda #WALLY_STATE_LEFT
  sta WALLY.state
}

.macro WallyWannaGoRight() {
  WallyWannaGo(RIGHT)
  lda #WALLY_STATE_RIGHT
  sta WALLY.state
}

.macro WallyWannaGo(direction) {
  dec WALLY.move_delay
  bne done
  lda #WALLY_MOVE_DELAY
  sta WALLY.move_delay

  lda #direction
  sta WALLY.wanna_move
  done:
}

.macro Joystick_1_Up() {
  lda JOYSTICK_1
  and #%00000001
}

.macro Joystick_1_Down() {
  lda JOYSTICK_1
  and #%00000010
}

.macro Joystick_1_Left() {
  lda JOYSTICK_1
  and #%00000100
}

.macro Joystick_1_Right() {
  lda JOYSTICK_1
  and #%00001000
}

.macro Joystick_1_Fire() {
  lda JOYSTICK_1
  and #%00010000
}
