
		INCLUDE	registers.s

		SECTION	Code,CODE_C		

		INCLUDE	safestart.s

Main:
        lea  REGBASE,a5

        ; setup display hardware to show a 320x200px 3 bitplanes playfield
        ; with zero horizontal scroll and zero modulos
	    move.w	#$3200,BPLCON0(a5)			    ; three bitplanes
	    move.w	#$0000,BPLCON1(a5)			    ; horizontal scroll 0
	    move.w	#$0050,BPL1MOD(a5)			    ; odd modulo
	    move.w	#$0050,BPL2MOD(a5)			    ; even modulo
	    move.w	#$2c81,DIWSTRT(a5)			    ; DIWSTRT - topleft corner (2c81)
	    move.w	#$c8d1,DIWSTOP(a5)			    ; DIWSTOP - bottomright corner (c8d1)
	    move.w	#$0038,DDFSTRT(a5)			    ; DDFSTRT
	    move.w	#$00d0,DDFSTOP(a5)			    ; DDFSTOP

        ; set background to black

        move.w #$0000,COLOR0(a5)

        ; set colour 17 to yellow

        move.w #$00AA,COLOR17(a5)

        ; make sprite 0 appear 

        

        

.WaitLoop	BTST	#6,CIAAPRA		        ; Check for left mouse click
		    BNE.B	.WaitLoop		        ; No click, keep testing

		    RTS


SpriteList:	DC.L	Sprite0


;-----------------------------------------------------------
; Sprite structures

Sprite0:	DC.W	$1010,$2000
		    DC.W	%1111111111111111,%0000000000000000
		    DC.W	%1000000000000001,%0111111111111110
		    DC.W	%1000000000000001,%0111111111111110
		    DC.W	%1000000000000001,%0111111111111110
		    DC.W	%1000000000000001,%0111111111111110
		    DC.W	%1000000000000001,%0111111111111110
		    DC.W	%1000000000000001,%0111111111111110
		    DC.W	%1000000000000001,%0111111111111110
		    DC.W	%1000000000000001,%0111111111111110
		    DC.W	%1000000000000001,%0111111111111110
		    DC.W	%1000000000011101,%0111111111111110
		    DC.W	%1000000000100011,%0111111111111110
		    DC.W	%1000000000100011,%0111111111111110
		    DC.W	%1000000000100011,%0111111111111110
		    DC.W	%1000000000011101,%0111111111111110
		    DC.W	%1111111111111111,%0000000000000000
		    DC.W	0,0

;-----------------------------------------------------------
