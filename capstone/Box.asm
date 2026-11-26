// Box.asm  -  K = 86
// Box: starts at row 86, 20 rows tall, width 16*((86 mod 4)+1) = 48 pixels (3 words)
// Start address = SCREEN + 32*86 = 16384 + 2752 = 19136
// Box is drawn black while any key is pressed, erased when released.

(MAIN)
    @KBD
    D=M
    @BLACK
    D;JNE           // key pressed -> colour = black
    @color
    M=0             // no key -> colour = white (erase)
    @FILL
    0;JMP
(BLACK)
    @color
    M=-1            // all 16 pixels of a word black
(FILL)
    @19136          // SCREEN + 32*86
    D=A
    @addr
    M=D             // addr = first word of the box
    @20
    D=A
    @rows
    M=D             // rows = 20
(ROW)
    @color
    D=M
    @addr
    A=M
    M=D             // word 0 of this row (pixels 0-15)
    A=A+1
    M=D             // word 1 of this row (pixels 16-31)
    A=A+1
    M=D             // word 2 of this row (pixels 32-47)
    @32
    D=A
    @addr
    M=M+D           // next row: addr += 32
    @rows
    M=M-1
    D=M
    @ROW
    D;JGT           // repeat until 20 rows done
    @MAIN
    0;JMP           // keep polling the keyboard
