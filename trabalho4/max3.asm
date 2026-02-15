// ------------------------------------------------------------
// MAX3.asm
// R0 = max(R1, R2, R3)
// Entradas: R1, R2, R3
// Saída:    R0
// ------------------------------------------------------------


// ============================
// CASOS DE TESTE
// Descomente APENAS UM bloco
// ============================

// --- Caso 1: maior em R1 ---
// Resultado esperado: R0 = 7
//@7
//D=A
//@R1
//M=D
//@3
//D=A
//@R2
//M=D
//@5
//D=A
//@R3
//M=D

// --- Caso 2: maior em R2 ---
// Resultado esperado: R0 = 9
//@4
//D=A
//@R1
//M=D
//@9
//D=A
//@R2
//M=D
//@2
//D=A
//@R3
//M=D

// --- Caso 3: maior em R3 ---
// Resultado esperado: R0 = 8
//@1
//D=A
//@R1
//M=D
//@6
//D=A
//@R2
//M=D
//@8
//D=A
//@R3
//M=D

// --- Caso 4: todos iguais ---
// Resultado esperado: R0 = 5
//@5
//D=A
//@R1
//M=D
//@5
//D=A
//@R2
//M=D
//@5
//D=A
//@R3
//M=D

// --- Caso 5: empate entre R1 e R2 ---
// Resultado esperado: R0 = 10
//@10
//D=A
//@R1
//M=D
//@10
//D=A
//@R2
//M=D
//@3
//D=A
//@R3
//M=D

// --- Caso 6: inclui zero ---
// Resultado esperado: R0 = 4
//@0
//D=A
//@R1
//M=D
//@4
//D=A
//@R2
//M=D
//@2
//D=A
//@R3
//M=D

// --- Caso 7: apenas um não-zero ---
// Resultado esperado: R0 = 9
//@0
//D=A
//@R1
//M=D
//@0
//D=A
//@R2
//M=D
//@9
//D=A
//@R3
//M=D


// ============================
// LÓGICA DO PROGRAMA
// ============================

    // Primeiro: R0 = max(R1, R2)
    @R1
    D=M            // D = R1
    @R2
    D=D-M          // D = R1 - R2
    @R1_GE_R2
    D;JGE          // se R1 >= R2

    // Caso R2 > R1
    @R2
    D=M
    @R0
    M=D
    @CHECK_R3
    0;JMP

(R1_GE_R2)
    @R1
    D=M
    @R0
    M=D

(CHECK_R3)
    // Agora: R0 = max(R0, R3)
    @R0
    D=M
    @R3
    D=D-M          // D = R0 - R3
    @END
    D;JGE          // se R0 >= R3, termina

    // Caso R3 > R0
    @R3
    D=M
    @R0
    M=D

(END)
    @END
    0;JMP
