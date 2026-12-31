; blocks-or-dots.asm: one harbour drawn two ways, from the book Design the
; Game, Direct the AI.
;
; Fire steps through three pictures, and the bars at the bottom say which.
;   One bar    blocks: the playfield, in colour, with two sprites that move
;   Two bars   small dots, steady: half of the strips on each line
;   Three bars small dots, flickering: half of the strips in each frame
;
; Build it with dasm, which comes with the vcs.h this file includes:
;   dasm blocks-or-dots.asm -I<dasm>/machines/atari2600 -f3 -oblocks-or-dots.bin
;
; The dots are drawn as RetroVerse's atari-lab-kit draws them. The kit keeps its
; picture in cartridge RAM so that a game can change it. This one never changes,
; so it stays in the ROM, and the cartridge is a plain 4K one.
; https://github.com/retroverse-studios/atari-lab-kit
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

        processor 6502
        include "vcs.h"

VIEWS   = 3                     ; blocks, steady dots, flickering dots
TOP     = 8                     ; blank lines over the picture, which is 160 lines
GAP     = 6                     ; and between it and the bars
BARS    = 6

        seg.u vars
        org $80
view    ds 1                    ; which picture: 0, 1 or 2
fire0   ds 1                    ; the button a frame ago
frame   ds 1
boatx   ds 1
gullx   ds 1

        seg code
        org $F000
Start   sei
        cld
        ldx #$FF
        txs
        inx
        txa
.clear  sta 0,x
        inx
        bne .clear
        lda #20
        sta boatx
        lda #110
        sta gullx

Frame   lda #2
        sta VBLANK
        sta VSYNC
        sta WSYNC
        sta WSYNC
        sta WSYNC
        lda #0
        sta VSYNC
        lda #43                 ; 37 lines
        sta TIM64T
        inc frame

        lda INPT4               ; the button: the next picture
        and #$80
        cmp fire0
        sta fire0
        beq .same
        cmp #0
        bne .same
        ldx view
        inx
        cpx #VIEWS
        bcc .set
        ldx #0
.set    stx view
.same
        lda #0
        sta COLUBK
        sta COLUPF
        sta CTRLPF
        sta GRP0
        sta GRP1
        lda view
        bne PlaceDots

; Blocks: the sprites are free, so the boat and the gull can move.
        lda frame
        and #7
        bne .gull
        ldx boatx
        inx
        cpx #70
        bcc .sail
        ldx #4
.sail   stx boatx
.gull   lda frame
        and #1
        bne .fly
        ldx gullx
        dex
        cpx #4
        bcs .soar
        ldx #148
.soar   stx gullx
.fly    lda #$05                ; the boat is twice as wide
        sta NUSIZ0
        lda #0
        sta NUSIZ1
        lda #$2A
        sta COLUP0
        lda #$0E
        sta COLUP1
        lda boatx
        ldx #0
        jsr Place
        lda gullx
        inx
        jsr Place
        sta WSYNC
        sta HMOVE
        jmp Wait

; Dots: the sprites are the picture. Each shows three copies, 32 dots apart,
; so the two draw six strips of 8 dots with gaps of 8 between them. The other
; six strips go in the gaps: on the next line down, or in the next frame.
PlaceDots
        lda #6
        sta NUSIZ0
        sta NUSIZ1
        ldx #0                  ; steady: every frame starts in the same place
        lda view
        cmp #2
        bne .even
        lda frame               ; flickering: 8 dots right on every second frame
        and #1
        tax
.even   sta WSYNC
        lda DotsAt0,x           ; 4
        sta HMP0                ; 7
        lda DotsAt1,x           ; 11
        sta HMP1                ; 14
        jsr Return              ; 26
        nop                     ; 28
        nop                     ; 30
        sta RESP0               ; 33
        nop                     ; 35
        sta RESP1               ; 38
        sta WSYNC
        sta HMOVE

Wait    lda INTIM
        bne Wait
        sta HMCLR
        sta WSYNC
        sta VBLANK              ; A is 0: the picture is on
        ldx #TOP-1
.top    sta WSYNC
        dex
        bne .top
        lda view
        beq Blocks
        cmp #1
        bne .flick
        jmp Steady
.flick  jmp Flicker

;--------------------------------------------------------------- 1: blocks
; Six bytes of playfield a line, three for each half. The second half's go in
; once the beam has passed the first half's. There is no time for the next
; line's PF1 before its picture starts, so it is stored at the end of this one.
; The time before the picture goes to the colours on two lines of a row, and to
; the sprites on the other two.
        MAC BLOCK_LINE          ; two tables, and where they go
        sta WSYNC
        lda {1},y               ; 4
        sta {2}                 ; 7
        lda {3},y               ; 11
        sta {4}                 ; 14
        lda Block0,y            ; 18
        sta PF0                 ; 21
        lda Block2,y            ; 25
        sta PF2                 ; 28
        nop
        nop
        bit frame               ; 35
        lda Block3,y            ; 39
        sta PF0                 ; 42
        lda Block4,y            ; 46
        sta PF1                 ; 49
        lda Block5,y            ; 53
        sta PF2                 ; 56
        ENDM
        MAC NEXT_PF1
        lda Block1,y            ; 60
        nop
        nop                     ; 64
        sta PF1                 ; 67: the right half's has been drawn by 66
        ENDM

Blocks  ldy #39
        lda Block1,y
        sta PF1                 ; the background is black, and so is the playfield
.row    BLOCK_LINE BlockBack,COLUBK,BlockInk,COLUPF
        NEXT_PF1
        BLOCK_LINE Boat0,GRP0,Gull0,GRP1
        NEXT_PF1
        BLOCK_LINE BlockBack,COLUBK,BlockInk,COLUPF
        NEXT_PF1
        BLOCK_LINE Boat1,GRP0,Gull1,GRP1
        dey                     ; 58: the next row down
        lda Block1,y            ; 62
        cpy #$FF                ; 64
        sta PF1                 ; 67
        beq .done               ; 69
        jmp .row                ; 72
.done   sta WSYNC
        lda #0
        sta COLUBK
        sta PF0
        sta PF1
        sta PF2
        jmp Bars

;--------------------------------------------------------------- dots
; One line of six strips. The first two are stored before the picture starts,
; and the others as the beam goes by. The last number is 1 when the sprites
; stand 8 dots further right, and the stores come 3 cycles later.
        MAC DOT_LINE
        lda {1},y               ; 4
        sta GRP0                ; 7
        lda {2},y               ; 11
        sta GRP1                ; 14
        ldx {5},y               ; 18
        lda DotInk,y            ; 22: one colour for the whole row
        sta COLUP0              ; 25
        sta COLUP1              ; 28
        IF {7}
        nop
        nop
        nop
        nop                     ; 36
        ELSE
        nop
        bit frame               ; 33
        ENDIF
        lda {3},y               ; 37 or 40
        sta GRP0                ; 40 or 43
        lda {4},y               ; 44 or 47
        sta GRP1                ; 47 or 50
        stx GRP0                ; 50 or 53
        lda {6},y               ; 54 or 57
        sta GRP1                ; 57 or 60
        ENDM

;--------------------------------------------------------------- 2: steady dots
; The top line of a row has strips 0, 2, 4, 6, 8 and 10 and the bottom line
; has the rest, on every frame. An HMOVE at the start of the bottom line moves
; the sprites 8 dots right. One at its very end, cycle 73, moves them 8 back,
; because an HMOVE that late moves everything 8 dots further left.
        align 256
Steady  ldy #79
        sta WSYNC
.srow   DOT_LINE Dots0,Dots2,Dots4,Dots6,Dots8,Dots10,0 ; 57
        lda #$80                ; 59: 8 dots right
        sta HMP0                ; 62
        sta HMP1                ; 65
        sta WSYNC
        sta HMOVE               ; 3
        lda Dots1,y             ; 7
        sta GRP0                ; 10
        lda Dots3,y             ; 14
        sta GRP1                ; 17
        ldx Dots9,y             ; 21
        nop
        nop
        nop                     ; 27
        sta HMCLR               ; 30
        nop
        nop
        nop                     ; 36
        lda Dots5,y             ; 40
        sta GRP0                ; 43
        lda Dots7,y             ; 47
        sta GRP1                ; 50
        stx GRP0                ; 53
        lda Dots11,y            ; 57
        sta GRP1                ; 60
        nop
        nop
        nop
        nop                     ; 68
        dey                     ; 70
        sta HMOVE               ; 73
        bpl .srow               ; 76, which is the next line's 0
        IF (>.srow) != (>*)
            ECHO "the steady loop crosses a page"
            ERR
        ENDIF
        jmp DotsOff

;--------------------------------------------------------------- 3: flickering dots
; Both lines of a row have the same six strips, and the next frame has the
; other six.
Flicker ldy #79
        lda frame
        and #1
        beq .frow
        jmp OddRows
.frow   sta WSYNC
        DOT_LINE Dots0,Dots2,Dots4,Dots6,Dots8,Dots10,0
        sta WSYNC
        DOT_LINE Dots0,Dots2,Dots4,Dots6,Dots8,Dots10,0
        dey
        bpl .frow
        jmp FlickOff
OddRows sta WSYNC
        DOT_LINE Dots1,Dots3,Dots5,Dots7,Dots9,Dots11,1
        sta WSYNC
        DOT_LINE Dots1,Dots3,Dots5,Dots7,Dots9,Dots11,1
        dey
        bpl OddRows
FlickOff
        sta WSYNC
DotsOff lda #0
        sta GRP0
        sta GRP1
        sta GRP0
        sta HMCLR

;--------------------------------------------------------------- the bars: which picture it is
Bars    ldx #GAP
.gap    sta WSYNC
        dex
        bne .gap
        lda #$06
        sta COLUPF
        lda #1                  ; mirrored
        sta CTRLPF
        ldx view
        lda BarsFor,x
        sta PF2
        ldx #BARS
.bar    sta WSYNC
        dex
        bne .bar
        stx PF2
        ldx #192-TOP-160-GAP-BARS
.foot   sta WSYNC
        dex
        bne .foot

        lda #2
        sta VBLANK
        ldx #31
.over   sta WSYNC
        dex
        bne .over
        jmp Frame

BarsFor .byte %10000000,%01000000,%10100000
DotsAt0 .byte $40,$C0           ; the fine shift for each place
DotsAt1 .byte $30,$B0

; Stand sprite X at dot A + 3, once HMOVE is struck.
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
Return  rts

;--------------------------------------------------------------- the pictures
; Made by tools/blocks_or_dots.py in the book's repository. Bottom row first.
        align 256
; The blocks: six bytes of playfield for each of 40 rows
Block0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $80,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$00
        .byte $00,$00,$00,$00,$00,$80,$80,$00,$00,$00
Block1
        .byte $00,$EE,$8A,$8A,$8A,$8E,$00,$00,$0C,$00
        .byte $80,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$E0,$F0,$F0,$E0,$00,$00
Block2
        .byte $00,$05,$07,$07,$05,$05,$00,$00,$00,$00
        .byte $0C,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$08,$00,$00,$00,$80,$00,$00,$01,$00
Block3
        .byte $00,$20,$20,$20,$20,$70,$00,$00,$30,$00
        .byte $00,$00,$F0,$E0,$C0,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
Block4
        .byte $00,$EC,$4A,$4A,$4A,$EC,$00,$00,$00,$00
        .byte $18,$00,$FF,$FF,$FF,$FF,$7F,$1F,$07,$07
        .byte $07,$00,$07,$07,$07,$00,$07,$07,$07,$0F
        .byte $04,$04,$03,$00,$00,$00,$00,$00,$80,$00
Block5
        .byte $00,$07,$01,$03,$01,$07,$00,$00,$03,$00
        .byte $10,$00,$FF,$FF,$FF,$FF,$FF,$FF,$01,$01
        .byte $01,$00,$01,$01,$01,$00,$01,$01,$01,$03
        .byte $09,$01,$00,$00,$00,$00,$10,$00,$00,$00
        align 256
; The colour behind the blocks, and of the blocks
BlockBack
        .byte $90,$90,$90,$90,$90,$90,$90,$90,$94,$94
        .byte $94,$94,$38,$38,$38,$46,$46,$46,$66,$66
        .byte $66,$66,$94,$94,$94,$94,$94,$94,$92,$92
        .byte $92,$92,$92,$92,$90,$90,$90,$90,$90,$90
BlockInk
        .byte $1E,$1E,$1E,$1E,$1E,$1E,$1E,$9A,$9A,$9A
        .byte $9A,$9A,$D4,$D4,$D4,$D4,$D4,$D4,$0E,$0E
        .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$1C
        .byte $1C,$1C,$1C,$1E,$1E,$1E,$1E,$1E,$1E,$1E
; The boat and the gull, two shapes to a row
Boat0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$FF,$1F,$1C,$10,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
Boat1
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$7E,$10,$1E,$18,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
Gull0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$10,$C6,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
Gull1
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$28,$00,$00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
        align 256
; The dots: twelve strips, 8 dots wide and 80 rows tall, left to right
Dots0
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00111000
        .byte %00000000
        .byte %00011100
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %11000001
        .byte %00000000
        .byte %00000110
        .byte %00000000
        .byte %00000011
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00001000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000001
        .byte %00000011
        .byte %00000111
        .byte %00000111
        .byte %00000111
        .byte %00001111
        .byte %00000111
        .byte %00000111
        .byte %00000111
        .byte %00000011
        .byte %00000001
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
Dots1
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00111100
        .byte %11111111
        .byte %00011000
        .byte %01111111
        .byte %11110000
        .byte %00111111
        .byte %11000000
        .byte %00111111
        .byte %00001100
        .byte %00011111
        .byte %11000000
        .byte %00000000
        .byte %00000011
        .byte %00000111
        .byte %00001111
        .byte %00011111
        .byte %00111111
        .byte %00000000
        .byte %00000011
        .byte %00000001
        .byte %00000001
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00011111
        .byte %01111111
        .byte %11111011
        .byte %11111111
        .byte %11110111
        .byte %11101111
        .byte %11111111
        .byte %01111111
        .byte %11111111
        .byte %11111111
        .byte %10011111
        .byte %11111110
        .byte %11111111
        .byte %01111111
        .byte %00011111
        .byte %00000000
        .byte %00000000
Dots2
        .byte %00000000
        .byte %00000000
        .byte %00000111
        .byte %00000100
        .byte %00000100
        .byte %00000100
        .byte %00000100
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000001
        .byte %11100000
        .byte %00011100
        .byte %11000000
        .byte %00011000
        .byte %10000000
        .byte %00001110
        .byte %10000000
        .byte %00000111
        .byte %00000000
        .byte %01100000
        .byte %00000000
        .byte %11111111
        .byte %11111111
        .byte %10111101
        .byte %11111111
        .byte %11111111
        .byte %00000000
        .byte %11111110
        .byte %00000000
        .byte %00000000
        .byte %10000000
        .byte %10000000
        .byte %01000000
        .byte %00100000
        .byte %00100000
        .byte %00010000
        .byte %00010000
        .byte %00001000
        .byte %00000100
        .byte %00000100
        .byte %00000010
        .byte %00000010
        .byte %00000001
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %11000000
        .byte %11110000
        .byte %11111000
        .byte %11111100
        .byte %11111100
        .byte %01111100
        .byte %00111110
        .byte %11111100
        .byte %11111100
        .byte %11111100
        .byte %11111000
        .byte %11110000
        .byte %11000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        align 256
Dots3
        .byte %00000000
        .byte %00000000
        .byte %01110101
        .byte %01010111
        .byte %01010111
        .byte %01010101
        .byte %01110101
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %11000001
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00011100
        .byte %00000000
        .byte %00001100
        .byte %00000000
        .byte %11000000
        .byte %00000000
        .byte %01110000
        .byte %00000000
        .byte %11111111
        .byte %11111111
        .byte %11101111
        .byte %11111111
        .byte %11111111
        .byte %10000000
        .byte %10000000
        .byte %10111111
        .byte %10111111
        .byte %10111111
        .byte %10111111
        .byte %10000000
        .byte %10111111
        .byte %10111111
        .byte %10111111
        .byte %10111111
        .byte %10000010
        .byte %10111100
        .byte %10111000
        .byte %10110000
        .byte %10110000
        .byte %10100000
        .byte %10000000
        .byte %10000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000010
        .byte %00100000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000010
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000010
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000010
        .byte %00000000
        .byte %00000000
        .byte %00000000
Dots4
        .byte %00000000
        .byte %00000000
        .byte %00000010
        .byte %00000010
        .byte %00000010
        .byte %00000010
        .byte %00000111
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10000111
        .byte %00000000
        .byte %01110000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00011000
        .byte %00000000
        .byte %00011000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %11111000
        .byte %11111100
        .byte %01111110
        .byte %11111111
        .byte %11111111
        .byte %00000000
        .byte %00000000
        .byte %11111100
        .byte %11111000
        .byte %11110000
        .byte %11110000
        .byte %00100000
        .byte %11000000
        .byte %10000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10000000
        .byte %00101000
        .byte %00000010
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10101110
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000010
        .byte %00101000
        .byte %10000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
Dots5
        .byte %00000000
        .byte %00000000
        .byte %01110110
        .byte %00100101
        .byte %00100101
        .byte %00100101
        .byte %01110110
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %01110000
        .byte %00000000
        .byte %00111000
        .byte %00000000
        .byte %00001111
        .byte %00000000
        .byte %00111000
        .byte %00000000
        .byte %11100000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000001
        .byte %00001010
        .byte %00000100
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10000000
        .byte %00101000
        .byte %00000010
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10101010
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000010
        .byte %00101000
        .byte %10000000
        .byte %00000100
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        align 256
Dots6
        .byte %00000000
        .byte %00000000
        .byte %01110000
        .byte %01000000
        .byte %01100000
        .byte %01000000
        .byte %01110000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %11111000
        .byte %00000000
        .byte %01110000
        .byte %00000000
        .byte %00011100
        .byte %00000000
        .byte %10000000
        .byte %00000000
        .byte %00011110
        .byte %00000000
        .byte %00110000
        .byte %00000000
        .byte %00111111
        .byte %00000010
        .byte %00010100
        .byte %00100001
        .byte %00111010
        .byte %00011100
        .byte %00000111
        .byte %00000011
        .byte %00000001
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000010
        .byte %00010101
        .byte %00001000
        .byte %00000000
        .byte %00000000
        .byte %10100000
        .byte %01000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10100000
        .byte %00001010
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10101010
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00001010
        .byte %10100000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00001000
        .byte %00000000
        .byte %00000000
Dots7
        .byte %00000000
        .byte %00000000
        .byte %01110111
        .byte %01010001
        .byte %01010111
        .byte %01010100
        .byte %01110111
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00011000
        .byte %00000000
        .byte %00000001
        .byte %00000000
        .byte %00001110
        .byte %00000000
        .byte %11100001
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00111000
        .byte %00000000
        .byte %11111111
        .byte %10000101
        .byte %00101000
        .byte %01000010
        .byte %00010100
        .byte %10100001
        .byte %00001010
        .byte %01010000
        .byte %10000101
        .byte %11101000
        .byte %01100010
        .byte %00110100
        .byte %00011001
        .byte %00001110
        .byte %00000111
        .byte %00000011
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %01000000
        .byte %10000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10100000
        .byte %00001010
        .byte %00000000
        .byte %10101010
        .byte %00000000
        .byte %00001010
        .byte %10100000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00001000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
Dots8
        .byte %00000000
        .byte %00000000
        .byte %00000001
        .byte %00100001
        .byte %00000111
        .byte %00100101
        .byte %00000101
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %01110000
        .byte %00000000
        .byte %11000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10000011
        .byte %00000000
        .byte %01110000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %11111111
        .byte %00001010
        .byte %01010000
        .byte %10000101
        .byte %00101000
        .byte %01000010
        .byte %00010100
        .byte %10100001
        .byte %00001010
        .byte %01010000
        .byte %10000101
        .byte %00101000
        .byte %01000010
        .byte %00011111
        .byte %00011111
        .byte %00011111
        .byte %00001111
        .byte %00001000
        .byte %00001000
        .byte %00001000
        .byte %00001000
        .byte %00001111
        .byte %00001111
        .byte %00001111
        .byte %00001111
        .byte %00000100
        .byte %00000100
        .byte %00000100
        .byte %00000100
        .byte %00000111
        .byte %00000111
        .byte %00000111
        .byte %00000011
        .byte %00000010
        .byte %00000010
        .byte %00000010
        .byte %00000010
        .byte %00000111
        .byte %00011111
        .byte %00010111
        .byte %10100010
        .byte %10100010
        .byte %10100010
        .byte %00000010
        .byte %00000011
        .byte %00000001
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        align 256
Dots9
        .byte %00000000
        .byte %00000000
        .byte %01110000
        .byte %01010000
        .byte %01010000
        .byte %01010000
        .byte %01110000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %01111000
        .byte %00000000
        .byte %11000001
        .byte %00000000
        .byte %00011100
        .byte %00000000
        .byte %10000000
        .byte %00000000
        .byte %01100000
        .byte %00000000
        .byte %01110000
        .byte %00000000
        .byte %11111111
        .byte %00010100
        .byte %10100001
        .byte %00001010
        .byte %01010000
        .byte %10000101
        .byte %00101000
        .byte %01000010
        .byte %00010100
        .byte %10100001
        .byte %00001010
        .byte %01010000
        .byte %10000101
        .byte %11111111
        .byte %11111111
        .byte %11111111
        .byte %11111111
        .byte %00000000
        .byte %00100000
        .byte %00000000
        .byte %00000000
        .byte %11111111
        .byte %11011111
        .byte %11111111
        .byte %11111111
        .byte %00000001
        .byte %00100001
        .byte %00000001
        .byte %00000001
        .byte %11111111
        .byte %11011111
        .byte %11111111
        .byte %11111110
        .byte %00000010
        .byte %00100010
        .byte %00000010
        .byte %00000010
        .byte %11111111
        .byte %11111111
        .byte %01110111
        .byte %00100010
        .byte %11111010
        .byte %00100010
        .byte %00100010
        .byte %11111110
        .byte %11111100
        .byte %11111000
        .byte %01110000
        .byte %00100000
        .byte %00100000
        .byte %00100000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
Dots10
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000011
        .byte %00000000
        .byte %11000000
        .byte %00000000
        .byte %00001100
        .byte %00000000
        .byte %00011100
        .byte %00000000
        .byte %01111000
        .byte %00000000
        .byte %00110000
        .byte %00000000
        .byte %11111111
        .byte %00101000
        .byte %01000010
        .byte %00010100
        .byte %10100001
        .byte %00001010
        .byte %01010000
        .byte %10000101
        .byte %00101000
        .byte %01000010
        .byte %00010100
        .byte %10100001
        .byte %00001010
        .byte %11000111
        .byte %11000111
        .byte %11000110
        .byte %10000011
        .byte %10000001
        .byte %10000000
        .byte %10000000
        .byte %10000000
        .byte %10000000
        .byte %10000000
        .byte %10000000
        .byte %10000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %11000000
        .byte %01000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00001000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
Dots11
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10000011
        .byte %00000000
        .byte %00001111
        .byte %00000000
        .byte %00000111
        .byte %00000000
        .byte %00011000
        .byte %00000000
        .byte %00000001
        .byte %00000000
        .byte %00011110
        .byte %00000000
        .byte %11111111
        .byte %01010000
        .byte %10000101
        .byte %00101000
        .byte %01000010
        .byte %00010100
        .byte %10100001
        .byte %00001010
        .byte %01010000
        .byte %10000101
        .byte %00101000
        .byte %01000011
        .byte %00111111
        .byte %11111100
        .byte %11101000
        .byte %00001100
        .byte %11111000
        .byte %00010000
        .byte %10100000
        .byte %01000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00010000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %10000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        .byte %00000000
        align 256
; The colour of each row of dots
DotInk
        .byte $1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$9A
        .byte $9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A,$9A
        .byte $9A,$2A,$2A,$2A,$2A,$2A,$2A,$DA,$DA,$DA
        .byte $DA,$DA,$DA,$DA,$DA,$0C,$0C,$0C,$0C,$0C
        .byte $0C,$0C,$0C,$0C,$0E,$0E,$0E,$0E,$0E,$0E
        .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
        .byte $0E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E
        .byte $1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E

        org $FFFC
        .word Start
        .word Start
