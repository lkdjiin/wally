.const CHAR_LINE_LENGTH = 40
.const FRUIT_ANIMATION_DELAY = 25 // Number of frames between two different chars

.const FIRST_LADDER_CHAR = 73
.const LAST_LADDER_CHAR = 78

.const INTERCEPTOR_INITIAL_MOVE_DELAY = 45 // (byte) Speed of the interceptor, lower = faster
.const ROCK_INITIAL_MOVE_DELAY = 37 // (byte) Speed of a rock, lower = faster

.const WALLY_IDLE_DELAY = 100 // Delay between an action state and idle
.const WALLY_MOVE_DELAY = 35 // (byte) Speed of Wally, lower = faster

// Below this x coordinate, Wally will start to disappear from the screen.
// 24 is the first in-screen row for a sprite
.const WALLY_SCREEN_LIMIT_LEFT = 24

// Above this x coordinate, Wally will start to disappear from the screen.
.const WALLY_SCREEN_LIMIT_RIGHT = 72

.const WALLY_STATE_IDLE = 0
.const WALLY_STATE_LADDER = 4
.const WALLY_STATE_LEFT = 8
.const WALLY_STATE_RIGHT = 12

.const UP = 1
.const DOWN = 2
.const LEFT = 4
.const RIGHT = 8

.const KEY_SONG_TIME = 80
.const LIFE_SONG_TIME = 100

// Zero page -----------------------------------------------------------

// Will contain VRAM address of the first life symbol on the screen.
.const LIVES_IN_VRAM = $02 // This is a word, so $03 is also used.

// $04 is used by the sid player.

// Pointer in VRAM at the col,row where is the top-left corner of the
// Wally's sprite.
.const LOCATION_PTR = $22 // This is a word, so $23 is also used.
