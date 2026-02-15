// ------------------------------------------------------------
// AVG.asm
// R0 = avg(R1, R2)
// R1 = endereço base (ponteiro)
// R2 = quantidade N
// Soma RAM[R1..R1+N-1] e divide por N (inteiros não negativos)
//
// Saída: R0 (média inteira, floor)
// Usa:   R3 = soma (e depois resto na divisão)
//        R4 = ponteiro atual
//        R5 = contador do loop de soma
// ------------------------------------------------------------

    // Se N == 0 => R0 = 0 e termina
    @R2
    D=M
    @SUM_INIT
    D;JNE

    @R0
    M=0
    @END
    0;JMP

(SUM_INIT)
    @R3
    M=0            // soma = 0

    @R1
    D=M
    @R4
    M=D            // ponteiro = R1

    @R2
    D=M
    @R5
    M=D            // contador = N (cópia). Mantém R2 intacto para a divisão.

(SUM_LOOP)
    @R5
    D=M
    @DIV_PREP
    D;JEQ          // se contador == 0, vai dividir

    // D = RAM[ponteiro]
    @R4
    A=M
    D=M

    // soma += D
    @R3
    M=M+D

    // ponteiro++
    @R4
    M=M+1

    // contador--
    @R5
    M=M-1

    @SUM_LOOP
    0;JMP

(DIV_PREP)
    // Vamos calcular: R0 = R3 / R2
    // Coloca numerador em R1 para reutilizar a rotina de divisão
    @R3
    D=M
    @R1
    M=D            // R1 = soma

    // --- Rotina DIV embutida (igual ao exercício 3) ---
    @R0
    M=0            // quociente = 0

    @R1
    D=M
    @R3
    M=D            // resto = numerador (soma)

(DIV_LOOP)
    @R3
    D=M
    @R2
    D=D-M          // D = resto - divisor
    @DIV_END
    D;JLT

    @R2
    D=M
    @R3
    M=M-D          // resto -= divisor

    @R0
    M=M+1          // quociente++

    @DIV_LOOP
    0;JMP

(DIV_END)
(END)
    @END
    0;JMP
