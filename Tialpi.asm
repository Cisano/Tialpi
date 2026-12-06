;Copyright 2026 Cisano Carmelo
;
;This file is part of Tialpi!
;
;    Tialpi! is free software: you can redistribute it and/or modify
;    it under the terms of the GNU General Public License as published by
;    the Free Software Foundation, either version 3 of the License, or
;    (at your option) any later version.
;
;    Tialpi! is distributed in the hope that it will be useful,
;    but WITHOUT ANY WARRANTY; without even the implied warranty of
;    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;    GNU General Public License for more details.
;
;    You should have received a copy of the GNU General Public License
;    along with Tialpi!.  If not, see <http://www.gnu.org/licenses/>.

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	processor 6502
	include "vcs.h"
	include "macro.h"
    include "my_macro.h"
    include "joystick_macro.h"

NTSC = 1 ; PAL = 0

	IF NTSC
;NTSC COLORS
BLACK = $00
RED = $42
RED_LIGHT = $44
WHITE = $0E
GRAY_1 = $01
GREEN = $C4
YELLOW_4 = $16
YELLOW_7 = $1C
YELLOW_8 = $1E
VIOLET_CAP = $88
LIGHT_GREEN = $C8
DARK_GREEN = $CA
FIELD_GREEN = $CC
BROWN_YELLOW = $FE
COLOR_BRICKS = $F0
LIGHT_BLUE = $AE
COLOR_LOGO = $0E
BACKGROUND_LOGO = $C0

	ELSE
;PAL COLORS
BLACK = $00
RED = $42
RED_LIGHT = $44
WHITE = $0E
GREEN = $56
YELLOW_8 = $2E
VIOLET_CAP = $D6
LIGHT_GREEN = $58
DARK_GREEN = $58
FIELD_GREEN = $5A
BROWN_YELLOW = $2C
COLOR_BRICKS = $22
LIGHT_BLUE = $9C
COLOR_LOGO = $0E
BACKGROUND_LOGO = $C0
	ENDIF

TRUE =					#255
FALSE =					#0
COORD_X_MOUNTAIN_0 =	#48
COORD_X_MOUNTAIN_1 =	#49
COORD_Y_BEGIN =			#0 ;id array clay parabola
COORD_X_SHOOTER =		#76
COORD_X_SCORE =			#67
;COORD_X_LAUNCHER =		#120
;POSITION_LAUNCHER =	#146

;it use the position of the score and the offset by HMP0
COORD_X_VIEWFINDER_LEFT = #63+1+3 ;(1 empty pixel on left+3 for center viefinder)
COORD_X_VIEWFINDER_RIGHT = #95+1+3

INVISIBLE_VIEWFINDERS =	#80
VISIBLE_VIEWFINDERS =	#90

SCREEN_BEGIN_LEFT =		#11
SCREEN_BEGIN_RIGHT =	#151
SCREEN_END_RIGHT =		#157
SCREEN_END_LEFT =		#4
SPEED = #2
SPEED_TARGET_BONUS =	#1
Y_TAREGET_BONUS = 		#4
TOP_SCREEN_TARGET = 	#160

NUM_CLAY_FOR_ROUND =	#25
NUM_TOT_ROUND = 		#5
SIZE_TARGET_BONUS =		#8

;must be used in decimal mode
FULL_POINT =			$50 ;#50 right decimal
HALF_POINT =			$20 ;#20 right decimal
BONUS_TARGET_POINT = 	$05 ;500pt left decimal
;waiting values
WAIT_60FPS =			#60
WAIT_80FPS =			#80
WAIT_100FPS =			#100
WAIT_120FPS =			#120
MAX_DISTANCE = 			#255
TIMER_CLAY_MODE_A = 	#33
TIMER_PERFECT_SONG =	#200
SHOW_SELECT_A = 		#0
SHOW_SELECT_B = 		#4
SHOW_ROUND =			#8
SHOW_PERFECT = 			#12
;used by GameStuffs;;;;;;;;;;;;;;;;;;;
TITLE_SCREEN = 				#%00000000
GAME_SELECT = 				#%00000001
SET_MUSIC =					#%00000010
READY_TO_START = 			#%00000011
START_GAME = 				#%00000100
CHECK_ROUND_PERFECT = 		#%00000101
END_ROUND = 				#%00000110
GENERIC_WAITING_TIMER = 	#%00000111
CLAYS_AND_BONUS_TARGET =	#%00001000
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
ID_SFX_LAUNCH_CLAY = 	#0
ID_SFX_SHOOT = 			#1
ID_SFX_HIT =			#2
ID_INTRO_SONG_CH0 =		#3
ID_INTRO_SONG_CH1 =		#4
ID_PERFECT_SONG_CH0 =	#5
ID_PERFECT_SONG_CH1 =	#6
ID_SFX_GAMESELECT_CH0 = #7
ID_SFX_GAMESELECT_CH1 = #8
ID_FANFARE_CH0 =		#9
ID_FANFARE_CH1 =		#10
TIMER_START_GAME =		#250
TURN_OFF_AUDIO =		#255
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	SEG.U VARS
	ORG $80
;;;;;;;;;;;;;;; RAM ;;;;;;;;;;;;;;;;
TimerForAll ds 1
TimerExitClay ds 1
GameModeAorB ds 1
TempX ds 1
TempY ds 1
TempZ ds 1
Tmp ds 1
Temp ds 1
GameStuffs ds 1
NextGameStuffs ds 1
;*************************
;DON'T CHANGE THIS!!!
LeftDigitScore ds 1
ColorMessage ds 1 ;SOMETHING MUST BE HERE AMONG THE DIGIT SCORE!
RightDigitScore ds 1
;DON'T CHANGE THIS!!!
;*************************
;Pointers score
Pointer_One_Low ds 1
Pointer_One_Hi ds 1
Pointer_Three_Low ds 1
Pointer_Three_Hi ds 1
Pointer_Two_Low ds 1
Pointer_Two_Hi ds 1
Pointer_Four_Low ds 1
Pointer_Four_Hi ds 1
;*************************
;Pointers flying objects
Pointer_GRP1_Low ds 1
Pointer_GRP1_Hi ds 1
Pointer_M1_Low ds 1
Pointer_M1_Hi ds 1
Pointer_BALL_Low ds 1
Pointer_Ball_Hi ds 1
Pointer_ViewFinder_Left_Low ds 1
Pointer_ViewFinder_Left_Hi ds 1
Pointer_ViewFinder_Right_Low ds 1
Pointer_ViewFinder_Right_Hi ds 1
;*************************
Coord_X_GRP1 ds 1
Coord_X_M1 ds 1
Coord_X_Ball ds 1

PerfectRound ds 1
NumClayForRound ds 1
;*************************
;this var fix a bad bug in the game
;without this var, if you hit the
;penultimate clay and the last clay
;is not on the screen, it never comes
;on the screen and inm this case it is
;impossibile to have a perfect round
NrClayReallyDead ds 1
;*************************
MessageToShow ds 1
CurrentRound ds 1
BooleanFireButton ds 1
BooleanFireGun ds 1
BooleanDrawShoot ds 1
BooleanFieldWithTargetBonus ds 1

WidthParabolaGRP1 ds 1
WidthParabolaM1 ds 1
WidthParabolaBALL ds 1
BooleanParabolaGRP1 ds 1
BooleanParabolaM1 ds 1
BooleanParabolaBALL ds 1
DirectionGRP1 ds 1
DirectionM1 ds 1
DirectionBall ds 1
AliveGRP1 ds 1
AliveM1 ds 1
AliveBALL ds 1

IdSfx_CH0 ds 1
IdSfx_CH1 ds 1
TempoCH0 ds 1
TempoCH1 ds 1
CursorSound0 ds 1
CursorSound1 ds 1
SoundDataLow0 ds 1
SoundDataHi0 ds 1
SoundDataLow1 ds 1
SoundDataHi1 ds 1
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;
    SEG CODE
	org $f000
;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;SUBROUTINE
setPosition
    sec
	sta WSYNC
	bit 0
.DivideLoop
	sbc #15
	bcs .DivideLoop
	eor #7
	asl
	asl
	asl
	asl
	sta RESP0,y ;fix course position
    ;sta WSYNC
	sta HMP0,y
	rts
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;SUBROUTINE
setRoundPosition
    sec
	sta WSYNC
	bit 0
.DivideLoop2
	sbc #15
	bcs .DivideLoop2
	eor #7
	asl
	asl
	asl
	asl
	sta RESP0,y ;fix course position
    sta WSYNC
	sta HMP0,y
	rts
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;*********************************************
;Here start the game!
;it uses 76 cycles! to draw the line
;*********************************************
playfieldTime
;mirror - GRPX priority over PF - Ball size 4
	ldx #%00100001
;mirror - PF priority over GRPX - Ball size 4
    ldx #%00100101
	;sty Collisions ;zet to zero
	ldy #0
inGame
    stx CTRLPF
	lda (Pointer_BALL_Low),y
	sta ENABL ;here because VDELBL
	lda BackgroundColor,y
beginField
	sta WSYNC
	sta COLUBK
	lda (Pointer_GRP1_Low),y
	and #%11110000 ;to have the same size of BALL and M1
	sta GRP1
	lda (Pointer_M1_Low),y
	sta ENAM1
	lda (Pointer_ViewFinder_Left_Low),y ;Viewfinder,y
	sta GRP0
	lda (Pointer_ViewFinder_Right_Low),y ;Viewfinder,y
;*********************************************
;the ball must stay behind the GRP0 VieFinder
;mirror - GRPX priority over PF - Ball size 4
	ldx #%00100001
    stx CTRLPF
;mirror - PF priority over GRPX - Ball size 4
    ldx #%00100101
;*********************************************
	SLEEP #6 ;withouT CTRPF was 15
	sta GRP0
	iny
	cpy #80
	bne inGame ;use all 76 cycles
	;SLEEP #4 ;withouT CTRPF was 6
	jmp posLauncher
	;sta HMCLR ;uselss?
;*********************************************
;*********************************************
;*********************************************
;playfield with bonus target
;*********************************************
playfieldTimeBonusTarget
	ldx #6 ;sprite high
	ldy #0
beginFieldBonusTarget
	lda BackgroundColor,y
	sta WSYNC
	sta COLUBK
	cpy #Y_TAREGET_BONUS ;correlate with TOPO_SCREEN_TARGET
	bmi mirini
	lda Ufo,x
	sta GRP1
	lda ColorUfo,x
	sta COLUP1
;if data GRP1==0 then jump and no decrease X
;so next scanlines show empty GRP1=0
	beq mirini
	dex
mirini
	lda (Pointer_ViewFinder_Left_Low),y ;Viewfinder,y
	sta GRP0
	;lda (Pointer_ViewFinder_Right_Low),y ;Viewfinder,y
	SLEEP #16
	;sta GRP0
	iny
	cpy #80
	bne beginFieldBonusTarget
	ldx #%00100101
	jmp posLauncher
;*********************************************
;*********************************************
Start
	CLEAN_START

initializingMainVariables
    lda #0
	sta AUDV0
	sta AUDV1

	lda #$30 ;set border Playfield
	sta PF0
;*********************************************
;using align $100 for the ArrayClay
;high pointer are the same always
	lda #>ArrayClay
	sta Pointer_GRP1_Hi
	sta Pointer_M1_Hi
	sta Pointer_Ball_Hi
	lda #>ViewFinder
	sta Pointer_ViewFinder_Left_Hi
	sta Pointer_ViewFinder_Right_Hi
;*********************************************
	lda #BLACK
	sta COLUPF
;*********************************************
    lda #TITLE_SCREEN
    sta GameStuffs ;only once
	jsr initVariables

NextFrame
	VERTICAL_SYNC

verifyReset
	lsr SWCHB ;test Game Reset switch
	bcs setTimer ;reset?
	jmp Start

setTimer
    lda #44 ;37 lines x 76 cycles per lines = 2812 cycles / 64 = 43
    sta TIM64T

abosoluteTimer
;TimerForAll takes 4 seconds in 60hz to arrives at 0
	inc TimerForAll ;must always run

;;;;;;;;;;;;;;;;;;;;;;;;;
;flashing perfect message
	ldx #YELLOW_8
	lda MessageToShow
	cmp #SHOW_PERFECT
	bne giallo
	lda TimerForAll
	and #%00000110
	beq giallo
	tax
giallo
	stx ColorMessage
;;;;;;;;;;;;;;;;;;;;;;;;

;*********************************************
;*********************************************
;TITLE_SCREEN = 		#%00000000
;GAME_SELECT = 			#%00000001
;SET_MUSIC =			#%00000010
;READY_TO_START = 		#%00000011
;START_GAME = 			#%00000100
;CHECK_ROUND_PERFECT = 		#%00000101
;END_ROUND = 			#%00000110
core
	ldy GameStuffs
	lda TableJumpLow,y
	sta Pointer_One_Low
	lda TableJumpHi,y
	sta Pointer_One_Hi
	jmp (Pointer_One_Low)
;*********************************************
;*********************************************
;TITLE_SCREEN
titleScreen
;GameStuffs=0
;hide viewfinders
	lda #INVISIBLE_VIEWFINDERS ;#80 viewfinders invisible with title
	sta Pointer_ViewFinder_Left_Low
	sta Pointer_ViewFinder_Right_Low
	JOY_FROM_TITLE_TO_OPTIONS_MACRO
	jmp Loopa
;*********************************************
;*********************************************
;GAME_SELECT
gameSelect
	lda #1 ;set first round
	sta CurrentRound
;show game selected before to start and after the game over
	lda GameModeAorB ;value Game A=0 | Game B=4
	sta MessageToShow
;show viewfinders updating the pointers
	lda #VISIBLE_VIEWFINDERS ;#90 ;viewfinders visible in game
	sta Pointer_ViewFinder_Left_Low
	sta Pointer_ViewFinder_Right_Low
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;memorize old game option value
	lda GameModeAorB
	sta Tmp ;used to check after the macro is the value is changed
;GameStuffs=1
	JOY_SELECT_A_OR_B_MACRO ;select kind of game
;after joy compare if game option is changed
;after fire button in the macro the score is set to 0
	lda GameModeAorB
	cmp Tmp ;check if the value is changed
	beq jmpTo ;if the same then jump
;if changed then set sfx select option
	lda #ID_SFX_GAMESELECT_CH0
    sta IdSfx_CH0
	lda #ID_SFX_GAMESELECT_CH1
    sta IdSfx_CH1
jmpTo
	jmp Loopa
;*********************************************
;*********************************************
;SET_MUSIC
setMusic
;GameStuffs=2
;set fanfare after first round
	ldx #ID_FANFARE_CH0
	ldy #ID_FANFARE_CH1
;check which round
	lda CurrentRound
	cmp #1
	bne noFirstRound
;when set music, it starts
	ldx #ID_INTRO_SONG_CH0
	ldy #ID_INTRO_SONG_CH1
	;end set start jingle
noFirstRound
	stx IdSfx_CH0
	sty IdSfx_CH1

	lda #READY_TO_START
	sta GameStuffs
	;inc CurrentRound
	;set timer
	lda #TIMER_START_GAME
	sta TimerExitClay
	jmp Loopa
;*********************************************
;*********************************************
;READY_TO_START
readyToStart
;GameStuffs=3
	lda TimerExitClay ;let the music play
	beq preStartGame
	dec TimerExitClay ;wait music finish
	jmp Loopa
preStartGame
	lda #START_GAME ;4
	sta GameStuffs ;music is over then start game
	lda #0
	sta PerfectRound
	lda #NUM_CLAY_FOR_ROUND ;#25
	sta NumClayForRound
	sta NrClayReallyDead
	jmp Loopa
;*********************************************
;*********************************************
;START_GAME
startGame
;GameStuffs=4
	JOY_SHOOT_MACRO
	lda NrClayReallyDead
	bne jmpIfAlive ;not zero then continue game
;check if all clays are gone offscreen
	lda Pointer_GRP1_Low
	ora Pointer_M1_Low
	ora Pointer_BALL_Low
	beq pass ;then pass
jmpIfAlive
	jmp ifAliveMoveClayGRP1 ;if not, complete every clay parabola
pass
;round is over the check everything
	jsr resetClays ;only them
;prepare pause and next module
	lda #CHECK_ROUND_PERFECT
	sta NextGameStuffs
	lda #WAIT_80FPS
	sta TimerExitClay
	lda #GENERIC_WAITING_TIMER
	sta GameStuffs
	jmp Loopa
;*********************************************
;*********************************************
;veryfy if perfect round
;veryfy if bonus target is hit
;*********************************************
;CHECK_ROUND_PERFECT
checkRoundPerfect
;check if bonus with bonus target hit
	lda PerfectRound ;it can be 25+1
	cmp #NUM_CLAY_FOR_ROUND+1
	bne withNoBonusTarget
	jmp claysAndBonusTarget ;bonus target hit
;check if perfect round
withNoBonusTarget
	;lda PerfectRound
	cmp #NUM_CLAY_FOR_ROUND
	beq perfectRound
;;;;;;;;;;;;;;;;;;;;;;;;;
;no PRE perfect then exit
;;;;;;;;;;;;;;;;;;;;;;;;;
	lda #WAIT_60FPS
	sta TimerExitClay
	lda #GENERIC_WAITING_TIMER
	sta GameStuffs
	lda #END_ROUND
	sta NextGameStuffs
	jmp Loopa
perfectRound
;;;;;;;;;;;;;;;;;;;;;;;;;
;move bonus target
;;;;;;;;;;;;;;;;;;;;;;;;;
	lda #TRUE
	sta BooleanFieldWithTargetBonus ;for alternative draw field on screen (clay - no clay)
;set viewfinders on top of the screen
	lda #TOP_SCREEN_TARGET-2
	sta Pointer_ViewFinder_Left_Low
	sta Pointer_ViewFinder_Right_Low
;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;
	ldx #SPEED_TARGET_BONUS ;2fps
;;;;;;;;;;;;;;;;;;;;;;;;;
moveBonus
	lda Coord_X_GRP1
	cmp #SCREEN_END_LEFT
	beq noPerfectThenExit
	dec Coord_X_GRP1
	dex
	bpl moveBonus
	JOY_SHOOT_BONUS_MACRO
	jmp Loopa
;;;;;;;;;;;;;;;;;;;;;;;;;
;no perfect then exit
;;;;;;;;;;;;;;;;;;;;;;;;;
noPerfectThenExit
	lda #FALSE
	sta BooleanFieldWithTargetBonus ;for alternative draw field on screen (clay - no clay)
	lda #END_ROUND
	sta NextGameStuffs
	lda #WAIT_80FPS
	sta TimerExitClay
	lda #GENERIC_WAITING_TIMER
	sta GameStuffs
	jmp Loopa

;;;;;;;;;;;;;;;;;;;;;;;;;
;set perfect round stuffs
;all clays+bonus target
;;;;;;;;;;;;;;;;;;;;;;;;;
;CLAYS_AND_BONUS_TARGET
claysAndBonusTarget
;show message
	lda #SHOW_PERFECT
	sta MessageToShow
;set music for perfect round
	lda #ID_PERFECT_SONG_CH0
	sta IdSfx_CH0
	lda #ID_PERFECT_SONG_CH1
	sta IdSfx_CH1
;for alternative draw field on screen (clay - no clay)
	lda #FALSE
	sta BooleanFieldWithTargetBonus
;set false otherwhise after hit Ufo stay on
    lda #FALSE
    sta BooleanDrawShoot
;set Timer
	lda #TIMER_PERFECT_SONG
	sta TimerExitClay
;set next module
	lda #GENERIC_WAITING_TIMER
	sta GameStuffs
	lda #END_ROUND
	sta NextGameStuffs
	jmp Loopa
;*********************************************
;*********************************************
;END_ROUND
endRound
;after perfect message come back game message
	lda #SHOW_ROUND
	sta MessageToShow
	;show viewfinders updating the pointers
	lda #VISIBLE_VIEWFINDERS ;#90 ;viewfinders visible in game
	sta Pointer_ViewFinder_Left_Low
	sta Pointer_ViewFinder_Right_Low
;GameStuffs=5
	lda CurrentRound
	cmp #NUM_TOT_ROUND ;check if last round
	bne setPause ;set pause between rounds
;the game is over then restar from select menu
	lda #GAME_SELECT ;1
	sta GameStuffs
	jmp Loopa
setPause
	lda #TIMER_START_GAME
	sta TimerExitClay
	lda #SET_MUSIC ;#2
	sta GameStuffs
	inc CurrentRound
	jmp Loopa
;*********************************************
;generic waiting timer among the game modules
;parameters: timer value and next game module
;*********************************************
genericWaitingTimer
	lda TimerExitClay ;wait x seconds
	beq timerOver
	dec TimerExitClay
	jmp Loopa
timerOver
	lda NextGameStuffs
	sta GameStuffs
	jmp Loopa
;*********************************************
;move the clay in Y if it's moving on screen
;if Alive(X)==0 must wait comes Alive by Timer
;if not 0 then manageClay move it by its speed
;TempY is a parameter for the subroutine
;-when return update the pointer
;*********************************************
ifAliveMoveClayGRP1
	lda AliveGRP1 ;trigger
	beq ifAliveMoveClayM1 ;not alive then check another
aliveMoveClayGRP1
	ldx #0 ;GRP1
	lda Pointer_GRP1_Low
	sta TempY ;parameter for the subroutine
	jsr manageClayAlive
	lda TempY ;when return update the pointer
	sta Pointer_GRP1_Low
;*********************************************
ifAliveMoveClayM1
	lda AliveM1 ;trigger
	beq ifAliveMoveClayBALL ;not alive then check another
aliveMoveClayM1
	ldx #1 ;Missile1
	lda Pointer_M1_Low
	sta TempY ;parameter for the subroutine
	jsr manageClayAlive
	lda TempY ;when return update the pointer
	sta Pointer_M1_Low
;*********************************************
ifAliveMoveClayBALL
	lda AliveBALL ;trigger
	beq exitIfAlive ;not alive then exit
aliveMoveClayBALL
	ldx #2 ;Ball
	lda Pointer_BALL_Low
	sta TempY ;parameter for the subroutine
	jsr manageClayAlive
	lda TempY ;when return update the pointer
	sta Pointer_BALL_Low
exitIfAlive

;*********************************************
decTimer
	lda TimerExitClay
	beq setTypeOfTimer
	dec TimerExitClay
	jmp updateViewFinders
;********************************************
setTypeOfTimer
	lda GameModeAorB ;value Game A=0 | Game B=4
	bne randomTimer
;load timer by selected option
 	lda #TIMER_CLAY_MODE_A ;#33
	jmp storeTimerExitClay
randomTimer
;set timer pseudo renadom exit clay
	ldy TimerForAll
	lda Loopa,y
	and #%00111111
	ora #%00100000
storeTimerExitClay
	sta TimerExitClay
;check numbers of clay
	lda NrClayReallyDead ;NumClayForRound
	beq updateViewFinders
;********************************************
;Alive(X) is the trigger for create a new one
;-and for move it
;TempY is the parameter returns by subroutine
;********************************************
preManageClayGRP1
	lda AliveGRP1 ;trigger
	bne preManageClayM1
manageClayGRP1
	ldx #0 ;GRP1
	jsr nextElement
	lda TempY
	sta Pointer_GRP1_Low
;set sound
	;lda #ID_SFX_LAUNCH_CLAY
	;sta IdSfx_CH0
	;dec NumClayForRound
	jmp updateViewFinders

preManageClayM1
	lda AliveM1 ;trigger
	bne preManageClayBALL
manageClayM1
	ldx #1 ;Missile1
	jsr nextElement
	lda TempY
	sta Pointer_M1_Low
;set sound
	;lda #ID_SFX_LAUNCH_CLAY
	;sta IdSfx_CH0
	;dec NumClayForRound
	jmp updateViewFinders

preManageClayBALL
	lda AliveBALL ;trigger
	bne updateViewFinders
manageClayBALL
	ldx #2 ;BALL
	jsr nextElement
	lda TempY
	sta Pointer_BALL_Low
;set sound
	;lda #ID_SFX_LAUNCH_CLAY
	;sta IdSfx_CH0
	;dec NumClayForRound
;********************************************
updateViewFinders
;********************************************
;check every clay to find the distance from
;left viewfinder
;********************************************
checkGRP1
	lda Coord_X_GRP1
	sta Tmp
	ldx DirectionGRP1
	jsr findDistanceFromLeftVF
	sta TempX
checkM1
	lda Coord_X_M1
	sta Tmp
	ldx DirectionM1
	jsr findDistanceFromLeftVF
	sta TempY
checkBall
	lda Coord_X_Ball
	sta Tmp
	ldx DirectionBall
	jsr findDistanceFromLeftVF
	sta TempZ
;********************************************
;find the nearest and set the same pointer
;to the left viewfinder
;********************************************
;impossible case but for to be sure
;all the clays are set on MAX DISTANCE
;then exit
	lda TempX
	and TempY
	and TempZ
	cmp #MAX_DISTANCE
	beq exitFindNearestLeft
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	jsr findNearest
	;AC has already one value
	cmp #4 ;some pixel over the bottom
	bmi exitFindNearestLeft ;no update pointers
	clc
	adc #86; offset
	sta Pointer_ViewFinder_Left_Low ;set the pointer
exitFindNearestLeft
;********************************************
;check every clay to find the distance from
;right viewfinder
;********************************************
	lda Coord_X_GRP1
	sta Tmp
	ldx DirectionGRP1
	jsr findDistanceFromRightVF
	sta TempX

	lda Coord_X_M1
	sta Tmp
	ldx DirectionM1
	jsr findDistanceFromRightVF
	sta TempY

	lda Coord_X_Ball
	sta Tmp
	ldx DirectionBall
	jsr findDistanceFromRightVF
	sta TempZ
;********************************************
;find the nearest and set the same pointer
;to the right viewfinder
;********************************************
;impossible case but for to be sure
;all the clays are set on MAX DISTANCE
;then exit
	lda TempX
	and TempY
	and TempZ
	cmp #MAX_DISTANCE
	beq exitFindNearestRight
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	jsr findNearest
	;AC has already one value
	cmp #4 ;some pixel over the bottom
	bmi exitFindNearestRight ;no update pointers
	clc
	adc #86; offset
	sta Pointer_ViewFinder_Right_Low
exitFindNearestRight

;KERNEL VIDEO
Loopa
    lda INTIM
    bne Loopa

	;Disable VBLANK
	lda #0
    sta VBLANK
;*********************************************
;Draw the 192 scanlines
;Block for Draw sky
;Set position part of the mountains
;Set colors part of the mountains
;Set future shift for part of the mountains
;Set Timer
;*********************************************
    lda #85		;85 * 8 = 680 cycles
    sta TIM8T	;set timer
drawSky
	sta WSYNC
	lda #LIGHT_BLUE
	sta COLUBK
;setPosition side mountains
	lda #6		;3 copies medium
	sta NUSIZ0
	sta NUSIZ1
	lda #COORD_X_MOUNTAIN_0
	ldy #0		;GRP0
	jsr setPosition
	lda #COORD_X_MOUNTAIN_1
	ldy #1 		;GRP1
	jsr setPosition
	sta WSYNC
	sta HMOVE
;set colors part of mountains
	lda #LIGHT_GREEN
	sta COLUP0
	lda #GREEN
	sta COLUP1
;clear motion registers
	sta WSYNC
	sta HMCLR
;set shift
	lda #%00010000
	sta HMP0
	lda #%11110000
	sta HMP1
waitTimer8
	lda INTIM
    bne waitTimer8
;*********************************************
;*********************************************
	ldx #19
	ldy #0
drawMountains
	sta WSYNC
	sta HMOVE
	lda #GREEN
	sta COLUPF
	lda MountainB,x
	sta GRP0
	lda MountainA,x
	sta GRP1

	lda MountainsPF,y
	sta PF1
	iny
	lda MountainsPF,y
	sta PF2
	iny
	lda #BLACK
	SLEEP #22
	sta COLUPF
	dex
	bpl drawMountains

;from mountains to field
	sta WSYNC
	;sta HMCLR
	lda #0
	sta PF1
	sta PF2
	sta GRP0
	sta GRP1
	lda #GREEN
	sta COLUBK
;*********************************************
;mirror - PF priority over GRPX - Ball size 4
    lda #%00100101
    sta CTRLPF
;*********************************************
restOfMountains
	;sta WSYNC
	lda GameStuffs ;#0 means title screen
	bne drawScore
	jsr drawLogo
	lda #0
	sta VDELP0
	sta VDELP1
	jmp positioning
;*********************************************
;Draw the score and messages
;*********************************************
drawScore
	sta WSYNC
	DRAW_SCORE_MACRO
	DRAW_MESSAGE
;*********************************************
;Positioning the clays
;*********************************************
positioning
	sta WSYNC
	lda #%01000000
	sta HMP0 ;position viewfinder

	ldy #4 ;BALL
	lda Coord_X_Ball
	clc
	adc #1 ;fix TIA quirk hardware
	jsr setRoundPosition
	ldy #3 ;Missile1
	lda Coord_X_M1
	clc
	adc #1 ;fix TIA quirk hardware
	jsr setRoundPosition
	ldy #1 ;GRP1
	lda Coord_X_GRP1
	jsr setRoundPosition

	sta WSYNC
	sta HMOVE
	lda #1
	sta VDELBL
	lda #%00100000
	sta NUSIZ1 ;single copy - missile 4 bit wide
	lda #%00000010
	sta NUSIZ0 ;2 copies for videwfinder
	lda #RED
	sta COLUP0
	lda #WHITE
	sta COLUP1
;*******************************
;*******************************
	lda BooleanFieldWithTargetBonus
	beq noBouns
	;both jump come back to posLaucher
goBonus
	jmp playfieldTimeBonusTarget
noBouns
;stay at the begin for the align
;because it uses 76 cycles
	jmp playfieldTime
;*******************************
;*******************************
posLauncher
	stx CTRLPF
	lda #%10110000
	sta RESP0 ;position launcer
;fine position launcher
	sta HMP0
;*******************************
;hide all
	lda #0
	sta WSYNC
	sta HMOVE
	sta ENABL
	sta GRP1
	sta ENAM1
	sta GRP0
	
	lda #$F0
	sta PF0
	sta Tmp
;*******************************
	;lda #WHITE
	;sta COLUP0
	lda #%00000111 ;quad size player
	sta NUSIZ0
	ldx #11
drawLauncher
	lda Launcher,x
	sta WSYNC
	sta GRP0

	lsr Tmp
	lda Tmp
	ora #$30
	sta PF0

	lda ColorLauncher,x
	sta COLUP0
	dex
	;sta HMCLR
	bpl drawLauncher

;*******************************
;if launcher is made by another way, delete these
;it resets quad size GRP0
	ldy #0 ;1 player
	sty NUSIZ0
;end delete these
	;ldy #0
	lda #COORD_X_SHOOTER
	jsr setPosition
	ldy #1
	lda #COORD_X_SHOOTER+8
	jsr setPosition

	sta WSYNC
	sta HMOVE
;*********************************************
;mirror - GRPX priority over PF - Ball size 4
	lda #%00100001
    sta CTRLPF
;*********************************************
	ldy #2
showFireRed
	sta WSYNC
	sta HMCLR
	lda #$C0
	and BooleanDrawShoot
	sta GRP1
	lda #RED_LIGHT
	sta COLUP1
	dey
	bpl showFireRed
showFireYellow
	sta WSYNC
	lda #$D0
	and BooleanDrawShoot
	sta GRP1
	lda #$02
	and BooleanDrawShoot
	sta GRP0
	lda #YELLOW_8
	sta COLUP1
	sta COLUP0
;*********************************************
	ldy #31
drawShooter
	sta WSYNC
	sta HMOVE
	lda ColorBackShooter,y
	sta COLUPF
	lda ShooterA,y
	sta GRP0
	lda ShooterB,y
	sta GRP1
	lda ColorShooterA,y
	sta COLUP0
	lda ColorShooterB,y
	sta COLUP1
	lda #$80
	sta PF2
	lda #BLACK
	SLEEP #4
	dex
	sta COLUPF
	dey
	bpl drawShooter

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; 
; Reenable VBLANK for bottom (and top of next frame)
LVOver
	sta WSYNC
	lda #2
	sta VBLANK

	lda #0
    sta GRP0
    sta GRP1
	sta ENAM1
	sta PF2
	sta ENABL
	sta COLUBK
    sta VDELP0
    sta VDELP1

	lda #36 ;29 lines x 76 cycles per line = 2204 cycles / 64 = 34
	sta TIM64T

soundEffect
	PLAY_SOUND_MACRO

LoopaOverscan
	lda INTIM
	bne LoopaOverscan

	jmp NextFrame
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;SUBROUTINE
drawLogo
	lda #0
	sta GRP0
	sta GRP1
	ldy #2
deltaFrameUp
	sta WSYNC
	dey
	bne deltaFrameUp

	lda #3
	sta NUSIZ0
	sta NUSIZ1	; both players have 3 copies
	;lda #1
	sta VDELP0
	sta VDELP1
	lda #59
	ldy #0
	jsr setPosition ;position GRP0

	lda #67
	ldy #1
	jsr setPosition ;position GRP1

	sta WSYNC
	sta HMOVE

	lda #14 ;logo dimension
	sta TempX

	lda #COLOR_LOGO
	sta COLUP0
	sta COLUP1

.drawLoopLogo
	ldy TempX ;counts backwards
	lda logo_5,y ;6th
	sta TempY

	sta WSYNC
	SLEEP #8
	lda logo_0,y ;1st
	sta GRP0
	lda logo_1,y ;2nd
	sta GRP1
	lda logo_2,y ;3rd
	sta GRP0
	lda logo_4,y ;5th
	tax
	lda logo_3,y ;4th
	ldy TempY
	sta GRP1 ;4th
	stx GRP0 ;5th
	sty GRP1 ;6th
	sta GRP0
	dec TempX ;go to next line

	bpl .drawLoopLogo ;repeat until < 0

	rts
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;SUBROUTINE called by PLAY_SOUND_MACRO
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
SoundEffectCH0
	ldy CursorSound0
	;last 3 datas must be zero, so all the sounds stop
	lda (SoundDataLow0),y
	sta AUDC0
	iny
	lda (SoundDataLow0),y
	sta AUDF0
	iny
	lda (SoundDataLow0),y
	sta TempoCH0
	beq .endSoundCH0
	iny
	sty CursorSound0
.endSoundCH0
	rts
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;SUBROUTINE called by PLAY_SOUND_MACRO
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
SoundEffectCH1
	ldy CursorSound1
	;last 3 datas must be zero, so all the sounds stop
	lda (SoundDataLow1),y
	sta AUDC1
	iny
	lda (SoundDataLow1),y
	sta AUDF1
	iny
	lda (SoundDataLow1),y
	sta TempoCH1
	beq .endSoundCH1
	iny
	sty CursorSound1
.endSoundCH1
	rts
;********************************************
;SUBROUTINE
;find the clay closest to the left sight
;get always an absolute value, no negative
;checking if the operation can give neg numb
;Tmp has coord X of clay - GRP1 M1 BALL
;reg X has the direction
;********************************************
findDistanceFromLeftVF
;x has the direction
	bmi negValue ;#FF is direction right to Left
;direction left to right
	cmp #COORD_X_VIEWFINDER_LEFT+4
	beq beyondLVF
	bcs beyondLVF
	jmp checkValueForLVF
;no more in a possibile target
beyondLVF
	lda #MAX_DISTANCE ;big value becomes last in the sort
	rts
;direction right to left
negValue
	cmp #COORD_X_VIEWFINDER_LEFT-7
	beq beyondLVF
	bcc beyondLVF

checkValueForLVF
	cmp #COORD_X_VIEWFINDER_LEFT
	bcc SecondMaximumLeft
	sec
	sbc #COORD_X_VIEWFINDER_LEFT
	rts ;jmp endFindDistanceFromLeftVF
SecondMaximumLeft
	lda #COORD_X_VIEWFINDER_LEFT
	sec
	sbc Tmp
endFindDistanceFromLeftVF
	rts
;********************************************
;SUBROUTINE
;find the clay closest to the right sight
;get always an absolute value, no negative
;checking if the operation can give neg numb
;Tmp has coord X of clay - GRP1 M1 BALL
;reg X has the direction
;********************************************
findDistanceFromRightVF
	;ldx has the direction
	bmi negValueR ;#FF is direction right to Left
	;direction left to right
	cmp #COORD_X_VIEWFINDER_RIGHT+4
	beq beyondRVF
	bcs beyondRVF
	jmp checkValueForRVF
beyondRVF
	lda #MAX_DISTANCE ;big value becomes last in the sort
	rts
	;direction right to left
negValueR
	cmp #COORD_X_VIEWFINDER_RIGHT-7
	beq beyondRVF
	bcc beyondRVF

checkValueForRVF
	cmp #COORD_X_VIEWFINDER_RIGHT
	bcc SecondMaximumRight
	sec
	sbc #COORD_X_VIEWFINDER_RIGHT
	rts ;jmp endFindDistanceFromRightVF
SecondMaximumRight
	lda #COORD_X_VIEWFINDER_RIGHT
	sec
	sbc Tmp
endFindDistanceFromRightVF
	rts
;********************************************
;SUBROUTINE
;update viewfinder pointer with nearest clay
;;check if is out of rante VF by MAX_DISTANCE
;********************************************
findNearest
;check if is out of rante VF
pippoX
	ldx TempX ;N1
	cpx #MAX_DISTANCE
	beq pippoY

    lda Pointer_GRP1_Low
	ldx TempX ;N1
    cpx TempY ;N2
    bcc N1Minus; N1 < N2
pippoY
;check if is out of rante VF
	ldx TempY
	cpx #MAX_DISTANCE
	beq pippoZ

	lda Pointer_M1_Low
    ldx TempY ; min = N2
    cpx TempZ ;N3
    bcc endCompare ; min < N3
pippoZ
;check if is out of rante VF
	ldx TempZ
	cpx #MAX_DISTANCE
	beq endCompare

	lda Pointer_BALL_Low
	jmp endCompare

N1Minus
    cpx TempZ ;N3
    bcc endCompare ; min < N3
	lda Pointer_BALL_Low
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;old sort with a problem. if 2 clays
;was set on MAX_DISTANCE the VF follows
;one of them going up
;;find the nearest
;    lda Pointer_GRP1_Low
;	ldx TempX ;N1
;    cpx TempY ;N2
;    bcc N1Minus; N1 < N2
;	lda Pointer_M1_Low
;    ldx TempY ; min = N2
;N1Minus
;    cpx TempZ ;N3
;    bcc endCompare ; min < N3
;	lda Pointer_BALL_Low
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
endCompare
	rts
;*********************************************
;SUBROUTINE
;Called by Joystich Macro
;X is a parameter
;check if the clay is hit
;update the score
;if clay hit check direction and
;-set coordinate on border screen
;-next check on coordinate reset the clay
;*********************************************
checkHitAndUpdateScore
	;AC=#COORD_X_VIEWFINDER_X ;from the caller
	cmp Coord_X_GRP1,x
	bne rtn
	clc
	lda RightDigitScore
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;decimal mode for the score
	sed
	adc Tmp ;right decimal score
	sta RightDigitScore
	lda Temp ;left decimal score
	adc LeftDigitScore
	sta LeftDigitScore
	cld
;end decimal mode
;;;;;;;;;;;;;;;;;;;;;;;;;;;
	lda #SCREEN_END_RIGHT
	ldy DirectionGRP1,x
	bpl storeValue
	lda #SCREEN_END_LEFT
storeValue
	sta Coord_X_GRP1,x ;next check not alive anymore
;overwrite id sound
	lda #ID_SFX_HIT
    sta IdSfx_CH1
;increase counter for check perfect round
	inc PerfectRound
rtn
	rts
;*********************************************
;SUBROUTINE
;manage movement and parabola
;of clays x=0|GRP1 - x=1|M1 - x=2|BALL
;check if arrived in one of the edge
;-if arrived reset the clay in X and Y
;move direction #1 or -1(#255)
;update parabola
;-if touch down the reset it
;*********************************************
manageClayAlive
;*****************************
;update the clay in X
;*****************************
	ldy #SPEED ;speed
veryfyPosition
;select which side to check
	lda DirectionGRP1,x
	bmi checkLeft ;jump if #255=-1
checkRight
	lda Coord_X_GRP1,x
	cmp #SCREEN_END_RIGHT ;check if arrived
	bne operation
;if 0 is arrived then RESET position in X and Y
	jmp resetPositionClay
checkLeft
	lda Coord_X_GRP1,x
	cmp #SCREEN_END_LEFT ;check if arrived
	bne operation
;if 0 is arrived then RESET position in X and Y
resetPositionClay
	lda #SCREEN_BEGIN_RIGHT+4 ;+4 to have offscreen at the begin and when generate new clay
	sta Coord_X_GRP1,x
	lda #FALSE
	sta AliveGRP1,x
	lda #COORD_Y_BEGIN
	sta TempY ;Pointer_GRP1_Low,x not possible use it but means that

;important!!!! counter for really dead clay
	lda NrClayReallyDead
	beq comeBack
	dec NrClayReallyDead
comeBack
	rts ;after reset clay exit
;*****************************
;move the clay in X
operation
	;lda Coord_X_GRP1,x
	clc
	adc DirectionGRP1,x ;#1 or if 255=-1
	sta Coord_X_GRP1,x
;*****************************
	dey
	bne veryfyPosition
;*****************************
;end update the clay in X
;*****************************
;*****************************
;*********************************************
;move the clay updating parabola after 2*X
;if touch down reset the clay
;*********************************************
moveIT
	ldy WidthParabolaGRP1,x
	lda BooleanParabolaGRP1,x ;TRUE or FALSE only with high parabolas
	bne prePostInc ;FALSE always for low parabolas
;high parabola can randomly
;with BooleanParabolaXX to have a linear trajector
	lda TimerForAll
	and #%00000001 ;alternate frames for parabola
	beq exitFromMoveIt
prePostInc
	inc WidthParabolaGRP1,x
postInc
	lda ParabolaY,y ;load value from the table
	clc
	adc TempY ;update pointer
	sta TempY ;save Pointer_X_Low at return
;if touch down
	bne exitFromMoveIt
	jmp resetPositionClay
exitFromMoveIt
	rts
;*********************************************
;*********************************************
;SUBROUTINE find next random element
;two kind of trajectory with two possible type
;of parabola for the highest parabolas
;X is setted by manageClay subroutine :)
;*********************************************
nextElement
;if all clay instnzied then no more another
	lda NumClayForRound
	bne continueNextElement
;necessary because nextElement is called even
;there is the last clay on screen and TempY
;become dirty and not permits to pass the round
	lda #COORD_Y_BEGIN
	sta TempY; Pointer_X_Low
	rts

continueNextElement
	ldy TimerForAll
	lda inGame,y ;seed ... must start somewhere ;)
 ;get random value
    bcc notEor
	eor Loopa,y
	;eor $80,y
notEor
	and #%00001111 ;#0 - #31 mask for the object
	sta WidthParabolaGRP1,x
	;lda WidthParabolaGRP1,x; already in AC
	cmp #%00000011
	bcs false
alternate
;alternate boolean for change type of trajectory
	lda Loopa,y
	and #%00000001 ;set TRUE or FALSE
	;lda #TRUE
	jmp true
false
	lda #FALSE ;set FALSE surely
true
	sta BooleanParabolaGRP1,x
setDirection
	lda Loopa,y
	and #%00000100
	lsr
	lsr ;it can be +1
	bne storeDirection ;if not 0
	lda #TRUE ;then set -1
storeDirection
	sta DirectionGRP1,x
resetPosition
;set start position
	lda #SCREEN_BEGIN_LEFT ;pre load
	ldy DirectionGRP1,x ;check where to position the clay
	bpl storeCoord ;if positive pos the clay on the left
	lda #SCREEN_BEGIN_RIGHT
storeCoord
	sta Coord_X_GRP1,x
setBegin
	lda #TRUE
	sta AliveGRP1,x
	lda #COORD_Y_BEGIN
	sta TempY; Pointer_X_Low
	lda #ID_SFX_LAUNCH_CLAY
	sta IdSfx_CH0
	dec NumClayForRound
exitNextElement
	rts
;*********************************************
;*********************************************
;SUBROUTINE draw score and messages
;*********************************************
drawThem
    ldy #6
.drawScore
    sta WSYNC
    sta HMOVE
    lda (Pointer_Four_Low),y
    tax
    lda (Pointer_Three_Low),y
    sta TempX
    lda (Pointer_One_Low),y
    sta GRP0
    lda (Pointer_Two_Low),y
    sta GRP1
    lda TempX
    SLEEP #6
    sta GRP0 
    stx GRP1
    sta HMCLR
    dey
    bpl .drawScore
    lda #0
    sta GRP0
    sta GRP1
	rts
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;SUBROUTINE init variables
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
initVariables
	lda #6
	sta AUDV0
	sta AUDV1
    lda #255
	sta IdSfx_CH0
	sta IdSfx_CH1

	lda #FALSE
	sta BooleanFieldWithTargetBonus

;random every roun and the begin
resetClays
	ldx #0
	jsr resetPositionClay
	ldx #1
	jsr resetPositionClay
	ldx #2
	jsr resetPositionClay

	lda #FALSE
	sta AliveGRP1
	sta Pointer_GRP1_Low
	sta AliveM1
	sta Pointer_M1_Low
	sta AliveBALL
	sta Pointer_BALL_Low

    rts
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

TablePointerNumbersLow
	.byte <Number0, <Number1, <Number2, <Number3, <Number4, <Number5, <Number6, <Number7, <Number8, <Number9
TablePointerNumbersHi
	.byte >Number0, >Number1, >Number2, >Number3, >Number4, >Number5, >Number6, >Number7, >Number8, >Number9

;SHOW_SELECT_A = 		#0
;SHOW_SELECT_B = 		#4
;SHOW_ROUND =			#8
;SHOW_PERFECT = 		#12
TableMessagesLow
	.byte <Timer, <ArrowLeft, <Empty, <RandomTimer
	.byte <Timer, <Empty, <ArrowRight, <RandomTimer
	.byte <Text_Round0, <Text_Round1, <Text_Round2, <Empty
	.byte <Perfect0, <Perfect1, <Perfect2, <Perfect3

TableMessagesHi
	.byte >Timer, >ArrowLeft, >Empty, >RandomTimer
	.byte >Timer, >Empty, >ArrowRight, >RandomTimer
	.byte >Text_Round0, >Text_Round1, >Text_Round2, >Empty
	.byte >Perfect0, >Perfect1, >Perfect2, >Perfect3

TableJumpLow
	.byte <titleScreen, <gameSelect, <setMusic, <readyToStart, <startGame, <checkRoundPerfect
	.byte <endRound, <genericWaitingTimer, <claysAndBonusTarget
TableJumpHi
	.byte >titleScreen, >gameSelect, >setMusic, >readyToStart, >startGame, >checkRoundPerfect
	.byte >endRound, >genericWaitingTimer, >claysAndBonusTarget

TableSfxLow
	.byte <launchClay, <shoot, <hit, <introSongCH0, <introSongCH1, <perfectCH0, <perfectCH1
	.byte <selectSfxCH0, <seslectSfxCH1, <fanfareCH0, <fanfareCH1
TableSfxHi
	.byte >launchClay, >shoot, >hit, >introSongCH0, >introSongCH1, >perfectCH0, >perfectCH1
	.byte >selectSfxCH0, >seslectSfxCH1, >fanfareCH0, >fanfareCH1

ParabolaY
	.byte 4,4,4,4,4,4,4
	.byte 3,3,3,3,3,3,3,3
	.byte 2,2,2,2,2,2
	.byte 1,1,1,1,1,1,1,1,1
	.byte 0,0,0,0
	.byte -1,-1,-1,-1,-1,-1,-1,-1,-1
	.byte -2,-2,-2,-2,-2,-2
	.byte -3,-3,-3,-3,-3,-3,-3,-3
	.byte -4,-4,-4,-4,-4,-4,-4
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;SOUND EFFECTS
launchClay
	.byte $0c,$0b,$02, $06,$17,$01, $0c,$0b,$02, $06,$17,$01, $0c,$0b,$02, $06,$17,$01
	.byte $04,$17,$02, $06,$0f,$01, $04,$17,$02
	.byte $00,$00,$00
shoot
	.byte $08,$06,$02, $08,$1e,$05, $08,$1f,$03
	.byte $00,$00,$00
hit
	.byte $08,$06,$02, $04, $04, $02, $08,$1e,$05, $04, $04, $02, $08,$1f,$03
	.byte $00,$00,$00
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
introSongCH0
    .byte $0C, $11, $1B
    .byte $00, $00, $0B
;**********************
    .byte $0C, $17, $09
    .byte $0C, $11, $09
    .byte $0C, $13, $09
    .byte $0C, $14, $09
    .byte $0C, $17, $09
    .byte $0C, $14, $09
    .byte $0C, $17, $09
    .byte $0C, $1A, $09
    .byte $0C, $17, $09
;**********************
    .byte $00, $00, $0C
;**********************
    .byte $0C, $0F, $09
    .byte $00, $00, $01
    .byte $0C, $0F, $1E
;**********************
    .byte $00, $00, $1E
beepStartCH0
    .byte $04, $12, $30
    .byte $00, $00, $00 ;stop the intro song

introSongCH1
    .byte $04, $1A, $0B
    .byte $00, $00, $01
    .byte $04, $1A, $05
    .byte $00, $00, $01
    .byte $04, $1A, $05
    .byte $00, $00, $01
    .byte $04, $1A, $0E
;**********************
    .byte $0C, $0B, $09
    .byte $04, $1A, $09
    .byte $04, $1D, $09
    .byte $04, $1F, $09
    .byte $0C, $0B, $09
    .byte $04, $1F, $09
    .byte $0C, $0B, $09
	.byte $00, $00, $01
    .byte $0C, $1A, $08 ;.byte $0C, $1A, $09
    .byte $0C, $0B, $09
;**********************
    .byte $00, $00, $0C
;**********************
    .byte $04, $17, $09
    .byte $00, $00, $01
    .byte $04, $17, $1E
;**********************
    .byte $00, $00, $1E
beepStartCH1
	.byte $04, $18, $30
	.byte $00, $00, $00 ;stop the intro song
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
perfectCH0
	.byte $0C, $1A, $10
	.byte $00, $00, $02
	.byte $0C, $1A, $06
	.byte $0C, $13, $10
	.byte $00, $00, $02
	.byte $0C, $13, $06
	.byte $0C, $0E, $08
	.byte $0C, $0F, $08
	.byte $0C, $11, $08
	.byte $0C, $13, $2E
    .byte $00, $00, $1E
    .byte $00, $00, $00 ;stop the intro song

perfectCH1
	.byte $06, $14, $10
	.byte $00, $00, $02
	.byte $06, $14, $06
	.byte $06, $1E, $18
	.byte $06, $16, $08
	.byte $06, $18, $08
	.byte $06, $1B, $08
	.byte $06, $1E, $2E
    .byte $00, $00, $1E
	.byte $00, $00, $00 ;stop the intro song

fanfareCH0
	.byte $0C, $1B, $1B
	.byte $00, $00, $08
	.byte $0C, $14, $08
	.byte $0C, $10, $38
	.byte $00, $00, $1F ;stop the intro song
;beepStartCH0
    .byte $04, $12, $30
    .byte $00, $00, $00 ;stop the intro song
fanfareCH1
	.byte $0C, $1A, $1B
	.byte $00, $00, $08
	.byte $0C, $13, $08
	.byte $0C, $0F, $38
	.byte $00, $00, $1F ;stop the intro song
;beepStartCH1
	.byte $04, $18, $30
	.byte $00, $00, $00 ;stop the intro song
selectSfxCH0
	.byte $0C, $17, $01
	.byte $00, $00, $00
seslectSfxCH1
	.byte $04, $1B, $01
	.byte $00, $00, $00
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;GFX
ShooterA
	.byte $07 ; |     XXX|
	.byte $07 ; |     XXX|
	.byte $07 ; |     XXX|
	.byte $0D ; |    XX X|
	.byte $0F ; |    XXXX|
	.byte $0F ; |    XXXX|
	.byte $0F ; |    XXXX|
	.byte $1F ; |   XXXXX|
	.byte $1F ; |   XXXXX|
	.byte $3F ; |  XXXXXX|
	.byte $3F ; |  XXXXXX|
	.byte $3F ; |  XXXXXX|
	.byte $3F ; |  XXXXXX|
	.byte $3F ; |  XXXXXX|
	.byte $1C ; |   XXX  |
	.byte $3F ; |  XXXXXX|
	.byte $3E ; |  XXXXX |
	.byte $6A ; | XX X X |
	.byte $7E ; | XXXXXX |
	.byte $7F ; | XXXXXXX|
	.byte $7F ; | XXXXXXX|
	.byte $7F ; | XXXXXXX|
	.byte $7F ; | XXXXXXX|
	.byte $7F ; | XXXXXXX|
	.byte $7C ; | XXXXX  |
	.byte $23 ; |  X   XX|
	.byte $1F ; |   XXXXX|
	.byte $07 ; |     XXX|
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
ColorShooterA
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #BLACK
	.byte #BLACK
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #BLACK
	.byte #BLACK
	.byte #BLACK
	.byte #BLACK
ShooterB
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $78 ; | XXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F0 ; |XXXX    |
	.byte $F0 ; |XXXX    |
	.byte $0E ; |    XXX |
	.byte $1F ; |   XXXXX|
	.byte $3F ; |  XXXXXX|
	.byte $7F ; | XXXXXXX|
	.byte $FE ; |XXXXXXX |
	.byte $FC ; |XXXXXX  |
	.byte $78 ; | XXXX   |
	.byte $30 ; |  XX    |
	.byte $20 ; |  X     |
	.byte $00 ; |        |
	.byte $40 ; | X      |
	.byte $40 ; | X      |
	.byte $40 ; | X      |
	.byte $00 ; |        |
	.byte $A0 ; |X X     |
	.byte $A0 ; |X X     |
	.byte $70 ; | XXX    |
	.byte $F0 ; |XXXX    |
	.byte $F0 ; |XXXX    |
	.byte $E0 ; |XXX     |
	.byte $C0 ; |XX      |
	.byte $C0 ; |XX      |
	.byte $C0 ; |XX      |
	.byte $C0 ; |XX      |
	.byte $C0 ; |XX      |
	.byte $C0 ; |XX      |
ColorShooterB
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #BROWN_YELLOW
	.byte #BROWN_YELLOW
	.byte #BROWN_YELLOW
	.byte #BROWN_YELLOW
	.byte #BROWN_YELLOW
	.byte #BROWN_YELLOW
	.byte #BROWN_YELLOW
	.byte #BROWN_YELLOW
	.byte #RED
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #VIOLET_CAP
	.byte #BLACK
	.byte #BLACK
	.byte #BLACK
	.byte #BLACK
	.byte #BLACK

ColorBackShooter
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #RED
	.byte #WHITE
	.byte #WHITE
	.byte #WHITE
	.byte #WHITE
	.byte #WHITE
	.byte #WHITE
	.byte #WHITE
	.byte #WHITE
	.byte #WHITE
	.byte #WHITE
	.byte #WHITE
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN

Launcher
	.byte $00 ; |        |
	.byte $7E ; | XXXXXX |
	.byte $FF ; |XXXXXXXX|
	.byte $FF ; |XXXXXXXX|
	.byte $FF ; |XXXXXXXX|
	.byte $FF ; |XXXXXXXX|
	.byte $FF ; |XXXXXXXX|
	.byte $FF ; |XXXXXXXX|
	.byte $FF ; |XXXXXXXX|
	.byte $FF ; |XXXXXXXX|
	.byte $C3 ; |XX    XX|
	.byte $81 ; |X      X|

ColorLauncher
	.byte $00
    .byte #GREEN
    .byte #GREEN
    .byte #WHITE
    .byte #WHITE
    .byte #WHITE
    .byte #WHITE
    .byte #WHITE
    .byte #WHITE
    .byte #WHITE
    .byte #WHITE
    .byte #WHITE
;;;;;;;;;;;;;;;;;;;;;;;;;;
;NUMBERS
Number0
	.byte $7E ; | XXXXXX |
	.byte $66 ; | XX  XX |
	.byte $66 ; | XX  XX |
	.byte $66 ; | XX  XX |
	.byte $66 ; | XX  XX |
	.byte $66 ; | XX  XX |
	.byte $7E ; | XXXXXX |
Number1
	.byte $18 ; |   XX   |
	.byte $18 ; |   XX   |
	.byte $18 ; |   XX   |
	.byte $18 ; |   XX   |
	.byte $18 ; |   XX   |
	.byte $38 ; |  XXX   |
	.byte $38 ; |  XXX   |
Number2
	.byte $7E ; | XXXXXX |
	.byte $60 ; | XX     |
	.byte $60 ; | XX     |
	.byte $7E ; | XXXXXX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $7E ; | XXXXXX |
Number3
	.byte $7E ; | XXXXXX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $1E ; |   XXXX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $7E ; | XXXXXX |
Number4
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $7E ; | XXXXXX |
	.byte $66 ; | XX  XX |
	.byte $66 ; | XX  XX |
	.byte $60 ; | XX     |
Number5
	.byte $7E ; | XXXXXX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $7E ; | XXXXXX |
	.byte $60 ; | XX     |
	.byte $60 ; | XX     |
	.byte $7E ; | XXXXXX |
Number6
	.byte $7E ; | XXXXXX |
	.byte $66 ; | XX  XX |
	.byte $66 ; | XX  XX |
	.byte $7E ; | XXXXXX |
	.byte $60 ; | XX     |
	.byte $60 ; | XX     |
	.byte $7E ; | XXXXXX |
Number7
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $7E ; | XXXXXX |
Number8
	.byte $7E ; | XXXXXX |
	.byte $66 ; | XX  XX |
	.byte $66 ; | XX  XX |
	.byte $7E ; | XXXXXX |
	.byte $66 ; | XX  XX |
	.byte $66 ; | XX  XX |
	.byte $7E ; | XXXXXX |
Number9
	.byte $7E ; | XXXXXX |
	.byte $06 ; |     XX |
	.byte $06 ; |     XX |
	.byte $7E ; | XXXXXX |
	.byte $66 ; | XX  XX |
	.byte $66 ; | XX  XX |
	.byte $7E ; | XXXXXX |

Perfect0
	.byte $47 ; | X   XXX|
	.byte $44 ; | X   X  |
	.byte $44 ; | X   X  |
	.byte $76 ; | XXX XX |
	.byte $54 ; | X X X  |
	.byte $54 ; | X X X  |
	.byte $77 ; | XXX XXX|
Perfect1
	.byte $54 ; | X X X  |
	.byte $54 ; | X X X  |
	.byte $54 ; | X X X  |
	.byte $66 ; | XX  XX |
	.byte $54 ; | X X X  |
	.byte $54 ; | X X X  |
	.byte $77 ; | XXX XXX|
Perfect2
	.byte $77 ; | XXX XXX|
	.byte $44 ; | X   X  |
	.byte $44 ; | X   X  |
	.byte $64 ; | XX  X  |
	.byte $44 ; | X   X  |
	.byte $44 ; | X   X  |
	.byte $77 ; | XXX XXX|
Perfect3
	.byte $24 ; |  X  X  |
	.byte $20 ; |  X     |
	.byte $24 ; |  X  X  |
	.byte $24 ; |  X  X  |
	.byte $26 ; |  X  XX |
	.byte $26 ; |  X  XX |
	.byte $76 ; | XXX XX |

Timer
	.byte $7C ; | XXXXX  |
	.byte $82 ; |X     X |
	.byte $82 ; |X     X |
	.byte $9A ; |X  XX X |
	.byte $92 ; |X  X  X |
	.byte $92 ; |X  X  X |
	.byte $7C ; | XXXXX  |
RandomTimer
	.byte $3E ; |  XXXXX |
	.byte $41 ; | X     X|
	.byte $45 ; | X   X X|
	.byte $41 ; | X     X|
	.byte $51 ; | X X   X|
	.byte $41 ; | X     X|
	.byte $3E ; |  XXXXX |
Text_Round0
	.byte $0A ; |    X X |
	.byte $0A ; |    X X |
	.byte $0A ; |    X X |
	.byte $0C ; |    XX  |
	.byte $0E ; |    XXX |
	.byte $0A ; |    X X |
	.byte $0E ; |    XXX |
Text_Round1
	.byte $EE ; |XXX XXX |
	.byte $AA ; |X X X X |
	.byte $AA ; |X X X X |
	.byte $AA ; |X X X X |
	.byte $AA ; |X X X X |
	.byte $AA ; |X X X X |
	.byte $EA ; |XXX X X |
Text_Round2
	.byte $AC ; |X X XX  |
	.byte $AA ; |X X X X |
	.byte $AA ; |X X X X |
	.byte $AA ; |X X X X |
	.byte $AA ; |X X X X |
	.byte $AA ; |X X X X |
	.byte $EC ; |XXX XX  |
ArrowLeft
	.byte $00 ; |        |
	.byte $10 ; |   X    |
	.byte $30 ; |  XX    |
	.byte $7C ; | XXXXX  |
	.byte $30 ; |  XX    |
	.byte $10 ; |   X    |
	.byte $00 ; |        |
ArrowRight
	.byte $00 ; |        |
	.byte $08 ; |    X   |
	.byte $0C ; |    XX  |
	.byte $3E ; |  XXXXX |
	.byte $0C ; |    XX  |
	.byte $08 ; |    X   |
	.byte $00 ; |        |

;LOGO
logo_0
	.byte %00000000
	.byte %11101110
	.byte %10100010
	.byte %11101110
	.byte %10001010
	.byte %10001010
	.byte %00000000
	.byte %00000000
	.byte %00011100
	.byte %00011100
	.byte %00011100
	.byte %00011100
	.byte %00011100
	.byte %11111111
	.byte %11111111

logo_1
	.byte %00000000
	.byte %01110101
	.byte %01000100
	.byte %01000101
	.byte %01000101
	.byte %01110101
	.byte %00000000
	.byte %00000000
	.byte %00111011
	.byte %00111011
	.byte %00111011
	.byte %00111011
	.byte %00111011
	.byte %10000011
	.byte %10111011

logo_2
	.byte %00000000
	.byte %11010101
	.byte %01010101
	.byte %11011101
	.byte %00010101
	.byte %11011101
	.byte %00000000
	.byte %00000000
	.byte %10001110
	.byte %10001110
	.byte %11111110
	.byte %11111110
	.byte %10001110
	.byte %10001110
	.byte %11111110

logo_3
	.byte %00000000
	.byte %01011100
	.byte %01010100
	.byte %01010100
	.byte %01010100
	.byte %11011100
	.byte %00000000
	.byte %00000000
	.byte %11111101
	.byte %11111101
	.byte %11100001
	.byte %11100001
	.byte %11100001
	.byte %11100001
	.byte %11100001

logo_4
	.byte %00000000
	.byte %01110111
	.byte %01000101
	.byte %01110101
	.byte %00010101
	.byte %01110111
	.byte %00000000
	.byte %00000000
	.byte %11000000
	.byte %11000000
	.byte %11111111
	.byte %11111111
	.byte %11000111
	.byte %11000111
	.byte %11111111

logo_5
	.byte %00000000
	.byte %01110111
	.byte %01000101
	.byte %01110111
	.byte %00010100
	.byte %01110111
	.byte %00000000
	.byte %00000000
	.byte %01110111
	.byte %01110111
	.byte %01110000
	.byte %01110111
	.byte %01110111
	.byte %00000111
	.byte %01110111

MountainA
	.byte $FC ; |XXXXXX  |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F0 ; |XXXX    |
	.byte $F0 ; |XXXX    |
	.byte $F0 ; |XXXX    |
	.byte $F0 ; |XXXX    |
	.byte $F0 ; |XXXX    |

MountainB
	.byte $3C ; |  XXXX  |
	.byte $FC ; |XXXXXX  |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $FC ; |XXXXXX  |
	.byte $FE ; |XXXXXXX |
	.byte $FC ; |XXXXXX  |
	.byte $FE ; |XXXXXXX |
	.byte $FF ; |XXXXXXXX|
	.byte $FE ; |XXXXXXX |
	.byte $FC ; |XXXXXX  |
	.byte $FC ; |XXXXXX  |
	.byte $F8 ; |XXXXX   |
	.byte $F8 ; |XXXXX   |
	.byte $F0 ; |XXXX    |
	.byte $E0 ; |XXX     |
	.byte $E0 ; |XXX     |
	.byte $C0 ; |XX      |
	.byte $C0 ; |XX      |
	.byte $E0 ; |XXX     |

MountainsPF
	.byte $00,$00 ;|                | (  0)
	.byte $01,$81 ;|       XX      X| (  1)
	.byte $01,$83 ;|       XXX     X| (  2)
	.byte $01,$87 ;|       XXXX    X| (  3)
	.byte $03,$CF ;|      XXXXXX  XX| (  4)
	.byte $03,$DF ;|      XXXXXXX XX| (  5)
	.byte $03,$FF ;|      XXXXXXXXXX| (  6)
	.byte $03,$FF ;|      XXXXXXXXXX| (  7)
	.byte $03,$FF ;|      XXXXXXXXXX| (  8)
	.byte $07,$FF ;|     XXXXXXXXXXX| (  9)
	.byte $07,$FF ;|     XXXXXXXXXXX| ( 10)
	.byte $07,$FF ;|     XXXXXXXXXXX| ( 11)
	.byte $07,$FF ;|     XXXXXXXXXXX| ( 12)
	.byte $07,$FF ;|     XXXXXXXXXXX| ( 13)
	.byte $0F,$FF ;|    XXXXXXXXXXXX| ( 14)
	.byte $0F,$FF ;|    XXXXXXXXXXXX| ( 15)
	.byte $1F,$FF ;|   XXXXXXXXXXXXX| ( 16)
	.byte $1F,$FF ;|   XXXXXXXXXXXXX| ( 17)
	.byte $1F,$FF ;|   XXXXXXXXXXXXX| ( 18)
	.byte $3F,$FF ;|  XXXXXXXXXXXXXX| ( 19)
	.byte $00,$00 ;|                | ( 20)

BackgroundColor
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #GREEN
	.byte #DARK_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #DARK_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #DARK_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #DARK_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #DARK_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #DARK_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN
	.byte #FIELD_GREEN

;Bonus Target
Ufo
	.byte $00 ; |        |
	.byte $38 ; |  XXX   |
	.byte $7C ; | XXXXX  |
	.byte $9E ; |X  XXXX |
	.byte $FA ; |XXXXX X |
	.byte $74 ; | XXX X  |
	.byte $38 ; |  XXX   |
;Explosion
;	.byte $00 ; |        |
;	.byte $10 ; |   X    |
;	.byte $44 ; | X   X  |
;	.byte $90 ; |X  X    |
;	.byte $12 ; |   X  X |
;	.byte $44 ; | X   X  |
;	.byte $10 ; |   X    |
ColorUfo
	.byte $00
	.byte $0E
	.byte $0E
	.byte $0E
	.byte $92
	.byte $92
	.byte $92
;ColorExplosion
;	.byte $AE
;	.byte $AA
;	.byte $A4
;	.byte $A6
;	.byte $AA
;	.byte $AE
;	.byte $1E

;;;;;;;;;;;;;;;;;;;;;;;;;;
	align $100
ArrayClay
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************		
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $F2 ; |XXXX  X |;F is for GRP1 with and #%11110000
	.byte $F2 ; |XXXX  X |;to have same X coordinate of BALL and M1
;*************************
ViewFinder
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************		
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************		
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
;ViewFinder
	.byte $7E ; | XXXXXX |
	.byte $42 ; | X    X |
	.byte $42 ; | X    X |
	.byte $42 ; | X    X |
	.byte $42 ; | X    X |
	.byte $42 ; | X    X |
	.byte $42 ; | X    X |
	.byte $42 ; | X    X |
	.byte $42 ; | X    X |
	.byte $7E ; | XXXXXX |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************	
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************		
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
;*************************
Empty
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |
	.byte $00 ; |        |

	org $fffc
	.word Start
	.word Start