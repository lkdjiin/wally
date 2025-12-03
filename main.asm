BasicUpstart2(start)

#import "6502lib/macros.asm"
#import "c64lib/macros.asm"
/* #import "src/constants.asm" */

*=* "Main"
start:
  jsr init
game_loop:
  jsr update
  jsr render
  jsr inputs
  jmp game_loop
  rts

#import "src/init.asm"
/* #import "src/irqs.asm" */
#import "src/update.asm"
#import "src/render.asm"
#import "src/inputs.asm"
/* #import "src/variables.asm" */

*=$2000 "Sprites"
#import "src/sprite_set.asm"

*=$2800 "Screen map"
#import "src/screen_map.asm"

*=$3000 "Character set"
#import "src/character_set.asm"
