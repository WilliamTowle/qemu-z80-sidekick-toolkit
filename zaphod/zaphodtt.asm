; system binary for qemu-system-z80 'Zaphod' machine

	ld c,1      ; Port 1 for output to console screen
	ld a,27     ; ESC 0 clears the screen
	out (C),a
	ld a,0
	out (c),a

	ld c,0      ; Port 0 for input from the keyboard
loop:	in a,(c)    ; IN with the C Indirect sets the flags
	jr z,loop   ; make sure we have some input
	out (1),a   ; output the result
	jr loop     ; carry on

