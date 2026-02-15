// ------------------------------------------------------------
// DIV.asm
// R0 = R1 / R2 (divisão inteira, floor), inteiros não negativos
// Entradas: R1 (numerador), R2 (divisor)
// Saída:    R0 (quociente)
// Usa:      R3 como resto (remainder)
// ------------------------------------------------------------

    // Se divisor == 0 => R0 = 0 e termina
    @R2
    D=M
    @DIV_START
    D;JNE

    @R0
    M=0
    @END
    0;JMP

(DIV_START)
    @R0
    M=0            // quociente = 0

    @R1
    D=M
    @R3
    M=D            // resto = R1

(DIV_LOOP)
    // Se (resto - divisor) < 0 => termina
    @R3
    D=M
    @R2
    D=D-M          // D = resto - divisor
    @DIV_END
    D;JLT

    // resto -= divisor
    @R2
    D=M
    @R3
    M=M-D

    // quociente++
    @R0
    M=M+1

    @DIV_LOOP
    0;JMP

(DIV_END)
(END)
    @END
    0;JMP
