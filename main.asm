BasicUpstart2(start)

#import "6502lib/macros.asm"
#import "c64lib/macros.asm"
#import "src/constants.asm"
#import "src/macros.asm"
.var music = LoadSid("extra/wally.sid")

*=* "Main"
start:
  jsr init

intro_loop:
#import "src/intro/update.asm"
#import "src/intro/inputs.asm"
  jmp intro_loop

game_loop:
#import "src/update.asm"
#import "src/inputs.asm"
  jmp game_loop
  rts

/* #import "src/variables.asm" */
#import "src/init.asm"
#import "src/irqs.asm"
#import "src/joystick.asm"
#import "src/sprite.asm"
#import "src/wally.asm"
#import "src/game.asm"
#import "src/score.asm"
#import "src/rocks.asm"
#import "src/interceptor.asm"
#import "src/utils.asm"

*=$2000 "Sprites"
#import "src/sprite_set.asm"

*=$3000 "Character set"
#import "src/character_set.asm"

*=$4000 "Screen map"
#import "src/screen_map.asm"

// The sid file contains 5 songs.
// -1 Main theme
// 0  Intro theme
// 1  Win
// 2  Life lost
// 3  Key grabed
// 4  Game over
*=music.location "Music" // $5000
.fill music.size, music.getData(i)
