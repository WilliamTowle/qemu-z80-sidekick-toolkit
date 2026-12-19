; bblbrx (usermode qemu-z80) test binary

org 0x0000

; test 1 - initialisation to specific values
	LD	A, 0x01
	LD	B, 0x02
	LD	C, 0x03
	LD	D, 0x04
	LD	E, 0x05
	LD	HL, 0x0607

;	; exit
;	RET

; test 2 - arithmetic, register-to-register transfer, push/pop
	XOR	A, A		; non-'ld' assign zero
	ADD	A, 0x04
	LD	B, A
	SUB	A, 0x02
	LD	C, A
	PUSH	BC
	POP	DE

;	; exit
;	RET

; test 3 - inc/dec loops

	SUB	A, A		; non-'ld' assign zero
t3inc:	INC	C		; loops adds 3, 4, 5, 6
	ADD	A, C
	DJNZ	t3inc

	; exit
	RET
