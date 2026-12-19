; simple qemu-system-z80 test binary

; implements an infinite loop in which the byte at 'tally' is
; continuously incremented

; suitable for testing the skeleton Zaphod machine loads and runs code:
; [PATH/]z80-softmmu/qemu-system-z80 -M zaphod -kernel tally.bin -nographic
; ask the monitor to do 'x /8b 0' to see the value (and preceeding code)

org 0x0000

	LD HL, tally
loop:	INC (HL)
     	JR loop
tally:	DB 0x00
