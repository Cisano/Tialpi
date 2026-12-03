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
; MACRO DRAW SCORE
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    MAC DRAW_SCORE_MACRO
.setScore
    lda #1
    sta NUSIZ0
    sta NUSIZ1
    lda #WHITE
    sta COLUP0
    sta COLUP1
    lda #COORD_X_SCORE
    ldy #0
    jsr setPosition

    lda #COORD_X_SCORE+8
    ldy #1
    jsr setPosition

;**********************************************
;Set pointers One and Two
;at the next cycle Three and Four
    lda #1
    sta TempX
    ldx #0
;set 4 pointers with NEXT operation
setScorePointers
    lda LeftDigitScore,x
    and #%00001111
    tay
    lda TablePointerNumbersLow,y
    sta Pointer_Two_Low,x
    lda TablePointerNumbersHi,y
    sta Pointer_Two_Hi,x

    lda LeftDigitScore,x
    lsr
    lsr
    lsr
    lsr
    tay
    lda TablePointerNumbersLow,y
    sta Pointer_One_Low,x
    lda TablePointerNumbersHi,y
    sta Pointer_One_Hi,x

    ldx #2
    dec TempX
    bpl setScorePointers
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    jsr drawThem
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    ENDM

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; MACRO DRAW MESSAGE
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    MAC DRAW_MESSAGE
    lda ColorMessage ;#YELLOW_8
    sta COLUP0
    sta COLUP1

    ldy MessageToShow
;set 4 pointers with NEXT operation
setMessage
    lda TableMessagesLow,y
    sta Pointer_One_Low
    lda TableMessagesHi,y
    sta Pointer_One_Hi
    iny
    lda TableMessagesLow,y
    sta Pointer_Two_Low
    lda TableMessagesHi,y
    sta Pointer_Two_Hi
    iny
    lda TableMessagesLow,y
    sta Pointer_Three_Low
    lda TableMessagesHi,y
    sta Pointer_Three_Hi

;if show round then this is a number
    lda MessageToShow
    cmp #SHOW_ROUND
    bne other ;no number to show
    ldy CurrentRound
    lda TablePointerNumbersLow,y
    sta Pointer_Four_Low
    lda TablePointerNumbersHi,y
    sta Pointer_Four_Hi
    jmp .endOther
other
    iny
    lda TableMessagesLow,y
    sta Pointer_Four_Low
    lda TableMessagesHi,y
    sta Pointer_Four_Hi
.endOther
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    jsr drawThem
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    ENDM

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; MACRO sound generator
    MAC PLAY_SOUND_MACRO
.whichSoundCH0
    ldy IdSfx_CH0
    cpy #TURN_OFF_AUDIO
    bne .playCH0 ;if not 0 new song then make new pointer

.chanel0
    lda TempoCH0 ;sound until the tempo not reach the zero
    beq .endCH0;.whichSoundCH0
    dec TempoCH0 ;end of any sound effect
    bne .endCH0
.continuePlayCH0
    jsr SoundEffectCH0
    jmp .endCH0

;.whichSoundCH0
;    ldy IdSfx_CH0
;    cpy #TURN_OFF_AUDIO
;    beq .endCH0

.playCH0
    lda TableSfxLow,y
    sta SoundDataLow0
    lda TableSfxHi,y
    sta SoundDataHi0
    lda #0
    sta CursorSound0
    jsr SoundEffectCH0

    lda #TURN_OFF_AUDIO
    sta IdSfx_CH0
.endCH0
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;CHANEL 1
    ldy IdSfx_CH1
    cpy #TURN_OFF_AUDIO
    bne .playCH1
.chanel1
    lda TempoCH1 ;sound until the tempo not reach the zero
    beq .endCH1;.whichSoundCH1
    dec TempoCH1 ;end of any sound effect
    bne .endCH1
.continuePlayCH1
    jsr SoundEffectCH1
    jmp .endCH1

;.whichSoundCH1
;    ldy IdSfx_CH1
;    cpy #TURN_OFF_AUDIO
;    beq .endCH1

.playCH1
    lda TableSfxLow,y
    sta SoundDataLow1
    lda TableSfxHi,y
    sta SoundDataHi1
    lda #0
    sta CursorSound1
    jsr SoundEffectCH1

    lda #TURN_OFF_AUDIO
    sta IdSfx_CH1
.endCH1

    ENDM
