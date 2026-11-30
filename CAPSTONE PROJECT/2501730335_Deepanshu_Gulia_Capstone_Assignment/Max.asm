// Compare RAM[0] and RAM[1]
    // Store maximum in RAM[2]

    @0
    D=M
    @1
    D=D-M
    @FIRST
    D;JGT

    @1
    D=M
    @2
    M=D
    @END
    0;JMP

(FIRST)
    @0
    D=M
    @2
    M=D

(END)
    @END
    0;JMP