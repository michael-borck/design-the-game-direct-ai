; qrtest.asm: the QR test cartridge, from the book Design the Game, Direct the AI.
;
; Build it with dasm, which comes with the vcs.h this file includes:
;   dasm qrtest.asm -I<dasm>/machines/atari2600 -f3 -oqrtest.bin
;
; This is two files joined into one: src/main.asm, and the tables that
; tools/qr.py makes. Both are in the qr-test folder of
; https://github.com/retroverse-studios/lot-and-block
;
; MIT License
;
; Copyright (c) 2026 Michael Borck
;
; Permission is hereby granted, free of charge, to any person obtaining a copy
; of this software and associated documentation files (the "Software"), to deal
; in the Software without restriction, including without limitation the rights
; to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
; copies of the Software, and to permit persons to whom the Software is
; furnished to do so, subject to the following conditions:
;
; The above copyright notice and this permission notice shall be included in all
; copies or substantial portions of the Software.
;
; THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
; IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
; FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
; AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
; LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
; OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
; SOFTWARE.

; The QR test: can a phone read a code drawn with sprites?
;
; Fire steps through four codes. Up and down make the white brighter and
; dimmer, because a glaring white can swell over the dark squares on a tube.
; A plain 4K cartridge. The codes are made by tools/qr.py.
;
; The fine codes are 45 squares across, a square one dot wide and two TV
; lines high. They are the two players, three copies of each side by side,
; with new shapes stored as the beam crosses: 48 dots, steady, every frame.
; The method is the 2600 scene's, many years old.
;
; The flickering code is 77 squares across, of the same size. Its 80 dots are
; ten strips. The copies stand further apart, so one frame draws strips 0, 2,
; 4, 6 and 8, and the next draws the five between them.

        processor 6502
        include "vcs.h"

FINE_LINES   = 90               ; 45 squares, two lines each
COARSE_ROWS  = 33
COARSE_LINES = 5
CODES        = 4
FLICK_ROWS   = 77               ; two lines each
WHITES       = 5
MARK_GAP     = 24               ; light lines between a fine code and its mark
MARK_LINES   = 6

        seg.u vars
        org $80
which   ds 1                    ; the code on show, 0 to 3
white   ds 1                    ; and how bright its light squares are
fire0   ds 1                    ; the button and the stick a frame ago
stick0  ds 1
line    ds 1
hold    ds 1
odd     ds 1                    ; counts frames: the flickering code's half
ptr     ds 12                   ; the fine code's six strips

        seg code
        org $F000

Start   sei
        cld
        ldx #0
        txa
.clear  dex
        txs
        pha
        bne .clear
        lda #$80
        sta fire0
        lda #$F0
        sta stick0

        lda #3
        sta VDELP0
        sta VDELP1

Frame   lda #2
        sta VSYNC
        sta WSYNC
        sta WSYNC
        sta WSYNC
        lda #0
        sta VSYNC
        lda #43                 ; 37 lines
        sta TIM64T

; The button: the next code.
        lda INPT4
        and #$80
        cmp fire0
        sta fire0
        beq .nofire
        cmp #0
        bne .nofire
        ldx which
        inx
        cpx #CODES
        bcc .set
        ldx #0
.set    stx which
.nofire
; The stick: up is brighter, down is dimmer.
        lda SWCHA
        and #$30
        cmp stick0
        sta stick0
        beq .nostick
        ldx white
        cmp #$20                ; up is bit 4, and 0 when pushed
        bne .notup
        dex
        bpl .setw
.notup  cmp #$10
        bne .nostick
        ldx white
        inx
        cpx #WHITES
        bcs .nostick
.setw   stx white
.nostick
        ldx white
        lda Whites,x
        sta COLUBK
        lda #0
        sta COLUP0
        sta COLUP1
        sta COLUPF
        sta CTRLPF

        inc odd
        lda which               ; where the players stand, and how far apart
        asl
        tay                     ; 0 and 2: the fine codes
        cpy #6
        bne .place
        lda odd
        and #1
        beq .place
        ldy #8                  ; the flickering code's other half
.place  sty hold
        ldx #0
        lda PlaceAt,y
        jsr Place
        ldy hold
        inx
        lda PlaceAt+1,y
        jsr Place
        sta WSYNC
        sta HMOVE
        ldy hold
        lda Copies,y
        sta NUSIZ0
        sta NUSIZ1
        lda PtrsAt,y            ; the strips' addresses
        bmi .wait37
        tay
        ldx #0
.ptrs   lda Ptrs,y
        sta ptr,x
        iny
        inx
        cpx #12
        bne .ptrs

.wait37 lda INTIM
        bne .wait37
        sta WSYNC
        sta VBLANK              ; A is 0: the picture is on

        lda which
        cmp #2
        bcc Fine
        bne .flick
        jmp Coarse
.flick  jmp Flicker

;--------------------------------------------------------------- a fine code
FINE_TOP = (192-FINE_LINES)/2
Fine    ldx #FINE_TOP-1
.top    sta WSYNC
        dex
        bne .top
        lda #FINE_LINES-1
        sta line
        jmp .loop               ; the loop is in one page
        align 256
.loop   ldy line                ; 60
        lda (ptr),y             ; 65
        sta GRP0                ; 68, waits: VDELP0
        sta WSYNC
        lda (ptr+2),y           ; 5
        sta GRP1                ; 8, and the first strip shows
        lda (ptr+4),y           ; 13
        sta GRP0                ; 16, and the second
        lda (ptr+6),y           ; 21
        sta hold                ; 24
        lda (ptr+8),y           ; 29
        tax                     ; 31
        lda (ptr+10),y          ; 36
        tay                     ; 38
        lda hold                ; 41
        sta GRP1                ; 44, the third
        stx GRP0                ; 47, the fourth
        sty GRP1                ; 50, the fifth
        sta GRP0                ; 53, the sixth
        dec line                ; 58
        bpl .loop               ; 61
        IF (>.loop) != (>*)
            ECHO "the fine loop crosses a page"
            ERR
        ENDIF
        sta WSYNC
        lda #0
        sta GRP0
        sta GRP1
        sta GRP0

        ldx #MARK_GAP
.gap    sta WSYNC
        dex
        bne .gap
        lda #1                  ; mirrored: one bar in the middle for the first code,
        sta CTRLPF              ; and two for the second
        ldx which
        lda Marks,x
        sta PF2
        ldx #MARK_LINES
.mark   sta WSYNC
        dex
        bne .mark
        stx PF2
        ldx #192-FINE_TOP-FINE_LINES-MARK_GAP-MARK_LINES
.foot   sta WSYNC
        dex
        bne .foot
        jmp Over

;--------------------------------------------------------------- the coarse code
COARSE_TOP = (192-COARSE_ROWS*COARSE_LINES)/2
Coarse  ldx #COARSE_TOP-1
.ctop   sta WSYNC
        dex
        bne .ctop
        lda #COARSE_LINES
        sta line
        ldy #COARSE_ROWS-1
        jmp .cloop
        align 256
.cloop  sta WSYNC
        lda Coarse0,y           ; 4
        sta PF0                 ; 7
        lda Coarse1,y           ; 11
        sta PF1                 ; 14
        lda Coarse2,y           ; 18
        sta PF2                 ; 21
        nop                     ; 23
        lda Coarse3,y           ; 27
        sta PF0                 ; 30, for the right half
        nop                     ; 32
        lda Coarse4,y           ; 36
        sta PF1                 ; 39
        nop                     ; 41
        nop                     ; 43
        lda Coarse5,y           ; 47
        sta PF2                 ; 50
        dec line                ; 55
        bne .cloop              ; 58
        lda #COARSE_LINES       ; 59
        sta line                ; 62
        dey                     ; 64
        bpl .cloop              ; 67
        sta WSYNC
        lda #0
        sta PF0
        sta PF1
        sta PF2
        ldx #192-COARSE_TOP-COARSE_ROWS*COARSE_LINES
.cfoot  sta WSYNC
        dex
        bne .cfoot

        jmp Over

;--------------------------------------------------------------- the flickering code
FLICK_TOP = (192-FLICK_ROWS*2)/2
Flicker ldx #FLICK_TOP-1
.qtop   sta WSYNC
        dex
        bne .qtop
        ldy #FLICK_ROWS-1
        jmp .qloop
        align 256
        MAC FLICK_LINE          ; five strips, 16 dots apart, and an empty sixth
        sta WSYNC
        lda (ptr),y             ; 5
        sta GRP0                ; 8
        lda (ptr+2),y           ; 13
        sta GRP1                ; 16
        lda (ptr+4),y           ; 21
        sta GRP0                ; 24
        lda (ptr+8),y           ; 29
        tax                     ; 31
        lda (ptr+6),y           ; 36
        nop                     ; 38
        nop                     ; 40
        sta GRP1                ; 43, the third strip: 42 to 46 will do for both halves
        lda #0                  ; 45
        stx GRP0                ; 48, the fourth: 47 to 51
        nop                     ; 50
        nop                     ; 52
        sta GRP1                ; 55, the fifth: 53 to 57
        nop                     ; 57
        sta GRP0                ; 60, and nothing after it: 58 to 62
        ENDM
.qloop  FLICK_LINE
        FLICK_LINE
        dey                     ; 62
        bpl .qloop              ; 65
        IF (>.qloop) != (>*)
            ECHO "the flicker loop crosses a page"
            ERR
        ENDIF
        sta WSYNC
        lda #0
        sta GRP0
        sta GRP1
        sta GRP0
        ldx #192-FLICK_TOP-FLICK_ROWS*2
.qfoot  sta WSYNC
        dex
        bne .qfoot

Over    lda #2
        sta VBLANK
        ldx #31
.os     sta WSYNC
        dex
        bne .os
        jmp Frame

Whites  .byte $0E,$0C,$0A,$08,$06
Marks   .byte %10000000,%01000000
; For the fine code, the tougher one, the coarse one, and the two halves of the
; flickering one: the dots the players stand at (3 less, which Place adds), the
; copies, and the strips.
PlaceAt .byte 53,61, 53,61, 53,61, 37,53, 45,61
Copies  .byte 3,0, 3,0, 0,0, 6,0, 6
PtrsAt  .byte 0,0, 12,0, $80,0, 24,0, 36
Ptrs    .word Fine0,Fine1,Fine2,Fine3,Fine4,Fine5
        .word Tough0,Tough1,Tough2,Tough3,Tough4,Tough5
        .word Flick0,Flick2,Flick4,Flick6,Flick8,Flick8
        .word Flick1,Flick3,Flick5,Flick7,Flick9,Flick9

; Stand player X at dot A + 3, once HMOVE is struck.
        align 256
Place   sta WSYNC
        sec
.div    sbc #15
        bcs .div
        eor #7
        asl
        asl
        asl
        asl
        sta HMP0,x
        sta RESP0,x
        rts

; ---- the tables, made by tools/qr.py ----
; made by tools/qr.py. Do not edit.
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Fine0
        .byte 127,127,65,65,93,93,93,93,93,93,65,65,127,127,0,0
        .byte 77,77,60,60,5,5,26,26,101,101,8,8,97,97,24,24
        .byte 29,29,108,108,63,63,76,76,23,23,116,116,5,5,84,84
        .byte 39,39,64,64,43,43,0,0,63,63,122,122,49,49,6,6
        .byte 93,93,0,0,73,73,120,120,119,119,0,0,127,127,65,65
        .byte 93,93,93,93,93,93,65,65,127,127
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Fine1
        .byte 76,76,73,73,76,76,15,15,121,121,68,68,102,102,73,73
        .byte 56,56,49,49,52,52,41,41,241,241,208,208,89,89,60,60
        .byte 153,153,163,163,168,168,205,205,245,245,66,66,122,122,120,120
        .byte 221,221,12,12,220,220,79,79,212,212,188,188,20,20,244,244
        .byte 88,88,231,231,145,145,67,67,205,205,117,117,85,85,63,63
        .byte 46,46,59,59,87,87,28,28,22,22
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Fine2
        .byte 4,4,247,247,194,194,254,254,151,151,172,172,13,13,156,156
        .byte 151,151,130,130,172,172,147,147,212,212,105,105,226,226,147,147
        .byte 20,20,223,223,252,252,179,179,151,151,156,156,149,149,180,180
        .byte 159,159,138,138,186,186,211,211,206,206,14,14,89,89,255,255
        .byte 10,10,223,223,96,96,179,179,159,159,252,252,85,85,52,52
        .byte 71,71,255,255,252,252,206,206,99,99
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Fine3
        .byte 39,39,242,242,207,207,47,47,240,240,82,82,64,64,119,119
        .byte 210,210,151,151,44,44,62,62,226,226,228,228,163,163,175,175
        .byte 211,211,135,135,44,44,187,187,209,209,100,100,72,72,107,107
        .byte 229,229,252,252,12,12,234,234,242,242,86,86,0,0,247,247
        .byte 129,129,141,141,68,68,227,227,215,215,70,70,85,85,71,71
        .byte 196,196,45,45,44,44,216,216,132,132
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Fine4
        .byte 0,0,9,9,1,1,223,223,239,239,204,204,141,141,180,180
        .byte 95,95,67,67,173,173,195,195,52,52,26,26,96,96,54,54
        .byte 4,4,119,119,236,236,192,192,143,143,196,196,229,229,36,36
        .byte 23,23,196,196,93,93,72,72,73,73,58,58,78,78,110,110
        .byte 78,78,195,195,4,4,222,222,71,71,124,124,85,85,161,161
        .byte 253,253,173,173,233,233,105,105,37,37
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Fine5
        .byte 36,36,188,188,228,228,128,128,204,204,120,120,112,112,124,124
        .byte 204,204,56,56,212,212,228,228,16,16,16,16,160,160,44,44
        .byte 36,36,112,112,80,80,172,172,244,244,92,92,112,112,84,84
        .byte 192,192,108,108,220,220,12,12,108,108,108,108,68,68,12,12
        .byte 108,108,48,48,28,28,8,8,16,16,0,0,252,252,4,4
        .byte 116,116,116,116,116,116,4,4,252,252
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Tough0
        .byte 127,127,65,65,93,93,93,93,93,93,65,65,127,127,0,0
        .byte 77,77,60,60,5,5,30,30,15,15,80,80,85,85,106,106
        .byte 121,121,106,106,87,87,4,4,23,23,60,60,5,5,36,36
        .byte 79,79,66,66,1,1,108,108,71,71,14,14,75,75,6,6
        .byte 3,3,104,104,95,95,36,36,85,85,0,0,127,127,65,65
        .byte 93,93,93,93,93,93,65,65,127,127
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Tough1
        .byte 123,123,62,62,122,122,0,0,91,91,37,37,36,36,101,101
        .byte 141,141,1,1,135,135,229,229,20,20,188,188,235,235,225,225
        .byte 146,146,225,225,55,55,21,21,212,212,124,124,110,110,79,79
        .byte 255,255,193,193,95,95,97,97,237,237,214,214,147,147,57,57
        .byte 193,193,35,35,181,181,13,13,44,44,19,19,85,85,16,16
        .byte 73,73,45,45,26,26,73,73,23,23
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Tough2
        .byte 232,232,28,28,23,23,54,54,7,7,124,124,253,253,228,228
        .byte 191,191,98,98,87,87,64,64,56,56,187,187,95,95,155,155
        .byte 161,161,129,129,32,32,104,104,15,15,28,28,197,197,116,116
        .byte 87,87,191,191,124,124,49,49,210,210,122,122,217,217,15,15
        .byte 68,68,255,255,97,97,126,126,31,31,188,188,85,85,236,236
        .byte 71,71,253,253,108,108,140,140,224,224
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Tough3
        .byte 87,87,70,70,42,42,2,2,246,246,86,86,68,68,103,103
        .byte 240,240,158,158,32,32,124,124,112,112,172,172,42,42,51,51
        .byte 149,149,87,87,46,46,11,11,193,193,75,75,98,98,111,111
        .byte 247,247,99,99,76,76,107,107,18,18,23,23,48,48,106,106
        .byte 53,53,143,143,18,18,78,78,200,200,124,124,85,85,87,87
        .byte 196,196,237,237,32,32,19,19,6,6
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Tough4
        .byte 26,26,234,234,3,3,36,36,127,127,252,252,101,101,116,116
        .byte 47,47,240,240,69,69,180,180,204,204,162,162,78,78,41,41
        .byte 41,41,67,67,168,168,35,35,127,127,4,4,101,101,36,36
        .byte 127,127,62,62,36,36,163,163,20,20,188,188,232,232,43,43
        .byte 48,48,82,82,207,207,201,201,40,40,64,64,85,85,225,225
        .byte 253,253,237,237,233,233,233,233,101,101
        IF (* & $FF) + 90 > $100
        align 256
        ENDIF
Tough5
        .byte 4,4,252,252,100,100,224,224,212,212,64,64,112,112,76,76
        .byte 224,224,232,232,148,148,144,144,4,4,60,60,4,4,140,140
        .byte 140,140,56,56,68,68,180,180,192,192,76,76,68,68,124,124
        .byte 236,236,236,236,16,16,128,128,124,124,60,60,224,224,52,52
        .byte 68,68,112,112,160,160,12,12,72,72,0,0,252,252,4,4
        .byte 116,116,116,116,116,116,4,4,252,252
        IF (* & $FF) + 33 > $100
        align 256
        ENDIF
Coarse0
        .byte 128,128,128,128,128,128,128,0,128,0,128,0,128,128,128,128
        .byte 128,128,128,128,0,0,128,128,128,0,128,128,128,128,128,128
        .byte 128
        IF (* & $FF) + 33 > $100
        align 256
        ENDIF
Coarse1
        .byte 253,4,117,116,117,4,252,1,29,224,79,131,174,123,133,128
        .byte 174,176,23,169,164,210,119,185,84,0,253,4,117,116,116,5
        .byte 252
        IF (* & $FF) + 33 > $100
        align 256
        ENDIF
Coarse2
        .byte 54,94,212,23,159,161,202,140,222,168,74,12,31,44,45,110
        .byte 119,93,35,16,229,10,155,92,51,35,170,27,175,205,182,36
        .byte 135
        IF (* & $FF) + 33 > $100
        align 256
        ENDIF
Coarse3
        .byte 96,0,144,32,176,192,192,80,144,144,176,32,112,16,224,128
        .byte 144,224,144,16,112,48,176,240,208,112,160,240,240,64,64,64
        .byte 80
        IF (* & $FF) + 33 > $100
        align 256
        ENDIF
Coarse4
        .byte 198,212,50,64,223,49,117,145,191,180,156,199,240,170,2,9
        .byte 221,120,194,3,211,231,147,191,177,32,87,148,245,21,85,4
        .byte 215
        IF (* & $FF) + 33 > $100
        align 256
        ENDIF
Coarse5
        .byte 11,15,8,1,9,1,0,12,12,7,11,11,14,8,3,12
        .byte 8,1,3,15,8,4,0,15,4,0,15,8,11,11,11,8
        .byte 15
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick0
        .byte 127,65,93,93,93,65,127,0,61,4,39,60,109,80,7,72
        .byte 69,96,113,6,73,84,9,16,29,42,71,92,13,28,15,24
        .byte 67,96,127,56,51,12,17,34,83,104,63,78,25,80,71,96
        .byte 71,116,29,100,87,6,127,112,61,70,119,18,19,60,29,54
        .byte 11,60,45,120,85,0,127,65,93,93,93,65,127
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick1
        .byte 119,43,98,43,71,52,28,124,228,5,69,30,179,223,199,171
        .byte 163,87,228,194,248,217,219,85,52,139,229,102,127,105,219,39
        .byte 166,237,132,98,16,55,201,234,68,10,161,133,163,201,11,210
        .byte 219,82,97,106,195,129,125,43,174,244,19,169,196,130,255,191
        .byte 225,21,154,241,40,61,85,10,66,49,29,104,46
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick2
        .byte 145,244,67,117,20,162,24,15,248,187,120,234,145,248,151,233
        .byte 215,247,248,45,50,66,220,66,118,180,107,82,114,80,227,127
        .byte 39,52,105,23,110,107,212,52,149,28,247,222,49,198,120,30
        .byte 227,36,6,224,208,16,9,37,174,252,231,68,99,114,43,48
        .byte 165,76,122,239,204,216,85,10,137,90,190,22,253
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick3
        .byte 78,220,94,123,255,68,86,71,125,28,23,240,180,157,141,29
        .byte 168,143,189,82,187,210,8,174,22,199,124,199,84,70,255,43
        .byte 43,143,164,101,37,20,145,254,118,100,172,96,73,151,84,241
        .byte 252,69,213,68,253,129,176,16,4,31,149,162,246,128,12,146
        .byte 153,211,72,248,125,69,85,71,126,14,84,198,106
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick4
        .byte 205,187,192,197,95,155,16,242,212,223,144,145,51,221,13,240
        .byte 210,159,152,31,92,255,201,251,153,249,200,253,67,201,29,47
        .byte 55,191,0,24,188,157,152,12,201,191,153,137,236,219,208,234
        .byte 110,252,29,52,52,251,216,26,15,217,137,176,63,157,8,141
        .byte 50,191,0,161,52,153,85,110,86,250,112,255,223
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick5
        .byte 168,223,129,104,235,159,155,13,151,156,2,175,13,156,31,159
        .byte 7,185,15,141,207,220,3,35,79,252,153,227,139,185,129,58
        .byte 57,153,27,15,221,223,203,174,213,232,138,159,193,158,24,206
        .byte 87,251,193,223,161,184,11,177,151,252,200,202,6,222,131,205
        .byte 1,184,157,60,131,187,85,33,49,220,6,255,231
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick6
        .byte 60,40,109,20,240,16,92,16,253,88,202,194,128,152,204,3
        .byte 28,48,236,3,21,160,255,201,8,48,254,30,86,29,255,8
        .byte 63,90,252,180,183,216,95,48,55,84,253,52,247,36,119,90
        .byte 250,26,91,30,254,172,255,133,196,84,15,49,228,2,62,16
        .byte 202,198,189,48,252,24,85,16,240,23,219,176,208
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick7
        .byte 149,128,175,50,147,77,237,170,37,44,207,144,196,76,252,131
        .byte 242,136,117,111,89,0,238,168,0,8,78,65,239,232,198,194
        .byte 5,128,221,40,238,102,239,10,63,196,255,254,178,138,204,46
        .byte 210,8,252,167,225,96,230,69,195,192,238,77,211,4,239,37
        .byte 228,140,239,98,82,138,85,43,140,168,63,36,179
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick8
        .byte 46,37,192,245,183,140,253,252,167,39,116,74,215,150,220,227
        .byte 189,74,240,147,196,100,92,182,142,194,135,188,181,12,199,37
        .byte 97,129,99,93,24,4,243,51,49,8,242,99,36,166,201,45
        .byte 231,132,229,52,215,138,224,164,189,35,233,45,39,170,250,162
        .byte 28,203,123,96,212,128,85,49,253,197,5,53,97
        IF (* & $FF) + 77 > $100
        align 256
        ENDIF
Flick9
        .byte 20,124,68,136,220,116,116,120,208,8,0,92,56,112,12,252
        .byte 28,92,12,216,16,220,252,188,88,56,248,88,88,92,208,216
        .byte 76,172,32,12,208,44,168,76,204,144,148,184,64,252,140,28
        .byte 200,108,108,76,200,204,88,220,12,12,56,248,80,28,120,24
        .byte 12,92,72,200,72,0,252,4,116,116,116,4,252
; ---- end of the tables ----
        ECHO "QR test:", [$FFFA - *]d, "bytes free"

        org $FFFA
        .word Start,Start,Start
