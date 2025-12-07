.const GEM_ANIMATION_DELAY = 25 // Number of frames between two different chars

.const WALLY_MOVE_DELAY = 60 // (byte) Speed of Wally, lower = faster

// Below this x coordinate, Wally will start to disappear from the screen.
// Explanation: 17 = 24 - 1 - 6
// 24 is the first in-screen row for a sprite
// - 1 to start to disappear
// - 6 becausse Wally's sprite has 6 blank rows on his left side
.const WALLY_SCREEN_LIMIT_LEFT = 17

// Above this x coordinate, Wally will start to disappear from the screen.
// Explanation: 71 = 64 + 1 + 6
// 64 is the last in-screen left coordinate for a sprite
// + 1 to start to disappear
// + 6 becausse Wally's sprite has 6 blank rows on his right side
.const WALLY_SCREEN_LIMIT_RIGHT = 71

.const UP = 1
.const DOWN = 2
.const LEFT = 4
.const RIGHT = 8

// Zero page -----------------------------------------------------------

// Pointer in VRAM at the col,row where is the top-left corner of the
// Wally's sprite.
.const LOCATION_PTR = $22 // This is a word, so $23 is also used.
