// ------------------------------------------------------------
// MUL.asm
// R0 = R1 * R2 (inteiros não negativos)
// Entradas: R1, R2
// Saída:    R0
// Usa:      R3 como contador
// ------------------------------------------------------------

    @R0
    M=0            // resultado = 0

    @R2
    D=M
    @R3
    M=D            // R3 = contador = R2

(MUL_LOOP)
    @R3
    D=M
    @MUL_END
    D;JEQ          // se contador == 0, termina

    // R0 += R1
    @R1
    D=M
    @R0
    D=D+M
    M=D

    // contador--
    @R3
    M=M-1

    @MUL_LOOP
    0;JMP

(MUL_END)
(END)
    @END
    0;JMP
