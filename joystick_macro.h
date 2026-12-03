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

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Pressing fire from title, comes the options
;set message to show in macro
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    MAC JOY_FROM_TITLE_TO_OPTIONS_MACRO
	lda BooleanFireButton
	beq .checkFireButton
;*********************************************
;check and manage boolean fire
;*********************************************
	ldx #FALSE
	lda #%10000000 ;fire?
    bit INPT4
	bne .setFalse
	jmp .exit
.setFalse
	stx BooleanFireButton
;*********************************************
.checkFireButton
	lda #%10000000 ;fire?
    bit INPT4
	bne .exit
	lda #GAME_SELECT ;#1
	sta GameStuffs
	lda #SHOW_SELECT_A ;#0
	sta MessageToShow
	;set True for the next frame
	lda #TRUE
	sta BooleanFireButton
.exit
    ENDM
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Manage game selection by joystick
;set message to show in macro, option A or B
;pressing fire shows ROUND n or Infinity
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    MAC JOY_SELECT_A_OR_B_MACRO
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.checkJoy0Left
	lda #%01000000 ;left?
	bit SWCHA
	bne .checkJoy0Right
	lda #SHOW_SELECT_A ;#0
	sta MessageToShow ;show arrow on left
	sta GameModeAorB ;to remember when game over and come back game select
	jmp exitSelectGameAB

.checkJoy0Right
	lda #%10000000 ;right?
	bit SWCHA
	bne exitSelectGameAB
	lda #SHOW_SELECT_B ;#4
	sta MessageToShow ;show arrow on right
	sta GameModeAorB ;to remember when game over and come back game select

exitSelectGameAB
	lda BooleanFireButton
	beq .checkFireButton
;*********************************************
;check and manage boolean fire
;*********************************************
	ldx #FALSE
	lda #%10000000 ;fire?
    bit INPT4
	bne .setFalse
	jmp .exit
.setFalse
	stx BooleanFireButton
;*********************************************
.checkFireButton
;select type of round
	lda #%10000000 ;fire?
    bit INPT4
	bne .exit
	lda #SET_MUSIC ;#2
	sta GameStuffs
	lda #SHOW_ROUND ;#8 - show round number
	sta MessageToShow
	lda #TRUE
	sta BooleanFireButton
;resetr score for new game
	lda #0
	sta RightDigitScore
	sta LeftDigitScore
.exit
    ENDM
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Manage left and right shoots by joystick
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    MAC JOY_SHOOT_MACRO
    lda #FALSE
    sta BooleanDrawShoot
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;veryfy if joystick is released
;before to shoot again
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	lda BooleanFireGun
	beq .checkJoy0Left
.preJoyLeft
	lda #%01000000 ;left?
	bit SWCHA
	beq .EndJoy ;jump if not released
.preJoyRight
	lda #%10000000 ;right?
	bit SWCHA
	beq .EndJoy ;jump if not released
;then reset it
	lda #FALSE
	sta BooleanFireGun
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.checkJoy0Left
	lda #%01000000 ;left?
	bit SWCHA
	bne .checkJoy0Right
    lda #TRUE
    sta BooleanDrawShoot
	sta BooleanFireGun
;set sound
    lda #ID_SFX_SHOOT
    sta IdSfx_CH1

	CHECK_LEFT_HIT_MACRO
	jmp .EndJoy

.checkJoy0Right
	lda #%10000000 ;right?
	bit SWCHA
    bne .EndJoy
    lda #TRUE
    sta BooleanDrawShoot
	sta BooleanFireGun
;set sound
    lda #ID_SFX_SHOOT
    sta IdSfx_CH1

	CHECK_RIGHT_HIT_MACRO
.EndJoy
    ENDM
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Manage left and right shoots by joystick
;when target bonus is on the screen
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	MAC JOY_SHOOT_BONUS_MACRO
    lda #FALSE
    sta BooleanDrawShoot
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;veryfy if joystick is released
;before to shoot again
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	lda BooleanFireGun
	beq .checkJoy0Left
.preJoyLeft
	lda #%01000000 ;left?
	bit SWCHA
	beq .EndJoy ;jump if not released
.preJoyRight
	lda #%10000000 ;right?
	bit SWCHA
	beq .EndJoy ;jump if not released
;then reset it
	lda #FALSE
	sta BooleanFireGun
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.checkJoy0Left
	lda #%01000000 ;left?
	bit SWCHA
	bne .checkJoy0Right
    lda #TRUE
    sta BooleanDrawShoot
	sta BooleanFireGun
;set sound
    lda #ID_SFX_SHOOT
    sta IdSfx_CH1
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	ldx #0 ; GRP1 - Bonus target
	stx Tmp ;right decimal
	lda #BONUS_TARGET_POINT
	sta Temp ;left decimal
	lda #COORD_X_VIEWFINDER_LEFT-2
	jsr checkHitAndUpdateScore
	lda #COORD_X_VIEWFINDER_LEFT-4
	jsr checkHitAndUpdateScore
	lda #COORD_X_VIEWFINDER_LEFT-6
	jsr checkHitAndUpdateScore
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	jmp .EndJoy

.checkJoy0Right
	lda #%10000000 ;right?
	bit SWCHA
    bne .EndJoy
    lda #TRUE
    sta BooleanDrawShoot
	sta BooleanFireGun
;set sound
    lda #ID_SFX_SHOOT
    sta IdSfx_CH1
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	ldx #0 ; GRP1 - Bonus target
	stx Tmp ;right decimal
	lda #BONUS_TARGET_POINT
	sta Temp ;left decimal
	lda #COORD_X_VIEWFINDER_RIGHT-2
	jsr checkHitAndUpdateScore
	lda #COORD_X_VIEWFINDER_RIGHT-4
	jsr checkHitAndUpdateScore
	lda #COORD_X_VIEWFINDER_RIGHT-6
	jsr checkHitAndUpdateScore
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.EndJoy
	ENDM

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Check if the clay is hit by LVF and update score
;in sbr checkHitAndUpdateScore overwrite id sound
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	MAC CHECK_LEFT_HIT_MACRO
	;COORD_X_VIEWFINDER_LEFT = #63+1+3 ;(1 empty pixel on left+3 for center viefinder)
	;COORD_X_VIEWFINDER_RIGHT = #95+1+3
	ldx #2 ;loop for 3 obj
	lda #0
	sta Temp ;set right decimal score
.checkCenter
	lda #FULL_POINT
	sta Tmp
	lda #COORD_X_VIEWFINDER_LEFT-2
	jsr checkHitAndUpdateScore; X is a parameter
.checkLeft
	lda #HALF_POINT
	sta Tmp
	lda #COORD_X_VIEWFINDER_LEFT
	jsr checkHitAndUpdateScore ;X is a parameter
.checkRight
	;lda #HALF_POINT
	;sta Tmp ;.checkLeft already store Tmp
	lda #COORD_X_VIEWFINDER_LEFT-4
	jsr checkHitAndUpdateScore ;X is a parameter
.checkOthers
	dex
	bpl .checkCenter
	ENDM
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Check if the clay is hit by RVF and update score
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	MAC CHECK_RIGHT_HIT_MACRO
	ldx #2 ;loop for 3 obj
	lda #0
	sta Temp ;set right decimal score
.checkCenter
	lda #FULL_POINT
	sta Tmp
	lda #COORD_X_VIEWFINDER_RIGHT-2
	jsr checkHitAndUpdateScore
.checkLeft
	lda #HALF_POINT
	sta Tmp
	lda #COORD_X_VIEWFINDER_RIGHT
	jsr checkHitAndUpdateScore
.checkRight
	;lda #HALF_POINT
	;sta Tmp ;.checkLeft already store Tmp
	lda #COORD_X_VIEWFINDER_RIGHT-4
	jsr checkHitAndUpdateScore
.checkOthers
	dex
	bpl .checkCenter
	ENDM