// Box.asm - Roll No. 35
// Box appears while key is pressed and disappears when released
// Width = 64 pixels, Height = 20 rows

(WAITKEY)
    @KBD
    D=M
    @DRAW
    D;JNE
    @WAITKEY
    0;JMP

// ---------------- DRAW BOX ----------------
(DRAW)
    @17504
    D=A
    @addr
    M=D

    @20
    D=A
    @rows
    M=D

(DRAWLOOP)
    @addr
    A=M
    M=-1

    @addr
    M=M+1
    A=M
    M=-1

    @addr
    M=M+1
    A=M
    M=-1

    @addr
    M=M+1
    A=M
    M=-1

    @addr
    M=M+1

    @28
    D=A
    @addr
    M=D+M

    @rows
    M=M-1
    D=M
    @DRAWLOOP
    D;JGT

// Wait until key is released
(WAITRELEASE)
    @KBD
    D=M
    @ERASE
    D;JEQ
    @WAITRELEASE
    0;JMP

// ---------------- ERASE BOX ----------------
(ERASE)
    @17504
    D=A
    @addr
    M=D

    @20
    D=A
    @rows
    M=D

(ERASELOOP)
    @addr
    A=M
    M=0

    @addr
    M=M+1
    A=M
    M=0

    @addr
    M=M+1
    A=M
    M=0

    @addr
    M=M+1
    A=M
    M=0

    @addr
    M=M+1

    @28
    D=A
    @addr
    M=D+M

    @rows
    M=M-1
    D=M
    @ERASELOOP
    D;JGT

    @WAITKEY
    0;JMP